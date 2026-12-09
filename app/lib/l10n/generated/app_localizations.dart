import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_da.dart';
import 'app_localizations_en.dart';
import 'app_localizations_hu.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('da'),
    Locale('en'),
    Locale('hu'),
  ];

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @subscribe.
  ///
  /// In en, this message translates to:
  /// **'Subscribe'**
  String get subscribe;

  /// No description provided for @restoreSubscription.
  ///
  /// In en, this message translates to:
  /// **'Restore subscription'**
  String get restoreSubscription;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon.'**
  String get comingSoon;

  /// No description provided for @accountSection.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountSection;

  /// No description provided for @generalSection.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get generalSection;

  /// No description provided for @userSettings.
  ///
  /// In en, this message translates to:
  /// **'User settings'**
  String get userSettings;

  /// No description provided for @devices.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get devices;

  /// No description provided for @fridges.
  ///
  /// In en, this message translates to:
  /// **'Fridges'**
  String get fridges;

  /// No description provided for @barcodeDatabases.
  ///
  /// In en, this message translates to:
  /// **'Barcode databases'**
  String get barcodeDatabases;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of service'**
  String get termsOfService;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountWarning.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your account and the fridges only you are in. You leave all other fridges. This cannot be undone.\n\nType DELETE to confirm.'**
  String get deleteAccountWarning;

  /// No description provided for @deleteAccountTypeWord.
  ///
  /// In en, this message translates to:
  /// **'Type DELETE'**
  String get deleteAccountTypeWord;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get systemDefault;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @changeDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Change display name'**
  String get changeDisplayName;

  /// No description provided for @changeEmail.
  ///
  /// In en, this message translates to:
  /// **'Change e-mail'**
  String get changeEmail;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePassword;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @signOutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Sign out of FridgeFriend on this device?'**
  String get signOutConfirm;

  /// No description provided for @displayName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get displayName;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'E-mail'**
  String get email;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get currentPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @leave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get leave;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @join.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get join;

  /// No description provided for @thisDevice.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get thisDevice;

  /// No description provided for @lastActive.
  ///
  /// In en, this message translates to:
  /// **'Last active {date}'**
  String lastActive(String date);

  /// No description provided for @logOutDevice.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOutDevice;

  /// No description provided for @logOutDeviceConfirm.
  ///
  /// In en, this message translates to:
  /// **'Log out {device}?'**
  String logOutDeviceConfirm(String device);

  /// No description provided for @noDevices.
  ///
  /// In en, this message translates to:
  /// **'No signed-in devices.'**
  String get noDevices;

  /// No description provided for @createFridge.
  ///
  /// In en, this message translates to:
  /// **'Create a fridge'**
  String get createFridge;

  /// No description provided for @joinFridge.
  ///
  /// In en, this message translates to:
  /// **'Join with invite code'**
  String get joinFridge;

  /// No description provided for @fridgeName.
  ///
  /// In en, this message translates to:
  /// **'Fridge name'**
  String get fridgeName;

  /// No description provided for @inviteCode.
  ///
  /// In en, this message translates to:
  /// **'Invite code'**
  String get inviteCode;

  /// No description provided for @copyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get copyCode;

  /// No description provided for @codeCopied.
  ///
  /// In en, this message translates to:
  /// **'Code copied'**
  String get codeCopied;

  /// No description provided for @regenerateCode.
  ///
  /// In en, this message translates to:
  /// **'Generate a new code'**
  String get regenerateCode;

  /// No description provided for @members.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get members;

  /// No description provided for @owner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get owner;

  /// No description provided for @canPut.
  ///
  /// In en, this message translates to:
  /// **'Can add food'**
  String get canPut;

  /// No description provided for @canUse.
  ///
  /// In en, this message translates to:
  /// **'Can use food'**
  String get canUse;

  /// No description provided for @removeMemberConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from this fridge?'**
  String removeMemberConfirm(String name);

  /// No description provided for @leaveFridge.
  ///
  /// In en, this message translates to:
  /// **'Leave fridge'**
  String get leaveFridge;

  /// No description provided for @leaveFridgeConfirm.
  ///
  /// In en, this message translates to:
  /// **'Leave {fridge}?'**
  String leaveFridgeConfirm(String fridge);

  /// No description provided for @deleteFridge.
  ///
  /// In en, this message translates to:
  /// **'Delete fridge'**
  String get deleteFridge;

  /// No description provided for @deleteFridgeConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete {fridge} and everything in it?'**
  String deleteFridgeConfirm(String fridge);

  /// No description provided for @renameFridge.
  ///
  /// In en, this message translates to:
  /// **'Rename fridge'**
  String get renameFridge;

  /// No description provided for @noFridges.
  ///
  /// In en, this message translates to:
  /// **'You have no fridges yet.'**
  String get noFridges;

  /// No description provided for @memberCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 member} other{{count} members}}'**
  String memberCount(int count);

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @firstWarning.
  ///
  /// In en, this message translates to:
  /// **'First warning'**
  String get firstWarning;

  /// No description provided for @dangerNotice.
  ///
  /// In en, this message translates to:
  /// **'Danger notice'**
  String get dangerNotice;

  /// No description provided for @daysBefore.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day before} other{{count} days before}}'**
  String daysBefore(int count);

  /// No description provided for @sendTestNotification.
  ///
  /// In en, this message translates to:
  /// **'Send test notification'**
  String get sendTestNotification;

  /// No description provided for @accessUntil.
  ///
  /// In en, this message translates to:
  /// **'Access until {date}'**
  String accessUntil(String date);

  /// No description provided for @limitAccess.
  ///
  /// In en, this message translates to:
  /// **'Limit access until…'**
  String get limitAccess;

  /// No description provided for @removeAccessLimit.
  ///
  /// In en, this message translates to:
  /// **'Remove time limit'**
  String get removeAccessLimit;

  /// No description provided for @notificationsAllowSystem.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off in the system settings.'**
  String get notificationsAllowSystem;

  /// No description provided for @scanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan a barcode'**
  String get scanTitle;

  /// No description provided for @scanConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Product data from Open Food Facts'**
  String get scanConsentTitle;

  /// No description provided for @scanConsentBody.
  ///
  /// In en, this message translates to:
  /// **'Barcodes are looked up in a database from Open Food Facts (openfoodfacts.org). When a product is not in a database on your phone, the barcode is sent to their website. We do not share your account or fridge data with them, but like any website they can see your internet address.'**
  String get scanConsentBody;

  /// No description provided for @scanConsentAccept.
  ///
  /// In en, this message translates to:
  /// **'I understand'**
  String get scanConsentAccept;

  /// No description provided for @scanNotProduct.
  ///
  /// In en, this message translates to:
  /// **'That is not a product barcode.'**
  String get scanNotProduct;

  /// No description provided for @scanNotFound.
  ///
  /// In en, this message translates to:
  /// **'Product {code} was not found.'**
  String scanNotFound(String code);

  /// No description provided for @scanOffline.
  ///
  /// In en, this message translates to:
  /// **'Not in your downloaded databases, and Open Food Facts could not be reached.'**
  String get scanOffline;

  /// No description provided for @scanFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not look up {code}.'**
  String scanFailed(String code);

  /// No description provided for @scanAttribution.
  ///
  /// In en, this message translates to:
  /// **'Contains data from Open Food Facts (openfoodfacts.org), available under the Open Database License (ODbL).'**
  String get scanAttribution;

  /// No description provided for @cameraDenied.
  ///
  /// In en, this message translates to:
  /// **'Camera access is needed to scan barcodes. Allow it for FridgeFriend in your phone settings.'**
  String get cameraDenied;

  /// No description provided for @cameraFailed.
  ///
  /// In en, this message translates to:
  /// **'The camera could not be started.'**
  String get cameraFailed;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettings;

  /// No description provided for @databasesIntro.
  ///
  /// In en, this message translates to:
  /// **'Download the countries you shop in to scan products without internet. Anything not found is looked up on Open Food Facts.'**
  String get databasesIntro;

  /// No description provided for @databaseDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete the {name} database? Scanning falls back to the internet for its products.'**
  String databaseDeleteConfirm(String name);

  /// No description provided for @tapToRetry.
  ///
  /// In en, this message translates to:
  /// **'Tap to retry'**
  String get tapToRetry;

  /// No description provided for @databaseDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get databaseDownloaded;

  /// No description provided for @databaseUpdateAvailable.
  ///
  /// In en, this message translates to:
  /// **'Update available'**
  String get databaseUpdateAvailable;

  /// No description provided for @databaseUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get databaseUpdate;

  /// No description provided for @databaseDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get databaseDownload;

  /// No description provided for @databaseProducts.
  ///
  /// In en, this message translates to:
  /// **'{count} products'**
  String databaseProducts(int count);

  /// No description provided for @databaseUpdated.
  ///
  /// In en, this message translates to:
  /// **'updated {date}'**
  String databaseUpdated(String date);

  /// No description provided for @databaseInvalid.
  ///
  /// In en, this message translates to:
  /// **'The downloaded database is not valid.'**
  String get databaseInvalid;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['da', 'en', 'hu'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'da':
      return AppLocalizationsDa();
    case 'en':
      return AppLocalizationsEn();
    case 'hu':
      return AppLocalizationsHu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
