import 'dart:io' show Platform;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:app/core/featureflags/feature_flags.dart';
import 'package:app/features/auth/data/guest_mode.dart';
import 'package:app/features/auth/presentation/auth_controller.dart';
import 'package:app/core/theme/app_dimens.dart';
import 'package:app/features/fridges/presentation/fridges_page.dart';
import 'package:app/features/scanning/data/barcode_database_store.dart';
import 'package:app/features/scanning/presentation/barcode_databases_page.dart';
import 'package:app/features/settings/data/settings_controller.dart';
import 'package:app/features/settings/domain/app_settings.dart';
import 'package:app/features/settings/presentation/account_page.dart';
import 'package:app/features/settings/presentation/choice_page.dart';
import 'package:app/features/settings/presentation/devices_page.dart';
import 'package:app/features/settings/presentation/notifications_page.dart';
import 'package:app/features/settings/presentation/widgets/settings_widgets.dart';
import 'package:app/l10n/generated/app_localizations.dart';

/// Where "Privacy policy" opens.
final _privacyPolicyUrl = Uri.parse(
  'https://ervinhun.github.io/FridgeFriend-documents/PRIVACY_POLICY.html',
);

/// Where "Terms of service" opens: the store's standard terms, as the app has none of its own.
/// shortcut: Google has no standard app EULA, so Android gets Play's terms; replace with our own page when we write one.
final _termsOfServiceUrl = Uri.parse(
  Platform.isIOS
      ? 'https://www.apple.com/legal/internet-services/itunes/dev/stdeula/'
      : 'https://play.google.com/about/play-terms/',
);

/// iPhone: a native sheet whose sub pages slide inside it. Android: a page.
void showSettings(BuildContext context) {
  if (Theme.of(context).platform == TargetPlatform.iOS) {
    showCupertinoSheet<void>(
      context: context,
      useNestedNavigation: true,
      topGap: AppDimens.sheetTopGap,
      scrollableBuilder: (_, controller) =>
          SettingsHome(scrollController: controller),
    );
  } else {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const SettingsHome()));
  }
}

class SettingsHome extends ConsumerWidget {
  const SettingsHome({super.key, this.scrollController, this.isTab = false});

  final ScrollController? scrollController;

  /// Shown as the Settings tab instead of in a sheet or pushed page.
  final bool isTab;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings =
        ref.watch(settingsControllerProvider).value ?? const AppSettings();
    final controller = ref.read(settingsControllerProvider.notifier);
    final signedIn = ref.watch(authControllerProvider).value != null;
    final scanning =
        ref.watch(featureEnabledProvider('barcodeScanning')).value ?? false;
    final dbUpdates = scanning
        ? ref.watch(outdatedDatabasesProvider).value?.length ?? 0
        : 0;
    final monetization =
        ref.watch(featureEnabledProvider('monetizationApp')).value ?? false;

    return SettingsScaffold(
      title: l10n.settings,
      scrollController: scrollController,
      isTab: isTab,
      children: [
        if (monetization)
          SettingsSection(
            children: [
              SettingsTile(
                icon: LucideIcons.sparkles,
                title: l10n.subscribe,
                showChevron: true,
                onTap: () => showSnack(context, l10n.comingSoon),
              ),
              SettingsTile(
                icon: LucideIcons.refreshCw,
                title: l10n.restoreSubscription,
                onTap: () => showSnack(context, l10n.comingSoon),
              ),
            ],
          ),
        SettingsSection(
          label: l10n.accountSection,
          children: [
            if (!signedIn)
              // A guest has no account to edit or devices to list.
              SettingsTile(
                icon: LucideIcons.logIn,
                title: l10n.settingsSignInOrCreate,
                subtitle: l10n.settingsGuestBody,
                onTap: () => ref.read(guestModeProvider.notifier).leave(),
              )
            else ...[
              SettingsTile(
                icon: LucideIcons.userRound,
                title: l10n.userSettings,
                showChevron: true,
                onTap: () => pushSettingsPage(context, const AccountPage()),
              ),
              SettingsTile(
                icon: LucideIcons.smartphone,
                title: l10n.devices,
                showChevron: true,
                onTap: () => pushSettingsPage(context, const DevicesPage()),
              ),
              SettingsTile(
                icon: LucideIcons.refrigerator,
                title: l10n.fridgesManage,
                showChevron: true,
                onTap: () => pushSettingsPage(context, const FridgesPage()),
              ),
            ],
          ],
        ),
        SettingsSection(
          label: l10n.generalSection,
          children: [
            SettingsTile(
              icon: LucideIcons.bell,
              title: l10n.notifications,
              showChevron: true,
              onTap: () => pushSettingsPage(context, const NotificationsPage()),
            ),
            SettingsTile(
              icon: LucideIcons.globe,
              title: l10n.language,
              subtitle:
                  AppSettings.languages[settings.locale] ?? l10n.systemDefault,
              showChevron: true,
              onTap: () => pushSettingsPage(
                context,
                ChoicePage<Locale?>(
                  title: (l) => l.language,
                  selected: () =>
                      ref.read(settingsControllerProvider).value?.locale,
                  onSelect: controller.setLocale,
                  options: (l) => [
                    (null, l.systemDefault),
                    for (final e in AppSettings.languages.entries)
                      (e.key, e.value),
                  ],
                ),
              ),
            ),
            SettingsTile(
              icon: LucideIcons.moon,
              title: l10n.theme,
              subtitle: switch (settings.themeMode) {
                ThemeMode.system => l10n.systemDefault,
                ThemeMode.light => l10n.themeLight,
                ThemeMode.dark => l10n.themeDark,
              },
              showChevron: true,
              onTap: () => pushSettingsPage(
                context,
                ChoicePage<ThemeMode>(
                  title: (l) => l.theme,
                  selected: () =>
                      ref.read(settingsControllerProvider).value?.themeMode ??
                      ThemeMode.system,
                  onSelect: controller.setThemeMode,
                  options: (l) => [
                    (ThemeMode.system, l.systemDefault),
                    (ThemeMode.light, l.themeLight),
                    (ThemeMode.dark, l.themeDark),
                  ],
                ),
              ),
            ),
            if (scanning)
              SettingsTile(
                icon: LucideIcons.scanBarcode,
                title: l10n.barcodeDatabases,
                trailing: dbUpdates > 0 ? Badge.count(count: dbUpdates) : null,
                showChevron: true,
                onTap: () =>
                    pushSettingsPage(context, const BarcodeDatabasesPage()),
              ),
            SettingsTile(
              icon: LucideIcons.shieldCheck,
              title: l10n.privacyPolicy,
              onTap: () => launchUrl(
                _privacyPolicyUrl,
                mode: LaunchMode.inAppBrowserView,
              ),
            ),
            SettingsTile(
              icon: LucideIcons.fileText,
              title: l10n.termsOfService,
              onTap: () => launchUrl(
                _termsOfServiceUrl,
                mode: LaunchMode.inAppBrowserView,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
