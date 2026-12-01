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
  String get fridges => 'Fridges';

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
  String get remove => 'Remove';

  @override
  String get leave => 'Leave';

  @override
  String get create => 'Create';

  @override
  String get join => 'Join';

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
  String get createFridge => 'Create a fridge';

  @override
  String get joinFridge => 'Join with invite code';

  @override
  String get fridgeName => 'Fridge name';

  @override
  String get inviteCode => 'Invite code';

  @override
  String get copyCode => 'Copy code';

  @override
  String get codeCopied => 'Code copied';

  @override
  String get regenerateCode => 'Generate a new code';

  @override
  String get members => 'Members';

  @override
  String get owner => 'Owner';

  @override
  String get canPut => 'Can add food';

  @override
  String get canUse => 'Can use food';

  @override
  String removeMemberConfirm(String name) {
    return 'Remove $name from this fridge?';
  }

  @override
  String get leaveFridge => 'Leave fridge';

  @override
  String leaveFridgeConfirm(String fridge) {
    return 'Leave $fridge?';
  }

  @override
  String get deleteFridge => 'Delete fridge';

  @override
  String deleteFridgeConfirm(String fridge) {
    return 'Delete $fridge and everything in it?';
  }

  @override
  String get renameFridge => 'Rename fridge';

  @override
  String get noFridges => 'You have no fridges yet.';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
    );
    return '$_temp0';
  }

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
  String accessUntil(String date) {
    return 'Access until $date';
  }

  @override
  String get limitAccess => 'Limit access until…';

  @override
  String get removeAccessLimit => 'Remove time limit';

  @override
  String get notificationsAllowSystem =>
      'Notifications are off in the system settings.';
}
