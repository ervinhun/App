import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import 'package:app/core/api/api_client.dart';
import 'package:app/core/api/generated/export.dart';
import 'package:app/features/notifications/domain/notification_settings.dart';
import 'package:app/features/notifications/presentation/notifications_controller.dart';
import 'package:app/features/notifications/presentation/notifications_off_dialog.dart';
import 'package:app/features/notifications/presentation/send_test_notification.dart';
import 'package:app/features/settings/presentation/widgets/settings_widgets.dart';
import 'package:app/l10n/generated/app_localizations.dart';

/// How far ahead the warning can be set, in days.
const _maxWarningDays = 30;

final _enabledProvider = FutureProvider.autoDispose<bool>(
  (ref) => ref.watch(notificationsControllerProvider).isEnabled(),
);

typedef _FridgeSettings = ({
  FridgeResponse fridge,
  NotificationSettingsResponse settings,
});

final _fridgeSettingsProvider =
    FutureProvider.autoDispose<List<_FridgeSettings>>((ref) async {
      final dio = ref.watch(dioProvider);
      final fridges = await apiCall(FridgesClient(dio).getMine());
      return Future.wait([
        for (final f in fridges)
          apiCall(
            NotificationSettingsClient(dio)
                .getApiFridgesFridgeIdNotificationSettings(fridgeId: f.id!),
          ).then((s) => (fridge: f, settings: s)),
      ]);
    });

/// Reminders on/off, and per fridge how many days ahead the first warning and
/// the danger notice come.
class NotificationsPage extends ConsumerWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final enabled = ref.watch(_enabledProvider).value ?? true;
    final fridges = ref.watch(_fridgeSettingsProvider);

    Future<void> toggle(bool on) async {
      final ok = await ref.read(notificationsControllerProvider).setEnabled(on);
      if (!ok && context.mounted && await showNotificationsOffDialog(context)) {
        await ref.read(notificationsControllerProvider).openSystemSettings();
      }
      ref.invalidate(_enabledProvider);
    }

    Future<void> save(_FridgeSettings f, {int? warning, int? danger}) async {
      final current = NotificationSettings.fromNotificationSettingsResponse(
        f.settings,
      );
      final next = NotificationSettings(
        warningDaysBefore: warning ?? current.warningDaysBefore,
        dangerDaysBefore: danger ?? current.dangerDaysBefore,
        hour: current.hour,
        minute: current.minute,
      );
      final saved = await runAction(
        context,
        () => apiCall(
          NotificationSettingsClient(ref.read(dioProvider)).update(
            fridgeId: f.fridge.id!,
            body: SaveNotificationSettingsRequest(
              warningDaysBefore: next.warningDaysBefore,
              dangerDaysBefore: next.dangerDaysBefore,
              notificationTime: next.toJson()['notificationTime'] as String,
              // Kept as it is: only the days change here.
              recipientsScope: f.settings.recipientsScope ?? 'all',
              recipientUserIds: f.settings.recipientUserIds,
            ),
          ),
        ),
      );
      if (!saved) return;
      ref.invalidate(_fridgeSettingsProvider);
      await ref.read(notificationsControllerProvider).refresh();
    }

    return SettingsScaffold(
      title: l10n.notifications,
      children: [
        SettingsSection(
          children: [
            SettingsTile(
              icon: LucideIcons.bell,
              title: l10n.notifications,
              trailing: Switch(value: enabled, onChanged: toggle),
              onTap: () => toggle(!enabled),
            ),
          ],
        ),
        if (enabled)
          fridges.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => SettingsTile(
              title: ApiException.messageFor(e, l10n),
              subtitle: l10n.retry,
              onTap: () => ref.invalidate(_fridgeSettingsProvider),
            ),
            data: (list) => Column(
              children: [for (final f in list) _fridgeSection(l10n, f, save)],
            ),
          ),
        SettingsSection(
          children: [
            SettingsTile(
              icon: LucideIcons.bellRing,
              title: l10n.sendTestNotification,
              onTap: () => sendTestNotification(context, ref),
            ),
          ],
        ),
      ],
    );
  }

  Widget _fridgeSection(
    AppLocalizations l10n,
    _FridgeSettings f,
    Future<void> Function(_FridgeSettings, {int? warning, int? danger}) save,
  ) {
    final s = NotificationSettings.fromNotificationSettingsResponse(f.settings);
    // The warning always comes before the danger notice.
    return SettingsSection(
      label: f.fridge.name,
      children: [
        SettingsTile(
          icon: LucideIcons.triangleAlert,
          title: l10n.firstWarning,
          subtitle: l10n.daysBefore(s.warningDaysBefore),
          trailing: _Stepper(
            onMinus: s.warningDaysBefore > s.dangerDaysBefore + 1
                ? () => save(f, warning: s.warningDaysBefore - 1)
                : null,
            onPlus: s.warningDaysBefore < _maxWarningDays
                ? () => save(f, warning: s.warningDaysBefore + 1)
                : null,
          ),
        ),
        SettingsTile(
          icon: LucideIcons.octagonAlert,
          title: l10n.dangerNotice,
          subtitle: l10n.daysBefore(s.dangerDaysBefore),
          trailing: _Stepper(
            onMinus: s.dangerDaysBefore > 0
                ? () => save(f, danger: s.dangerDaysBefore - 1)
                : null,
            onPlus: s.dangerDaysBefore < s.warningDaysBefore - 1
                ? () => save(f, danger: s.dangerDaysBefore + 1)
                : null,
          ),
        ),
      ],
    );
  }
}

class _Stepper extends StatelessWidget {
  const _Stepper({this.onMinus, this.onPlus});

  final VoidCallback? onMinus;
  final VoidCallback? onPlus;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      IconButton(onPressed: onMinus, icon: const Icon(LucideIcons.minus)),
      IconButton(onPressed: onPlus, icon: const Icon(LucideIcons.plus)),
    ],
  );
}
