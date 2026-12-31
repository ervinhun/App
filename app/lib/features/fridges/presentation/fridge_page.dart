import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import 'package:app/core/api/api_client.dart';
import 'package:app/features/auth/presentation/auth_controller.dart';
import 'package:app/features/fridges/data/fridge_spaces_controller.dart';
import 'package:app/features/fridges/domain/fridge_member.dart';
import 'package:app/features/fridges/presentation/member_page.dart';
import 'package:app/features/settings/presentation/widgets/settings_widgets.dart';
import 'package:app/l10n/l10n.dart';

/// One fridge space. Everyone sees who is in it and can leave it; the owner
/// can also rename it, remove people and delete it.
/// shortcut: the backend has one owner per space and no per-space display
/// name, so no promoting, demoting or nicknames; add them with the backend.
class FridgePage extends ConsumerWidget {
  const FridgePage({super.key, required this.fridgeId});

  final String fridgeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final controller = ref.read(fridgeSpacesProvider.notifier);
    final space = ref
        .watch(fridgeSpacesProvider)
        .value
        ?.all
        .where((s) => s.id == fridgeId)
        .firstOrNull;
    // Gone: deleted or left. The page pops itself right after.
    if (space == null) return SettingsScaffold(title: '', children: const []);
    final me = ref.watch(authControllerProvider).value?.id;
    final members = ref.watch(fridgeMembersProvider(fridgeId));

    Future<void> rename() async {
      final values = await showFieldsDialog(
        context,
        title: l10n.fridgeRenameTitle,
        fields: [DialogField(l10n.fridgeSpaceName, initial: space.name)],
        confirmLabel: l10n.save,
      );
      if (values == null || values.single == space.name || !context.mounted) {
        return;
      }
      await runAction(
        context,
        () => controller.rename(space.id, values.single),
      );
    }

    /// Asks first, then runs [action]; [leave] closes the page when it worked.
    Future<void> confirmAndRun(
      String message,
      String label,
      Future<void> Function() action, {
      bool leave = false,
    }) async {
      if (!await confirmDialog(
        context,
        message: message,
        confirmLabel: label,
      )) {
        return;
      }
      if (!context.mounted) return;
      if (await runAction(context, action) && leave && context.mounted) {
        Navigator.pop(context);
      }
    }

    return SettingsScaffold(
      title: space.name,
      children: [
        SettingsSection(
          children: [
            SettingsTile(
              icon: LucideIcons.pencil,
              title: l10n.fridgeSpaceName,
              subtitle: space.name,
              showChevron: space.isOwner,
              onTap: space.isOwner ? rename : null,
            ),
            SettingsTile(
              icon: LucideIcons.shield,
              title: l10n.fridgeYourRole,
              subtitle: space.isOwner
                  ? l10n.fridgeSpaceOwner
                  : l10n.fridgeSpaceMember,
            ),
          ],
        ),
        SettingsSection(
          label: l10n.fridgeMembers,
          children: [
            ...members.when(
              loading: () => [const Center(child: CircularProgressIndicator())],
              error: (e, _) => [
                SettingsTile(
                  title: ApiException.messageFor(e, l10n),
                  subtitle: l10n.commonTryAgain,
                  onTap: () => ref.invalidate(fridgeMembersProvider(fridgeId)),
                ),
              ],
              data: (list) => [
                for (final m in list)
                  _memberTile(
                    context,
                    m,
                    isMe: m.userId == me,
                    // Only the owner sets another member's rights.
                    onOpen: space.isOwner && !m.isOwner
                        ? () => pushSettingsPage(
                            context,
                            MemberPage(fridgeId: space.id, userId: m.userId),
                          )
                        : null,
                    onRemove: space.isOwner && !m.isOwner && m.userId != me
                        ? () => confirmAndRun(
                            l10n.fridgeRemoveMemberConfirm(m.name, space.name),
                            l10n.fridgeRemove,
                            () => controller.removeMember(space.id, m.userId),
                          )
                        : null,
                  ),
              ],
            ),
          ],
        ),
        SettingsSection(
          children: [
            if (space.isOwner)
              SettingsTile(
                icon: LucideIcons.trash2,
                title: l10n.fridgeDelete,
                destructive: true,
                onTap: () => confirmAndRun(
                  l10n.fridgeDeleteConfirm(space.name),
                  l10n.delete,
                  () => controller.delete(space.id),
                  leave: true,
                ),
              )
            else
              SettingsTile(
                icon: LucideIcons.logOut,
                title: l10n.fridgeLeave,
                destructive: true,
                onTap: me == null
                    ? null
                    : () => confirmAndRun(
                        l10n.fridgeLeaveConfirm(space.name),
                        l10n.fridgeLeave,
                        () => controller.removeMember(space.id, me, self: true),
                        leave: true,
                      ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _memberTile(
    BuildContext context,
    FridgeMember m, {
    required bool isMe,
    VoidCallback? onRemove,
    VoidCallback? onOpen,
  }) {
    final l10n = context.l10n;
    return SettingsTile(
      icon: m.isOwner ? LucideIcons.crown : LucideIcons.userRound,
      title: isMe ? l10n.fridgeMemberYou(m.name) : m.name,
      subtitle: memberSubtitle(context, m),
      showChevron: onOpen != null,
      onTap: onOpen,
      trailing: onRemove == null
          ? null
          : IconButton(
              tooltip: l10n.fridgeRemove,
              icon: Icon(
                LucideIcons.userMinus,
                color: Theme.of(context).colorScheme.error,
              ),
              onPressed: onRemove,
            ),
    );
  }
}
