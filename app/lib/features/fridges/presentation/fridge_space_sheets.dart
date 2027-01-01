import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'package:app/core/api/api_client.dart';
import 'package:app/core/theme/app_text.dart';
import 'package:app/core/widgets/app_sheet.dart';
import 'package:app/features/food/domain/food_item.dart';
import 'package:app/features/fridges/data/fridge_spaces_controller.dart';
import 'package:app/features/fridges/domain/fridge_space.dart';
import 'package:app/features/fridges/presentation/fridges_page.dart';
import 'package:app/l10n/l10n.dart';

/// What the Dashboard shows until there's a fridge space to show: loading, a
/// load error, or the choice to create or join one.
class NoFridgeSpace extends ConsumerWidget {
  const NoFridgeSpace({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spaces = ref.watch(fridgeSpacesProvider);
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final (title, text, buttons) = spaces.hasValue
        ? (
            l10n.fridgeSpaceNoneTitle,
            l10n.fridgeSpaceNoneBody,
            [
              FilledButton(
                onPressed: () => showCreateFridgeSpace(context),
                child: Text(l10n.fridgeSpaceCreate),
              ),
              OutlinedButton(
                onPressed: () => showJoinFridgeSpace(context),
                child: Text(l10n.fridgeSpaceJoinWithCode),
              ),
            ],
          )
        : spaces.hasError
        ? (
            null,
            ApiException.messageFor(spaces.error, l10n),
            [
              OutlinedButton(
                onPressed: () => ref.invalidate(fridgeSpacesProvider),
                child: Text(l10n.commonTryAgain),
              ),
            ],
          )
        : (null, null, [const CircularProgressIndicator()]);
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: Column(
            spacing: 12,
            children: [
              if (title != null)
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: AppText.title(scheme.onSurface),
                ),
              if (text != null)
                Text(
                  text,
                  textAlign: TextAlign.center,
                  style: AppText.caption(scheme.onSurfaceVariant),
                ),
              ...buttons,
            ],
          ),
        ),
      ),
    );
  }
}

/// Lists the user's fridge spaces to switch between, and ways to add one.
Future<FridgeSpace?> showFridgeSpaceSwitcher(BuildContext host) => showAppSheet(
  host,
  builder: (context) => Consumer(
    builder: (context, ref, _) {
      final spaces = ref.watch(fridgeSpacesProvider).requireValue;
      final l10n = context.l10n;
      Future<void> add(Future<FridgeSpace?> Function(BuildContext) show) async {
        final space = await show(context);
        // Cancelled: back to this list rather than closing it too.
        if (space != null && context.mounted) Navigator.pop(context, space);
      }

      return ListView(
        shrinkWrap: true,
        children: [
          for (final space in spaces.all)
            ListTile(
              leading: const Icon(LucideIcons.refrigerator),
              title: Text(space.name),
              subtitle: Text(
                space.isOwner ? l10n.fridgeSpaceOwner : l10n.fridgeSpaceMember,
              ),
              trailing: space.id == spaces.current?.id
                  ? const Icon(LucideIcons.check)
                  : null,
              selected: space.id == spaces.current?.id,
              onTap: () {
                ref.read(fridgeSpacesProvider.notifier).select(space.id);
                Navigator.pop(context);
              },
            ),
          const Divider(),
          if (spaces.current?.inviteCode != null)
            ListTile(
              leading: const Icon(LucideIcons.userPlus),
              title: Text(l10n.fridgeSpaceInvite(spaces.current!.name)),
              onTap: () => _showInvite(context),
            ),
          ListTile(
            leading: const Icon(LucideIcons.plus),
            title: Text(l10n.fridgeSpaceCreate),
            onTap: () => add(showCreateFridgeSpace),
          ),
          ListTile(
            leading: const Icon(LucideIcons.keyRound),
            title: Text(l10n.fridgeSpaceJoinWithCode),
            onTap: () => add(showJoinFridgeSpace),
          ),
          ListTile(
            leading: const Icon(LucideIcons.settings2),
            title: Text(l10n.fridgesManage),
            onTap: () {
              Navigator.pop(context);
              showFridgeManagement(host);
            },
          ),
        ],
      );
    },
  ),
);

/// The current space's invite code, to copy, or to replace if it got out.
Future<void> _showInvite(BuildContext context) {
  var copied = false;
  String? error;
  return showAppSheet(
    context,
    builder: (context) => Consumer(
      builder: (context, ref, _) => StatefulBuilder(
        builder: (context, setState) {
          final space = ref.watch(fridgeSpacesProvider).requireValue.current!;
          final l10n = context.l10n;
          final scheme = Theme.of(context).colorScheme;
          Future<void> newCode() async {
            final sure = await showDialog<bool>(
              context: context,
              builder: (context) => AlertDialog(
                title: Text(l10n.fridgeSpaceNewCodeTitle),
                content: Text(l10n.fridgeSpaceNewCodeBody),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: Text(l10n.fridgeSpaceCancel),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: Text(l10n.fridgeSpaceNewCodeConfirm),
                  ),
                ],
              ),
            );
            if (sure != true) return;
            try {
              await ref
                  .read(fridgeSpacesProvider.notifier)
                  .newInviteCode(space.id);
              setState(() {
                copied = false;
                error = null;
              });
            } catch (e) {
              setState(() => error = ApiException.messageFor(e, l10n));
            }
          }

          return Padding(
            padding: const EdgeInsets.fromLTRB(22, 0, 22, 22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 12,
              children: [
                Text(
                  l10n.fridgeSpaceInvite(space.name),
                  style: AppText.nunito(20, FontWeight.w800, scheme.onSurface),
                ),
                Text(
                  l10n.fridgeSpaceInviteHint,
                  style: AppText.caption(scheme.onSurfaceVariant),
                ),
                SelectableText(
                  space.inviteCode!,
                  style: AppText.nunito(36, FontWeight.w800, scheme.primary),
                ),
                FilledButton(
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: space.inviteCode!));
                    setState(() => copied = true);
                  },
                  child: Text(
                    copied ? l10n.fridgeSpaceCopied : l10n.fridgeSpaceCopyCode,
                  ),
                ),
                TextButton(
                  onPressed: newCode,
                  child: Text(l10n.fridgeSpaceMakeNewCode),
                ),
                if (error != null) Text(error!),
              ],
            ),
          );
        },
      ),
    ),
  );
}

Future<FridgeSpace?> showCreateFridgeSpace(BuildContext context) {
  final storages = {...StorageLocation.values};
  final l10n = context.l10n;
  return _showForm(
    context,
    title: l10n.fridgeSpaceNewTitle,
    label: l10n.fridgeSpaceName,
    action: l10n.fridgeSpaceCreateAction,
    extra: StatefulBuilder(
      builder: (context, setState) => Wrap(
        spacing: 8,
        children: [
          for (final s in StorageLocation.values)
            FilterChip(
              label: Text(l10n.storage(s.name)),
              selected: storages.contains(s),
              onSelected: (on) =>
                  setState(() => on ? storages.add(s) : storages.remove(s)),
            ),
        ],
      ),
    ),
    submit: (ref, name) async {
      if (storages.isEmpty) throw ApiException(l10n.fridgeSpacePickStorage);
      return ref.read(fridgeSpacesProvider.notifier).create(name, [
        for (final s in StorageLocation.values)
          if (storages.contains(s)) s,
      ]);
    },
  );
}

Future<FridgeSpace?> showJoinFridgeSpace(BuildContext context) => _showForm(
  context,
  title: context.l10n.fridgeSpaceJoinTitle,
  label: context.l10n.fridgeSpaceInviteCode,
  action: context.l10n.fridgeSpaceJoinAction,
  submit: (ref, code) => ref.read(fridgeSpacesProvider.notifier).join(code),
);

/// A sheet with one text field, and [extra] below it. Shows what went wrong,
/// or pops with the space [submit] returns.
Future<FridgeSpace?> _showForm(
  BuildContext context, {
  required String title,
  required String label,
  required String action,
  required Future<FridgeSpace> Function(WidgetRef, String) submit,
  Widget? extra,
}) {
  // Kept from onChanged: a controller would need disposing after the sheet.
  var text = '';
  var saving = false;
  String? error;
  return showAppSheet<FridgeSpace>(
    context,
    builder: (context) => Consumer(
      builder: (context, ref, _) => StatefulBuilder(
        builder: (context, setState) {
          Future<void> send() async {
            if (text.trim().isEmpty) {
              return setState(() => error = context.l10n.fridgeSpaceFillIn);
            }
            setState(() {
              saving = true;
              error = null;
            });
            try {
              final space = await submit(ref, text.trim());
              if (context.mounted) Navigator.pop(context, space);
            } catch (e) {
              setState(() {
                saving = false;
                error = ApiException.messageFor(e, context.l10n);
              });
            }
          }

          return Padding(
            padding: EdgeInsets.fromLTRB(
              22,
              0,
              22,
              22 + MediaQuery.viewInsetsOf(context).bottom,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 12,
              children: [
                Text(
                  title,
                  style: AppText.nunito(
                    20,
                    FontWeight.w800,
                    Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                TextField(
                  onChanged: (value) => text = value,
                  autofocus: true,
                  onSubmitted: (_) => send(),
                  decoration: InputDecoration(
                    hintText: label,
                    errorText: error,
                    filled: true,
                    fillColor: Theme.of(context).colorScheme.surface,
                    border: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                    ),
                  ),
                ),
                ?extra,
                FilledButton(
                  onPressed: saving ? null : send,
                  child: Text(action),
                ),
              ],
            ),
          );
        },
      ),
    ),
  );
}
