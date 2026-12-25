import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import 'package:app/features/fridges/data/fridge_spaces_controller.dart';
import 'package:app/features/fridges/domain/fridge_member.dart';
import 'package:app/features/settings/presentation/widgets/settings_widgets.dart';
import 'package:app/l10n/l10n.dart';

/// The owner's view of one member: what they may do, and until when. Every
/// change is saved at once.
class MemberPage extends ConsumerWidget {
  const MemberPage({super.key, required this.fridgeId, required this.userId});

  final String fridgeId;
  final String userId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final member = ref
        .watch(fridgeMembersProvider(fridgeId))
        .value
        ?.where((m) => m.userId == userId)
        .firstOrNull;
    // Not loaded, or removed in the meantime.
    if (member == null) return SettingsScaffold(title: '', children: const []);

    Future<void> save({
      bool? canPut,
      bool? canUse,
      Object? expiresAt = _keep,
    }) => runAction(
      context,
      () => ref
          .read(fridgeSpacesProvider.notifier)
          .updateMemberRights(
            fridgeId,
            userId,
            canPut: canPut ?? member.canPut,
            canUse: canUse ?? member.canUse,
            expiresAt: identical(expiresAt, _keep)
                ? member.accessExpiresAt
                : expiresAt as DateTime?,
          ),
    );

    Future<void> pickDate() async {
      final now = DateTime.now();
      final picked = await showDatePicker(
        context: context,
        initialDate: member.accessExpiresAt?.toLocal() ?? now,
        firstDate: now,
        lastDate: DateTime(now.year + 10),
      );
      // The end of that day, as the backend only takes a time in the future.
      if (picked != null) {
        await save(
          expiresAt: DateTime(
            picked.year,
            picked.month,
            picked.day,
            23,
            59,
          ).toUtc(),
        );
      }
    }

    final until = member.accessExpiresAt;
    return SettingsScaffold(
      title: member.name,
      children: [
        SettingsSection(
          children: [
            _switchTile(
              LucideIcons.plus,
              l10n.fridgeCanAdd,
              member.canPut,
              (on) => save(canPut: on),
            ),
            _switchTile(
              LucideIcons.utensils,
              l10n.fridgeCanUse,
              member.canUse,
              (on) => save(canUse: on),
            ),
          ],
        ),
        SettingsSection(
          children: [
            SettingsTile(
              icon: LucideIcons.calendarClock,
              title: l10n.fridgeAccessLimited,
              subtitle: until == null
                  ? l10n.fridgeAccessNoLimit
                  : l10n.fridgeAccessUntil(formatAccessDate(context, until)),
              showChevron: true,
              onTap: pickDate,
            ),
            if (until != null)
              SettingsTile(
                icon: LucideIcons.calendarX,
                title: l10n.fridgeAccessClear,
                onTap: () => save(expiresAt: null),
              ),
          ],
        ),
      ],
    );
  }

  static const _keep = Object();

  Widget _switchTile(
    IconData icon,
    String title,
    bool value,
    ValueChanged<bool> onChanged,
  ) => SettingsTile(
    icon: icon,
    title: title,
    trailing: Switch(value: value, onChanged: onChanged),
    onTap: () => onChanged(!value),
  );
}

/// A member's access end date, e.g. "Dec 31, 2026".
String formatAccessDate(BuildContext context, DateTime date) =>
    DateFormat.yMMMd(context.l10n.localeName).format(date.toLocal());

/// What the member list says under a name.
String memberSubtitle(BuildContext context, FridgeMember m) {
  final l10n = context.l10n;
  final role = m.isOwner ? l10n.fridgeSpaceOwner : l10n.fridgeSpaceMember;
  final until = m.accessExpiresAt;
  return until == null
      ? role
      : '$role · ${l10n.fridgeAccessUntil(formatAccessDate(context, until))}';
}
