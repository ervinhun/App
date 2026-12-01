import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import 'package:app/core/api/api_client.dart';
import 'package:app/core/api/generated/export.dart';
import 'package:app/features/auth/presentation/auth_controller.dart';
import 'package:app/features/settings/presentation/widgets/settings_widgets.dart';
import 'package:app/l10n/generated/app_localizations.dart';

final _myFridgesProvider = FutureProvider.autoDispose<List<FridgeResponse>>(
  (ref) => apiCall(ref.watch(fridgesClientProvider).getMine()),
);

final _membersProvider = FutureProvider.autoDispose
    .family<List<FridgeMemberResponse>, String>(
      (ref, id) => apiCall(ref.watch(fridgesClientProvider).getMembers(id: id)),
    );

/// The user's fridges, with create and join.
class FridgesSettingsPage extends ConsumerWidget {
  const FridgesSettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final fridges = ref.watch(_myFridgesProvider);
    final api = ref.read(fridgesClientProvider);

    Future<void> create() async {
      final v = await showFieldsDialog(
        context,
        title: l10n.createFridge,
        confirmLabel: l10n.create,
        fields: [DialogField(l10n.fridgeName)],
      );
      if (v == null || !context.mounted) return;
      if (await runAction(
        context,
        () => apiCall(api.createFridge(body: SaveFridgeRequest(name: v[0]))),
      )) {
        ref.invalidate(_myFridgesProvider);
      }
    }

    Future<void> join() async {
      final v = await showFieldsDialog(
        context,
        title: l10n.joinFridge,
        confirmLabel: l10n.join,
        fields: [DialogField(l10n.inviteCode)],
      );
      if (v == null || !context.mounted) return;
      if (await runAction(
        context,
        () => apiCall(api.join(body: JoinFridgeRequest(inviteCode: v[0]))),
      )) {
        ref.invalidate(_myFridgesProvider);
      }
    }

    return SettingsScaffold(
      title: l10n.fridges,
      children: [
        fridges.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => SettingsTile(
            title: ApiException.messageFor(e),
            subtitle: l10n.retry,
            onTap: () => ref.invalidate(_myFridgesProvider),
          ),
          data: (list) => list.isEmpty
              ? SettingsTile(title: l10n.noFridges)
              : SettingsSection(
                  children: [
                    for (final f in list)
                      SettingsTile(
                        icon: LucideIcons.refrigerator,
                        title: f.name ?? '',
                        subtitle: l10n.memberCount(
                          (f.memberCount as num?)?.toInt() ?? 1,
                        ),
                        showChevron: true,
                        onTap: () =>
                            pushSettingsPage(context, FridgeDetailPage(f)),
                      ),
                  ],
                ),
        ),
        SettingsSection(
          children: [
            SettingsTile(
              icon: LucideIcons.plus,
              title: l10n.createFridge,
              onTap: create,
            ),
            SettingsTile(
              icon: LucideIcons.keyRound,
              title: l10n.joinFridge,
              onTap: join,
            ),
          ],
        ),
      ],
    );
  }
}

/// One fridge: its name, invite code and members. Only the owner can change them.
class FridgeDetailPage extends ConsumerStatefulWidget {
  const FridgeDetailPage(this.initial, {super.key});

  final FridgeResponse initial;

  @override
  ConsumerState<FridgeDetailPage> createState() => _FridgeDetailPageState();
}

class _FridgeDetailPageState extends ConsumerState<FridgeDetailPage> {
  late FridgeResponse _fridge = widget.initial;

  String get _id => _fridge.id!;
  FridgesClient get _api => ref.read(fridgesClientProvider);
  bool get _owner => _fridge.isOwner ?? false;

  void _refreshMembers() => ref.invalidate(_membersProvider(_id));

  Future<void> _rename() async {
    final l10n = AppLocalizations.of(context);
    final v = await showFieldsDialog(
      context,
      title: l10n.renameFridge,
      confirmLabel: l10n.save,
      fields: [DialogField(l10n.fridgeName, initial: _fridge.name ?? '')],
    );
    if (v == null || !mounted) return;
    FridgeResponse? updated;
    if (await runAction(context, () async {
      updated = await apiCall(
        _api.updateFridge(
          id: _id,
          body: SaveFridgeRequest(name: v[0]),
        ),
      );
    })) {
      setState(() => _fridge = updated!);
      ref.invalidate(_myFridgesProvider);
    }
  }

  Future<void> _regenerateCode() async {
    FridgeResponse? updated;
    if (await runAction(context, () async {
      updated = await apiCall(_api.regenerateInviteCode(id: _id));
    })) {
      setState(() => _fridge = updated!);
    }
  }

  Future<void> _setRights(
    FridgeMemberResponse m, {
    bool? canPut,
    bool? canUse,
    DateTime? accessExpiresAt,
    bool clearExpiry = false,
  }) async {
    if (await runAction(
      context,
      () => apiCall(
        _api.updateMemberRights(
          id: _id,
          userId: m.userId!,
          body: UpdateMemberRightsRequest(
            canPut: canPut ?? m.canPut,
            canUse: canUse ?? m.canUse,
            accessExpiresAt: clearExpiry
                ? null
                : accessExpiresAt ?? m.accessExpiresAt,
          ),
        ),
      ),
    )) {
      _refreshMembers();
    }
  }

  Future<void> _limitAccess(FridgeMemberResponse m) async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate:
          m.accessExpiresAt?.toLocal() ?? now.add(const Duration(days: 7)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 365 * 5)),
    );
    if (date == null) return;
    // Access ends at the close of the chosen day.
    await _setRights(
      m,
      accessExpiresAt: DateTime(
        date.year,
        date.month,
        date.day,
        23,
        59,
      ).toUtc(),
    );
  }

  /// Removes a member, or the user themselves to leave. Closes the page when leaving.
  Future<void> _remove(
    FridgeMemberResponse m, {
    required String confirmMessage,
    required String confirmLabel,
    bool leaving = false,
  }) async {
    if (!await confirmDialog(
      context,
      message: confirmMessage,
      confirmLabel: confirmLabel,
    )) {
      return;
    }
    if (!mounted) return;
    if (await runAction(
      context,
      () => apiCall(_api.removeMember(id: _id, userId: m.userId!)),
    )) {
      ref.invalidate(_myFridgesProvider);
      if (leaving && mounted) {
        Navigator.of(context).pop();
      } else {
        _refreshMembers();
      }
    }
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context);
    if (!await confirmDialog(
      context,
      message: l10n.deleteFridgeConfirm(_fridge.name ?? ''),
      confirmLabel: l10n.delete,
    )) {
      return;
    }
    if (!mounted) return;
    if (await runAction(context, () => apiCall(_api.deleteFridge(id: _id)))) {
      ref.invalidate(_myFridgesProvider);
      if (mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final me = ref.watch(authControllerProvider).value?.id;
    final members = ref.watch(_membersProvider(_id));

    return SettingsScaffold(
      title: _fridge.name ?? '',
      children: [
        SettingsSection(
          children: [
            if (_owner)
              SettingsTile(
                icon: LucideIcons.pencil,
                title: l10n.renameFridge,
                subtitle: _fridge.name,
                onTap: _rename,
              ),
            SettingsTile(
              icon: LucideIcons.copy,
              title: l10n.inviteCode,
              subtitle: _fridge.inviteCode,
              onTap: () async {
                await copyToClipboard(_fridge.inviteCode ?? '');
                if (context.mounted) showSnack(context, l10n.codeCopied);
              },
            ),
            if (_owner)
              SettingsTile(
                icon: LucideIcons.refreshCw,
                title: l10n.regenerateCode,
                onTap: _regenerateCode,
              ),
          ],
        ),
        SettingsSection(
          label: l10n.members,
          children: [
            members.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => SettingsTile(
                title: ApiException.messageFor(e),
                subtitle: l10n.retry,
                onTap: _refreshMembers,
              ),
              data: (list) => Column(
                children: [
                  for (final m in list)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: SettingsTile(
                        icon: LucideIcons.userRound,
                        title: m.displayName ?? '',
                        subtitle: m.isOwner ?? false
                            ? l10n.owner
                            : [
                                if (m.canPut ?? false) l10n.canPut,
                                if (m.canUse ?? false) l10n.canUse,
                                if (m.accessExpiresAt != null)
                                  l10n.accessUntil(
                                    DateFormat.yMMMd(l10n.localeName)
                                        .format(m.accessExpiresAt!.toLocal()),
                                  ),
                              ].join(' · '),
                        trailing: _owner && !(m.isOwner ?? false)
                            ? _memberMenu(m, l10n, scheme)
                            : null,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
        SettingsSection(
          children: [
            if (_owner)
              SettingsTile(
                icon: LucideIcons.trash2,
                title: l10n.deleteFridge,
                destructive: true,
                onTap: _delete,
              )
            else
              SettingsTile(
                icon: LucideIcons.logOut,
                title: l10n.leaveFridge,
                destructive: true,
                onTap: () => members.value == null || me == null
                    ? null
                    : _remove(
                        members.value!.firstWhere((m) => m.userId == me),
                        confirmMessage: l10n.leaveFridgeConfirm(
                          _fridge.name ?? '',
                        ),
                        confirmLabel: l10n.leave,
                        leaving: true,
                      ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _memberMenu(
    FridgeMemberResponse m,
    AppLocalizations l10n,
    ColorScheme scheme,
  ) => PopupMenuButton<void>(
    itemBuilder: (_) => [
      CheckedPopupMenuItem<void>(
        checked: m.canPut ?? false,
        onTap: () => _setRights(m, canPut: !(m.canPut ?? false)),
        child: Text(l10n.canPut),
      ),
      CheckedPopupMenuItem<void>(
        checked: m.canUse ?? false,
        onTap: () => _setRights(m, canUse: !(m.canUse ?? false)),
        child: Text(l10n.canUse),
      ),
      PopupMenuItem<void>(
        onTap: () => _limitAccess(m),
        child: Text(l10n.limitAccess),
      ),
      if (m.accessExpiresAt != null)
        PopupMenuItem<void>(
          onTap: () => _setRights(m, clearExpiry: true),
          child: Text(l10n.removeAccessLimit),
        ),
      PopupMenuItem<void>(
        onTap: () => _remove(
          m,
          confirmMessage: l10n.removeMemberConfirm(m.displayName ?? ''),
          confirmLabel: l10n.remove,
        ),
        child: Text(l10n.remove, style: TextStyle(color: scheme.error)),
      ),
    ],
  );
}
