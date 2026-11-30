import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoDialogAction;
import 'package:material_ui/material_ui.dart';

import 'package:app/l10n/app_localizations.dart';

/// A native alert saying expiry reminders stay off until notifications are
/// allowed. Returns true if the user chose to open the system settings.
Future<bool> showNotificationsOffDialog(BuildContext context) async {
  final open = await showAdaptiveDialog<bool>(
    context: context,
    builder: (context) => AlertDialog.adaptive(
      title: Text(context.l10n.tr('notificationsOff.title')),
      content: Text(context.l10n.tr('notificationsOff.body')),
      actions: [
        _action(
          context: context,
          onPressed: () => Navigator.pop(context, false),
          child: Text(context.l10n.tr('notificationsOff.notNow')),
        ),
        _action(
          context: context,
          onPressed: () => Navigator.pop(context, true),
          child: Text(context.l10n.tr('notificationsOff.openSettings')),
        ),
      ],
    ),
  );
  return open ?? false;
}

Widget _action({
  required BuildContext context,
  required VoidCallback onPressed,
  required Widget child,
}) => switch (Theme.of(context).platform) {
  TargetPlatform.iOS || TargetPlatform.macOS => CupertinoDialogAction(
    onPressed: onPressed,
    child: child,
  ),
  _ => TextButton(onPressed: onPressed, child: child),
};
