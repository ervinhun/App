import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:app/core/api/api_client.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/features/notifications/presentation/notifications_controller.dart';
import 'package:app/features/notifications/presentation/notifications_off_dialog.dart';

/// Shows the next reminder now, or explains how to allow notifications.
Future<void> sendTestNotification(BuildContext context, WidgetRef ref) async {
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
          content: Text(l10n.settingsTestSent(body)),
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
