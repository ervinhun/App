// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get settings => 'Settings';

  @override
  String get close => 'Close';

  @override
  String get subscribe => 'Subscribe';

  @override
  String get restoreSubscription => 'Restore subscription';

  @override
  String get comingSoon => 'Coming soon.';

  @override
  String get accountSection => 'Account';

  @override
  String get generalSection => 'General';

  @override
  String get userSettings => 'User settings';

  @override
  String get devices => 'Devices';

  @override
  String get language => 'Language';

  @override
  String get theme => 'Theme';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get termsOfService => 'Terms of service';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountWarning =>
      'This permanently deletes your account and the fridges only you are in. You leave all other fridges. This cannot be undone.\n\nType DELETE to confirm.';

  @override
  String get deleteAccountTypeWord => 'Type DELETE';

  @override
  String get systemDefault => 'System default';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get changeDisplayName => 'Change display name';

  @override
  String get changeEmail => 'Change e-mail';

  @override
  String get changePassword => 'Change password';

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutConfirm => 'Sign out of FridgeFriend on this device?';

  @override
  String get displayName => 'Display name';

  @override
  String get email => 'E-mail';

  @override
  String get currentPassword => 'Current password';

  @override
  String get newPassword => 'New password';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get thisDevice => 'This device';

  @override
  String lastActive(String date) {
    return 'Last active $date';
  }

  @override
  String get logOutDevice => 'Log out';

  @override
  String logOutDeviceConfirm(String device) {
    return 'Log out $device?';
  }

  @override
  String get noDevices => 'No signed-in devices.';

  @override
  String get retry => 'Try again';

  @override
  String get notifications => 'Notifications';

  @override
  String get firstWarning => 'First warning';

  @override
  String get dangerNotice => 'Danger notice';

  @override
  String daysBefore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days before',
      one: '1 day before',
    );
    return '$_temp0';
  }

  @override
  String get sendTestNotification => 'Send test notification';

  @override
  String get notificationsAllowSystem =>
      'Notifications are off in the system settings.';
}
