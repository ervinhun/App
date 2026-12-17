import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'package:app/core/api/api_client.dart';
import 'package:app/core/featureflags/feature_flags.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/theme/app_text.dart';
import 'package:app/features/auth/data/guest_mode.dart';
import 'package:app/features/auth/presentation/auth_controller.dart';
import 'package:app/features/notifications/presentation/notifications_controller.dart';
import 'package:app/features/notifications/presentation/notifications_off_dialog.dart';
import 'package:app/features/settings/presentation/settings_home.dart';
import 'package:app/l10n/generated/app_localizations.dart';

/// The Settings tab: the account, and fridge management, which is a
/// placeholder with a button that sends a test notification for now.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _sendTest(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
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
            content: Text('Sent: $body'),
            behavior: SnackBarBehavior.floating,
            persist: false,
            duration: const Duration(seconds: 5),
          ),
        );
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(ApiException.messageFor(e)),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authControllerProvider).value;
    return Scaffold(
      backgroundColor: AppColors.canvas,
      appBar: AppBar(
        backgroundColor: AppColors.canvas,
        title: const Text('Settings'),
        actions: [
          if (user != null)
            IconButton(
              tooltip: 'Sign out',
              icon: const Icon(Icons.logout),
              // The food stays on the phone (see `AuthController.endSession`).
              onPressed: () =>
                  ref.read(authControllerProvider.notifier).signOut(),
            ),
        ],
      ),
      body: ListView(
        // Clear of the floating navigation bar, whose height the shell adds.
        padding: EdgeInsets.fromLTRB(
          22,
          8,
          22,
          24 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          const _Heading('Account'),
          if (user == null) ...[
            const Text(
              "You're using FridgeFriend as a guest. Your food is saved on "
              'this phone only. Sign in to keep it safe and share your fridge: '
              'your food comes with you.',
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => ref.read(guestModeProvider.notifier).leave(),
              child: const Text('Sign in or create an account'),
            ),
          ] else ...[
            Text('Signed in as ${user.displayName}'),
            // Feature flag example: shown only when FeatureHub enables it.
            if (ref.watch(featureEnabledProvider('createContainer')).value ??
                false)
              const Text('createContainer is on'),
          ],
          const SizedBox(height: 12),
          // The app's settings (language, theme, devices, privacy policy).
          Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton.icon(
              onPressed: () => showSettings(context),
              icon: const Icon(LucideIcons.settings),
              label: Text(AppLocalizations.of(context).settings),
            ),
          ),
          const SizedBox(height: 28),
          const _Heading('Your fridges'),
          const Text('Fridge management is coming soon.'),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerLeft,
            child: FilledButton.icon(
              onPressed: () => _sendTest(context, ref),
              icon: const Icon(LucideIcons.bellRing),
              label: const Text('Send test notification'),
            ),
          ),
          if (ref.watch(featureEnabledProvider('test1')).value ?? false)
            Align(
              alignment: Alignment.centerLeft,
              child: FilledButton.icon(
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (_) =>
                      const AlertDialog(content: Text('This is enabled')),
                ),
                icon: const Icon(LucideIcons.circleCheck),
                label: const Text('Feature test1 is enabled'),
              ),
            ),
        ],
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text,
      style: AppText.nunito(20, FontWeight.w800, AppColors.textPrimary),
    ),
  );
}
