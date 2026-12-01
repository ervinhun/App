import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import 'package:app/core/api/generated/export.dart';
import 'package:app/core/auth/token_storage.dart';
import 'package:app/features/auth/presentation/auth_controller.dart';
import 'package:app/features/settings/data/account_api.dart';
import 'package:app/features/settings/presentation/widgets/settings_widgets.dart';
import 'package:app/l10n/generated/app_localizations.dart';

/// How the user signed in; null when unknown (a session from before it was stored).
final _signInMethodProvider = FutureProvider.autoDispose<String?>(
  (ref) => ref.watch(tokenStorageProvider).readSignInMethod(),
);

/// The signed-in user's own account.
class AccountPage extends ConsumerWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final user = ref.watch(authControllerProvider).value;
    final api = ref.read(accountApiProvider);
    // Changing the e-mail or password only makes sense for password accounts.
    final withPassword = ref.watch(_signInMethodProvider).value == 'password';

    Future<void> changeName() async {
      final v = await showFieldsDialog(
        context,
        title: l10n.changeDisplayName,
        confirmLabel: l10n.save,
        fields: [
          DialogField(l10n.displayName, initial: user?.displayName ?? ''),
        ],
      );
      if (v == null || user == null || !context.mounted) return;
      if (await runAction(context, () => api.changeDisplayName(v[0]))) {
        ref
            .read(authControllerProvider.notifier)
            .updateUser(
              UserDto(
                id: user.id,
                email: user.email,
                displayName: v[0],
                locale: user.locale,
              ),
            );
      }
    }

    Future<void> changeEmail() async {
      final v = await showFieldsDialog(
        context,
        title: l10n.changeEmail,
        confirmLabel: l10n.save,
        fields: [
          DialogField(
            l10n.email,
            initial: user?.email ?? '',
            keyboard: TextInputType.emailAddress,
          ),
          DialogField(l10n.currentPassword, obscure: true),
        ],
      );
      if (v == null || user == null || !context.mounted) return;
      if (await runAction(context, () => api.changeEmail(v[0], v[1]))) {
        ref
            .read(authControllerProvider.notifier)
            .updateUser(
              UserDto(
                id: user.id,
                email: v[0],
                displayName: user.displayName,
                locale: user.locale,
              ),
            );
      }
    }

    Future<void> changePassword() async {
      final v = await showFieldsDialog(
        context,
        title: l10n.changePassword,
        confirmLabel: l10n.save,
        fields: [
          DialogField(l10n.currentPassword, obscure: true),
          DialogField(l10n.newPassword, obscure: true),
        ],
      );
      if (v == null || !context.mounted) return;
      await runAction(context, () => api.changePassword(v[0], v[1]));
    }

    Future<void> signOut() async {
      if (!await confirmDialog(
        context,
        message: l10n.signOutConfirm,
        confirmLabel: l10n.signOut,
      )) {
        return;
      }
      // The router sends signed-out users to login, closing the sheet with it.
      await ref.read(authControllerProvider.notifier).signOut();
    }

    Future<void> deleteAccount() async {
      final v = await showFieldsDialog(
        context,
        title: l10n.deleteAccount,
        message: l10n.deleteAccountWarning,
        confirmLabel: l10n.deleteAccount,
        fields: [
          DialogField(l10n.deleteAccountTypeWord),
          if (withPassword) DialogField(l10n.currentPassword, obscure: true),
        ],
      );
      if (v == null || !context.mounted) return;
      if (!await runAction(
        context,
        () => api.deleteAccount(v[0], withPassword ? v[1] : null),
      )) {
        return;
      }
      // The backend already ended every session, so only this device is left to clear.
      // The router sends signed-out users to login, closing the sheet with it.
      await ref.read(authControllerProvider.notifier).endSession();
    }

    return SettingsScaffold(
      title: l10n.userSettings,
      children: [
        SettingsSection(
          children: [
            SettingsTile(
              icon: LucideIcons.pencil,
              title: l10n.changeDisplayName,
              subtitle: user?.displayName,
              showChevron: true,
              onTap: changeName,
            ),
            if (withPassword) ...[
              SettingsTile(
                icon: LucideIcons.mail,
                title: l10n.changeEmail,
                subtitle: user?.email,
                showChevron: true,
                onTap: changeEmail,
              ),
              SettingsTile(
                icon: LucideIcons.keyRound,
                title: l10n.changePassword,
                showChevron: true,
                onTap: changePassword,
              ),
            ],
          ],
        ),
        SettingsSection(
          children: [
            SettingsTile(
              icon: LucideIcons.logOut,
              title: l10n.signOut,
              destructive: true,
              onTap: signOut,
            ),
            SettingsTile(
              icon: LucideIcons.trash2,
              title: l10n.deleteAccount,
              destructive: true,
              onTap: deleteAccount,
            ),
          ],
        ),
      ],
    );
  }
}
