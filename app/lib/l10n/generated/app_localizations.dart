import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_da.dart';
import 'app_localizations_en.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_sk.dart';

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
    Locale('pl'),
    Locale('sk'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'FridgeFriend'**
  String get appTitle;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loading;

  /// No description provided for @commonTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get commonTryAgain;

  /// No description provided for @commonUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get commonUndo;

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @errorsGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorsGeneric;

  /// No description provided for @errorsOffline.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the server. Check your connection and try again.'**
  String get errorsOffline;

  /// No description provided for @errorsStatus.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong ({status}).'**
  String errorsStatus(int status);

  /// A storage location, by StorageLocation name.
  ///
  /// In en, this message translates to:
  /// **'{location, select, fridge{Fridge} freezer{Freezer} pantry{Pantry} other{}}'**
  String storage(String location);

  /// No description provided for @navMyFood.
  ///
  /// In en, this message translates to:
  /// **'My food'**
  String get navMyFood;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @navAddFood.
  ///
  /// In en, this message translates to:
  /// **'Add food'**
  String get navAddFood;

  /// No description provided for @authSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get authSignOut;

  /// No description provided for @loginName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get loginName;

  /// No description provided for @loginNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get loginNameRequired;

  /// No description provided for @loginEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get loginEmail;

  /// No description provided for @loginEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get loginEmailInvalid;

  /// No description provided for @loginPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get loginPassword;

  /// No description provided for @loginPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get loginPasswordTooShort;

  /// No description provided for @loginConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get loginConfirmPassword;

  /// No description provided for @loginPasswordsDontMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords don\'t match'**
  String get loginPasswordsDontMatch;

  /// No description provided for @loginSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginSignIn;

  /// No description provided for @loginCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get loginCreateAccount;

  /// No description provided for @loginSwitchToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Have an account? Sign in'**
  String get loginSwitchToSignIn;

  /// No description provided for @loginSwitchToRegister.
  ///
  /// In en, this message translates to:
  /// **'New here? Create an account'**
  String get loginSwitchToRegister;

  /// No description provided for @loginContinueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get loginContinueWithGoogle;

  /// No description provided for @loginContinueWithApple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get loginContinueWithApple;

  /// No description provided for @loginContinueWithEmail.
  ///
  /// In en, this message translates to:
  /// **'Continue with email'**
  String get loginContinueWithEmail;

  /// No description provided for @loginContinueAsGuest.
  ///
  /// In en, this message translates to:
  /// **'Continue as guest'**
  String get loginContinueAsGuest;

  /// No description provided for @loginOtherWays.
  ///
  /// In en, this message translates to:
  /// **'Other ways to sign in'**
  String get loginOtherWays;

  /// No description provided for @loginTagline.
  ///
  /// In en, this message translates to:
  /// **'Less waste. More ease.'**
  String get loginTagline;

  /// No description provided for @loginTermsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Terms · Privacy'**
  String get loginTermsPrivacy;

  /// No description provided for @settingsGuestBody.
  ///
  /// In en, this message translates to:
  /// **'You\'re using FridgeFriend as a guest. Your food is saved on this phone only. Sign in to keep it safe and share your fridge: your food comes with you.'**
  String get settingsGuestBody;

  /// No description provided for @settingsSignInOrCreate.
  ///
  /// In en, this message translates to:
  /// **'Sign in or create an account'**
  String get settingsSignInOrCreate;

  /// No description provided for @notificationsOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off'**
  String get notificationsOffTitle;

  /// No description provided for @notificationsOffBody.
  ///
  /// In en, this message translates to:
  /// **'You won\'t be told about food that is about to expire until you turn notifications on for FridgeFriend.'**
  String get notificationsOffBody;

  /// No description provided for @notificationsOffNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notificationsOffNotNow;

  /// No description provided for @notificationsOffOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get notificationsOffOpenSettings;

  /// No description provided for @guestFoodTitle.
  ///
  /// In en, this message translates to:
  /// **'Add food to your account?'**
  String get guestFoodTitle;

  /// No description provided for @guestFoodBody.
  ///
  /// In en, this message translates to:
  /// **'You have food saved on this phone. Would you like to add it to your account?'**
  String get guestFoodBody;

  /// No description provided for @guestFoodAddToAccount.
  ///
  /// In en, this message translates to:
  /// **'Add to account'**
  String get guestFoodAddToAccount;

  /// No description provided for @guestFoodKeepOnPhone.
  ///
  /// In en, this message translates to:
  /// **'Keep on this phone'**
  String get guestFoodKeepOnPhone;

  /// No description provided for @dashboardNotificationsUnread.
  ///
  /// In en, this message translates to:
  /// **'Notifications, unread'**
  String get dashboardNotificationsUnread;

  /// No description provided for @dashboardSearchFood.
  ///
  /// In en, this message translates to:
  /// **'Search food'**
  String get dashboardSearchFood;

  /// No description provided for @dashboardGridView.
  ///
  /// In en, this message translates to:
  /// **'Grid view'**
  String get dashboardGridView;

  /// No description provided for @dashboardListView.
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get dashboardListView;

  /// No description provided for @dashboardEmptyStorage.
  ///
  /// In en, this message translates to:
  /// **'Nothing in here yet.'**
  String get dashboardEmptyStorage;

  /// No description provided for @dashboardNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No food matches.'**
  String get dashboardNoMatches;

  /// No description provided for @dashboardComingSoon.
  ///
  /// In en, this message translates to:
  /// **'{feature} is coming soon.'**
  String dashboardComingSoon(String feature);

  /// No description provided for @dashboardFeatureSwitchingFridges.
  ///
  /// In en, this message translates to:
  /// **'Switching fridges'**
  String get dashboardFeatureSwitchingFridges;

  /// No description provided for @dashboardFeatureNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get dashboardFeatureNotifications;

  /// No description provided for @dashboardOpenedUndo.
  ///
  /// In en, this message translates to:
  /// **'{name} opened · eat by {date}'**
  String dashboardOpenedUndo(String name, DateTime date);

  /// No description provided for @dashboardAddedUndo.
  ///
  /// In en, this message translates to:
  /// **'{name} added'**
  String dashboardAddedUndo(String name);

  /// No description provided for @dashboardRemovedUndo.
  ///
  /// In en, this message translates to:
  /// **'{name} removed'**
  String dashboardRemovedUndo(String name);

  /// No description provided for @dashboardSyncRejected.
  ///
  /// In en, this message translates to:
  /// **'Some changes couldn\'t be saved: someone else removed that food, or you can no longer change this fridge.'**
  String get dashboardSyncRejected;

  /// No description provided for @dashboardSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t refresh your food. What\'s on this phone is kept, and it\'s tried again later.'**
  String get dashboardSyncFailed;

  /// No description provided for @offlineBanner.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Changes are saved on this phone and sync when you\'re back online.'**
  String get offlineBanner;

  /// No description provided for @offlineChangesWaiting.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} change is waiting.} other{{count} changes are waiting.}}'**
  String offlineChangesWaiting(int count);

  /// No description provided for @dashboardSwipeHintTitle.
  ///
  /// In en, this message translates to:
  /// **'Tip:'**
  String get dashboardSwipeHintTitle;

  /// No description provided for @dashboardSwipeHintBody.
  ///
  /// In en, this message translates to:
  /// **'swipe a card → to mark it opened, or ← to remove it.'**
  String get dashboardSwipeHintBody;

  /// No description provided for @dashboardSwipeHintClose.
  ///
  /// In en, this message translates to:
  /// **'Close tip'**
  String get dashboardSwipeHintClose;

  /// No description provided for @dashboardCantAddTo.
  ///
  /// In en, this message translates to:
  /// **'You can\'t add food to {space}.'**
  String dashboardCantAddTo(String space);

  /// No description provided for @dashboardMovedUndo.
  ///
  /// In en, this message translates to:
  /// **'{name} moved to {storage}'**
  String dashboardMovedUndo(String name, String storage);

  /// No description provided for @dashboardRemovedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} removed'**
  String dashboardRemovedCount(int count);

  /// No description provided for @dashboardSignInForSpaces.
  ///
  /// In en, this message translates to:
  /// **'Sign in to keep your food in fridge spaces you share.'**
  String get dashboardSignInForSpaces;

  /// No description provided for @dashboardSpacesFailed.
  ///
  /// In en, this message translates to:
  /// **'Your fridge spaces couldn\'t be loaded. Trying again.'**
  String get dashboardSpacesFailed;

  /// No description provided for @dashboardSwitchedTo.
  ///
  /// In en, this message translates to:
  /// **'Switched to {space}'**
  String dashboardSwitchedTo(String space);

  /// No description provided for @dashboardFirstDibs.
  ///
  /// In en, this message translates to:
  /// **'First dibs'**
  String get dashboardFirstDibs;

  /// No description provided for @dashboardFineForAWhile.
  ///
  /// In en, this message translates to:
  /// **'Fine for a while'**
  String get dashboardFineForAWhile;

  /// No description provided for @dashboardRemoveAll.
  ///
  /// In en, this message translates to:
  /// **'Remove all'**
  String get dashboardRemoveAll;

  /// No description provided for @filtersTitle.
  ///
  /// In en, this message translates to:
  /// **'Sort & filter'**
  String get filtersTitle;

  /// No description provided for @filtersButton.
  ///
  /// In en, this message translates to:
  /// **'Sort and filter'**
  String get filtersButton;

  /// No description provided for @filtersReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get filtersReset;

  /// No description provided for @filtersSortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get filtersSortBy;

  /// No description provided for @filtersShow.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get filtersShow;

  /// No description provided for @filtersShowCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Show {count} food} other{Show {count} foods}}'**
  String filtersShowCount(int count);

  /// No description provided for @filtersTapToReverse.
  ///
  /// In en, this message translates to:
  /// **'Tap again to reverse'**
  String get filtersTapToReverse;

  /// A way to sort the food, by FoodSort name.
  ///
  /// In en, this message translates to:
  /// **'{sort, select, expiry{Expiry date} added{Recently added} name{Name} other{}}'**
  String sortLabel(String sort);

  /// Which way round a FoodSort is, by its name.
  ///
  /// In en, this message translates to:
  /// **'{sort, select, expiry{Soonest first} added{Newest first} name{A to Z} other{}}'**
  String sortDetail(String sort);

  /// The other way round from sortDetail.
  ///
  /// In en, this message translates to:
  /// **'{sort, select, expiry{Latest first} added{Oldest first} name{Z to A} other{}}'**
  String sortDetailReversed(String sort);

  /// No description provided for @foodUnopened.
  ///
  /// In en, this message translates to:
  /// **'Unopened'**
  String get foodUnopened;

  /// No description provided for @foodOpenedOn.
  ///
  /// In en, this message translates to:
  /// **'Opened {date}'**
  String foodOpenedOn(DateTime date);

  /// No description provided for @foodExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get foodExpired;

  /// No description provided for @foodToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get foodToday;

  /// No description provided for @foodDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} day} other{{count} days}}'**
  String foodDaysLeft(int count);

  /// No description provided for @foodMarkOpened.
  ///
  /// In en, this message translates to:
  /// **'Mark opened'**
  String get foodMarkOpened;

  /// No description provided for @foodRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get foodRemove;

  /// No description provided for @foodDetailsType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get foodDetailsType;

  /// No description provided for @foodDetailsOpened.
  ///
  /// In en, this message translates to:
  /// **'Opened'**
  String get foodDetailsOpened;

  /// No description provided for @foodDetailsEatBy.
  ///
  /// In en, this message translates to:
  /// **'Eat by'**
  String get foodDetailsEatBy;

  /// No description provided for @foodDetailsExpiredDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'expired {days} d ago'**
  String foodDetailsExpiredDaysAgo(int days);

  /// No description provided for @foodDetailsToday.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get foodDetailsToday;

  /// No description provided for @foodDetailsInDays.
  ///
  /// In en, this message translates to:
  /// **'in {days} d'**
  String foodDetailsInDays(int days);

  /// No description provided for @foodDetailsMoveTo.
  ///
  /// In en, this message translates to:
  /// **'Move to {storage}'**
  String foodDetailsMoveTo(String storage);

  /// No description provided for @fridgeSpaceNoneTitle.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have a fridge space yet'**
  String get fridgeSpaceNoneTitle;

  /// No description provided for @fridgeSpaceNoneBody.
  ///
  /// In en, this message translates to:
  /// **'A fridge space is where your food lives: your home, your office or a flat you share. Make your own, or join one with the invite code from its owner.'**
  String get fridgeSpaceNoneBody;

  /// No description provided for @fridgeSpaceCreate.
  ///
  /// In en, this message translates to:
  /// **'Create a fridge space'**
  String get fridgeSpaceCreate;

  /// No description provided for @fridgeSpaceJoinWithCode.
  ///
  /// In en, this message translates to:
  /// **'Join with an invite code'**
  String get fridgeSpaceJoinWithCode;

  /// No description provided for @fridgeSpaceOwner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get fridgeSpaceOwner;

  /// No description provided for @fridgeSpaceMember.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get fridgeSpaceMember;

  /// No description provided for @fridgeSpaceInvite.
  ///
  /// In en, this message translates to:
  /// **'Invite people to {space}'**
  String fridgeSpaceInvite(String space);

  /// No description provided for @fridgeSpaceNewCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Make a new code?'**
  String get fridgeSpaceNewCodeTitle;

  /// No description provided for @fridgeSpaceNewCodeBody.
  ///
  /// In en, this message translates to:
  /// **'The old code stops working. Members stay.'**
  String get fridgeSpaceNewCodeBody;

  /// No description provided for @fridgeSpaceCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get fridgeSpaceCancel;

  /// No description provided for @fridgeSpaceNewCodeConfirm.
  ///
  /// In en, this message translates to:
  /// **'Make new code'**
  String get fridgeSpaceNewCodeConfirm;

  /// No description provided for @fridgeSpaceInviteHint.
  ///
  /// In en, this message translates to:
  /// **'They tap \"Join with an invite code\" and enter:'**
  String get fridgeSpaceInviteHint;

  /// No description provided for @fridgeSpaceCopyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get fridgeSpaceCopyCode;

  /// No description provided for @fridgeSpaceCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get fridgeSpaceCopied;

  /// No description provided for @fridgeSpaceMakeNewCode.
  ///
  /// In en, this message translates to:
  /// **'Make a new code'**
  String get fridgeSpaceMakeNewCode;

  /// No description provided for @fridgeSpaceNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New fridge space'**
  String get fridgeSpaceNewTitle;

  /// No description provided for @fridgeSpaceName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get fridgeSpaceName;

  /// No description provided for @fridgeSpaceCreateAction.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get fridgeSpaceCreateAction;

  /// No description provided for @fridgeSpacePickStorage.
  ///
  /// In en, this message translates to:
  /// **'Pick at least one.'**
  String get fridgeSpacePickStorage;

  /// No description provided for @fridgeSpaceJoinTitle.
  ///
  /// In en, this message translates to:
  /// **'Join a fridge space'**
  String get fridgeSpaceJoinTitle;

  /// No description provided for @fridgeSpaceInviteCode.
  ///
  /// In en, this message translates to:
  /// **'Invite code'**
  String get fridgeSpaceInviteCode;

  /// No description provided for @fridgeSpaceJoinAction.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get fridgeSpaceJoinAction;

  /// No description provided for @fridgeSpaceFillIn.
  ///
  /// In en, this message translates to:
  /// **'Please fill this in.'**
  String get fridgeSpaceFillIn;

  /// No description provided for @addFoodTitle.
  ///
  /// In en, this message translates to:
  /// **'Add food by hand.'**
  String get addFoodTitle;

  /// No description provided for @addFoodSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick what it is and we\'ll suggest when it needs eating.'**
  String get addFoodSubtitle;

  /// No description provided for @addFoodWhereDoesItGo.
  ///
  /// In en, this message translates to:
  /// **'Where does it go?'**
  String get addFoodWhereDoesItGo;

  /// No description provided for @addFoodWhatIsIt.
  ///
  /// In en, this message translates to:
  /// **'What is it?'**
  String get addFoodWhatIsIt;

  /// No description provided for @addFoodTypeRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose what it is.'**
  String get addFoodTypeRequired;

  /// No description provided for @addFoodChooseType.
  ///
  /// In en, this message translates to:
  /// **'Choose a type'**
  String get addFoodChooseType;

  /// Shown when the chosen food type does not suit the newly picked storage location.
  ///
  /// In en, this message translates to:
  /// **'{storage, select, fridge{{type} isn\'t usually kept in the fridge. Choose what it is again.} freezer{{type} isn\'t usually kept in the freezer. Choose what it is again.} pantry{{type} isn\'t usually kept in the pantry. Choose what it is again.} other{}}'**
  String addFoodTypeNotKeptIn(String storage, String type);

  /// No description provided for @addFoodName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get addFoodName;

  /// No description provided for @addFoodNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Greek yoghurt'**
  String get addFoodNameHint;

  /// No description provided for @addFoodNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Give it a name.'**
  String get addFoodNameRequired;

  /// No description provided for @addFoodAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount (optional)'**
  String get addFoodAmount;

  /// No description provided for @addFoodAmountHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 500 g'**
  String get addFoodAmountHint;

  /// No description provided for @addFoodBestBefore.
  ///
  /// In en, this message translates to:
  /// **'Best before'**
  String get addFoodBestBefore;

  /// No description provided for @addFoodDatePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Choose a type first, or pick a date'**
  String get addFoodDatePlaceholder;

  /// No description provided for @addFoodSuggested.
  ///
  /// In en, this message translates to:
  /// **'suggested'**
  String get addFoodSuggested;

  /// No description provided for @addFoodAddTo.
  ///
  /// In en, this message translates to:
  /// **'{storage, select, fridge{Add to fridge} freezer{Add to freezer} pantry{Add to pantry} other{}}'**
  String addFoodAddTo(String storage);

  /// No description provided for @typePickerTitle.
  ///
  /// In en, this message translates to:
  /// **'What is it?'**
  String get typePickerTitle;

  /// No description provided for @typePickerKeepsIn.
  ///
  /// In en, this message translates to:
  /// **'{storage, select, fridge{Food that keeps in the fridge} freezer{Food that keeps in the freezer} pantry{Food that keeps in the pantry} other{}}'**
  String typePickerKeepsIn(String storage);

  /// No description provided for @typePickerSearchAll.
  ///
  /// In en, this message translates to:
  /// **'Search all types'**
  String get typePickerSearchAll;

  /// No description provided for @typePickerSearchOther.
  ///
  /// In en, this message translates to:
  /// **'Search other'**
  String get typePickerSearchOther;

  /// No description provided for @typePickerSearchCategory.
  ///
  /// In en, this message translates to:
  /// **'Search {category}'**
  String typePickerSearchCategory(String category);

  /// No description provided for @typePickerAllCategories.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get typePickerAllCategories;

  /// No description provided for @typePickerOtherCategory.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get typePickerOtherCategory;

  /// No description provided for @typePickerTypeCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} type} other{{count} types}}'**
  String typePickerTypeCount(int count);

  /// No description provided for @typePickerNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No types match.'**
  String get typePickerNoMatches;

  /// No description provided for @typePickerDaysShort.
  ///
  /// In en, this message translates to:
  /// **'{days} d'**
  String typePickerDaysShort(int days);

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

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get settingsAccount;

  /// No description provided for @settingsSignedInAs.
  ///
  /// In en, this message translates to:
  /// **'Signed in as {name}'**
  String settingsSignedInAs(String name);

  /// No description provided for @settingsCreateContainerOn.
  ///
  /// In en, this message translates to:
  /// **'createContainer is on'**
  String get settingsCreateContainerOn;

  /// No description provided for @settingsFridges.
  ///
  /// In en, this message translates to:
  /// **'Your fridges'**
  String get settingsFridges;

  /// No description provided for @settingsFridgesComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Fridge management is coming soon.'**
  String get settingsFridgesComingSoon;

  /// No description provided for @settingsSendTest.
  ///
  /// In en, this message translates to:
  /// **'Send test notification'**
  String get settingsSendTest;

  /// No description provided for @settingsTestSent.
  ///
  /// In en, this message translates to:
  /// **'Sent: {body}'**
  String settingsTestSent(String body);

  /// No description provided for @settingsTest1Enabled.
  ///
  /// In en, this message translates to:
  /// **'Feature test1 is enabled'**
  String get settingsTest1Enabled;

  /// No description provided for @settingsTest1Dialog.
  ///
  /// In en, this message translates to:
  /// **'This is enabled'**
  String get settingsTest1Dialog;

  /// No description provided for @fridgesManage.
  ///
  /// In en, this message translates to:
  /// **'Manage fridges'**
  String get fridgesManage;

  /// No description provided for @fridgeRenameTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename fridge space'**
  String get fridgeRenameTitle;

  /// No description provided for @fridgeYourRole.
  ///
  /// In en, this message translates to:
  /// **'Your role'**
  String get fridgeYourRole;

  /// No description provided for @fridgeMembers.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get fridgeMembers;

  /// No description provided for @fridgeMemberYou.
  ///
  /// In en, this message translates to:
  /// **'{name} (you)'**
  String fridgeMemberYou(String name);

  /// No description provided for @fridgeRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get fridgeRemove;

  /// No description provided for @fridgeRemoveMemberConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from {space}? They lose access to its food until they join again with an invite code.'**
  String fridgeRemoveMemberConfirm(String name, String space);

  /// No description provided for @fridgeLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave fridge space'**
  String get fridgeLeave;

  /// No description provided for @fridgeLeaveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Leave {space}? To come back you need a new invite code.'**
  String fridgeLeaveConfirm(String space);

  /// No description provided for @fridgeDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete fridge space'**
  String get fridgeDelete;

  /// No description provided for @fridgeDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete {space} for everyone? Its food and members are removed, and this can\'t be undone.'**
  String fridgeDeleteConfirm(String space);

  /// No description provided for @fridgeAccessLimited.
  ///
  /// In en, this message translates to:
  /// **'Time-limited access'**
  String get fridgeAccessLimited;

  /// No description provided for @fridgeAccessNoLimit.
  ///
  /// In en, this message translates to:
  /// **'No time limit'**
  String get fridgeAccessNoLimit;

  /// No description provided for @fridgeAccessUntil.
  ///
  /// In en, this message translates to:
  /// **'Until {date}'**
  String fridgeAccessUntil(String date);

  /// No description provided for @fridgeAccessClear.
  ///
  /// In en, this message translates to:
  /// **'Remove time limit'**
  String get fridgeAccessClear;

  /// No description provided for @fridgeCanAdd.
  ///
  /// In en, this message translates to:
  /// **'Can add food'**
  String get fridgeCanAdd;

  /// No description provided for @fridgeCanUse.
  ///
  /// In en, this message translates to:
  /// **'Can use and remove food'**
  String get fridgeCanUse;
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
      <String>['da', 'en', 'hu', 'pl', 'sk'].contains(locale.languageCode);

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
    case 'pl':
      return AppLocalizationsPl();
    case 'sk':
      return AppLocalizationsSk();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
