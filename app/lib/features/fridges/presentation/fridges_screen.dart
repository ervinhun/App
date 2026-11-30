import 'package:app/core/featureflags/feature_flags.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:app/core/api/api_client.dart';
import 'package:app/features/notifications/presentation/notifications_controller.dart';
import 'package:app/features/notifications/presentation/notifications_off_dialog.dart';

import 'package:app/l10n/app_localizations.dart';

/// The "Management" tab: a placeholder for fridge management, with a button
/// that sends a test notification.
class FridgesScreen extends ConsumerWidget {
  const FridgesScreen({super.key});

  Future<void> _sendTest(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    final notifications = ref.read(notificationsControllerProvider);
    try {
      if (!await notifications.ensureAllowed()) {
        if (context.mounted && await showNotificationsOffDialog(context)) {
          await notifications.openSystemSettings();
        }
        return;
      }
      final body = await notifications.sendTest();
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(l10n.tr('fridges.testSent', args: {'body': body})),
            persist: false,
            duration: const Duration(seconds: 5),
          ),
        );
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text(ApiException.messageFor(e, l10n))),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.tr('fridges.title'))),
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(context.l10n.tr('fridges.comingSoon')),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => _sendTest(context, ref),
            icon: const Icon(LucideIcons.bellRing),
            label: Text(context.l10n.tr('fridges.sendTest')),
          ),
          if (ref.watch(featureEnabledProvider('test1')).value ?? false)
            FilledButton.icon(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (context) => AlertDialog(
                  content: Text(context.l10n.tr('fridges.test1Dialog')),
                ),
              ),
              icon: const Icon(LucideIcons.circleCheck),
              label: Text(context.l10n.tr('fridges.test1Enabled')),
            ),
        ],
      ),
    ),
  );
}
