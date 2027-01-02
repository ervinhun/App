// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'FridgeFriend';

  @override
  String get loading => 'Loading…';

  @override
  String get commonTryAgain => 'Try again';

  @override
  String get commonUndo => 'Undo';

  @override
  String get commonBack => 'Back';

  @override
  String get errorsGeneric => 'Something went wrong. Please try again.';

  @override
  String get errorsOffline =>
      'Can\'t reach the server. Check your connection and try again.';

  @override
  String errorsStatus(int status) {
    return 'Something went wrong ($status).';
  }

  @override
  String storage(String location) {
    String _temp0 = intl.Intl.selectLogic(location, {
      'fridge': 'Fridge',
      'freezer': 'Freezer',
      'pantry': 'Pantry',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get navMyFood => 'My food';

  @override
  String get navSettings => 'Settings';

  @override
  String get navAddFood => 'Add food';

  @override
  String get authSignOut => 'Sign out';

  @override
  String get loginName => 'Name';

  @override
  String get loginNameRequired => 'Enter your name';

  @override
  String get loginEmail => 'Email';

  @override
  String get loginEmailInvalid => 'Enter a valid email';

  @override
  String get loginPassword => 'Password';

  @override
  String get loginPasswordTooShort => 'At least 8 characters';

  @override
  String get loginConfirmPassword => 'Confirm password';

  @override
  String get loginPasswordsDontMatch => 'Passwords don\'t match';

  @override
  String get loginSignIn => 'Sign in';

  @override
  String get loginCreateAccount => 'Create account';

  @override
  String get loginSwitchToSignIn => 'Have an account? Sign in';

  @override
  String get loginSwitchToRegister => 'New here? Create an account';

  @override
  String get loginContinueWithGoogle => 'Continue with Google';

  @override
  String get loginContinueWithApple => 'Continue with Apple';

  @override
  String get loginContinueWithEmail => 'Continue with email';

  @override
  String get loginContinueAsGuest => 'Continue as guest';

  @override
  String get loginOtherWays => 'Other ways to sign in';

  @override
  String get loginTagline => 'Less waste. More ease.';

  @override
  String get loginTermsPrivacy => 'Terms · Privacy';

  @override
  String get settingsGuestBody =>
      'You\'re using FridgeFriend as a guest. Your food is saved on this phone only. Sign in to keep it safe and share your fridge: your food comes with you.';

  @override
  String get settingsSignInOrCreate => 'Sign in or create an account';

  @override
  String get notificationsOffTitle => 'Notifications are off';

  @override
  String get notificationsOffBody =>
      'You won\'t be told about food that is about to expire until you turn notifications on for FridgeFriend.';

  @override
  String get notificationsOffNotNow => 'Not now';

  @override
  String get notificationsOffOpenSettings => 'Open settings';

  @override
  String get guestFoodTitle => 'Add food to your account?';

  @override
  String get guestFoodBody =>
      'You have food saved on this phone. Would you like to add it to your account?';

  @override
  String get guestFoodAddToAccount => 'Add to account';

  @override
  String get guestFoodKeepOnPhone => 'Keep on this phone';

  @override
  String get dashboardNotificationsUnread => 'Notifications, unread';

  @override
  String get dashboardSearchFood => 'Search food';

  @override
  String get dashboardGridView => 'Grid view';

  @override
  String get dashboardListView => 'List view';

  @override
  String get dashboardEmptyStorage => 'Nothing in here yet.';

  @override
  String get dashboardNoMatches => 'No food matches.';

  @override
  String dashboardComingSoon(String feature) {
    return '$feature is coming soon.';
  }

  @override
  String get dashboardFeatureSwitchingFridges => 'Switching fridges';

  @override
  String get dashboardFeatureNotifications => 'Notifications';

  @override
  String dashboardOpenedUndo(String name, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$name opened · eat by $dateString';
  }

  @override
  String dashboardAddedUndo(String name) {
    return '$name added';
  }

  @override
  String dashboardEditedUndo(String name) {
    return '$name changed';
  }

  @override
  String dashboardRemovedUndo(String name) {
    return '$name removed';
  }

  @override
  String get dashboardSyncRejected =>
      'Some changes couldn\'t be saved: someone else removed that food, or you can no longer change this fridge.';

  @override
  String get dashboardSyncFailed =>
      'Couldn\'t refresh your food. What\'s on this phone is kept, and it\'s tried again later.';

  @override
  String get offlineBanner =>
      'You\'re offline. Changes are saved on this phone and sync when you\'re back online.';

  @override
  String offlineChangesWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes are waiting.',
      one: '$count change is waiting.',
    );
    return '$_temp0';
  }

  @override
  String get dashboardSwipeHintTitle => 'Tip:';

  @override
  String get dashboardSwipeHintBody =>
      'swipe a card → to mark it opened, or ← to remove it.';

  @override
  String get dashboardSwipeHintClose => 'Close tip';

  @override
  String dashboardCantAddTo(String space) {
    return 'You can\'t add food to $space.';
  }

  @override
  String dashboardMovedUndo(String name, String storage) {
    return '$name moved to $storage';
  }

  @override
  String dashboardRemovedCount(int count) {
    return '$count removed';
  }

  @override
  String get dashboardSignInForSpaces =>
      'Sign in to keep your food in fridge spaces you share.';

  @override
  String get dashboardSpacesFailed =>
      'Your fridge spaces couldn\'t be loaded. Trying again.';

  @override
  String dashboardSwitchedTo(String space) {
    return 'Switched to $space';
  }

  @override
  String get dashboardFirstDibs => 'First dibs';

  @override
  String get dashboardFineForAWhile => 'Fine for a while';

  @override
  String get dashboardRemoveAll => 'Remove all';

  @override
  String get filtersTitle => 'Sort & filter';

  @override
  String get filtersButton => 'Sort and filter';

  @override
  String get filtersReset => 'Reset';

  @override
  String get filtersSortBy => 'Sort by';

  @override
  String get filtersShow => 'Show';

  @override
  String filtersShowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $count foods',
      one: 'Show $count food',
    );
    return '$_temp0';
  }

  @override
  String get filtersTapToReverse => 'Tap again to reverse';

  @override
  String sortLabel(String sort) {
    String _temp0 = intl.Intl.selectLogic(sort, {
      'expiry': 'Expiry date',
      'added': 'Recently added',
      'name': 'Name',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String sortDetail(String sort) {
    String _temp0 = intl.Intl.selectLogic(sort, {
      'expiry': 'Soonest first',
      'added': 'Newest first',
      'name': 'A to Z',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String sortDetailReversed(String sort) {
    String _temp0 = intl.Intl.selectLogic(sort, {
      'expiry': 'Latest first',
      'added': 'Oldest first',
      'name': 'Z to A',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get foodUnopened => 'Unopened';

  @override
  String foodOpenedOn(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Opened $dateString';
  }

  @override
  String get foodExpired => 'Expired';

  @override
  String get foodToday => 'Today';

  @override
  String foodDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '$count day',
    );
    return '$_temp0';
  }

  @override
  String get foodMarkOpened => 'Mark opened';

  @override
  String get foodRemove => 'Remove';

  @override
  String get foodEdit => 'Edit';

  @override
  String get foodDetailsType => 'Type';

  @override
  String get foodDetailsSubcategory => 'Subcategory';

  @override
  String get foodDetailsOpened => 'Opened';

  @override
  String get foodDetailsEatBy => 'Eat by';

  @override
  String foodDetailsExpiredDaysAgo(int days) {
    return 'expired $days d ago';
  }

  @override
  String get foodDetailsToday => 'today';

  @override
  String foodDetailsInDays(int days) {
    return 'in $days d';
  }

  @override
  String foodDetailsMoveTo(String storage) {
    return 'Move to $storage';
  }

  @override
  String get fridgeSpaceNoneTitle => 'You don\'t have a fridge space yet';

  @override
  String get fridgeSpaceNoneBody =>
      'A fridge space is where your food lives: your home, your office or a flat you share. Make your own, or join one with the invite code from its owner.';

  @override
  String get fridgeSpaceCreate => 'Create a fridge space';

  @override
  String get fridgeSpaceJoinWithCode => 'Join with an invite code';

  @override
  String get fridgeSpaceOwner => 'Owner';

  @override
  String get fridgeSpaceMember => 'Member';

  @override
  String fridgeSpaceInvite(String space) {
    return 'Invite people to $space';
  }

  @override
  String get fridgeSpaceNewCodeTitle => 'Make a new code?';

  @override
  String get fridgeSpaceNewCodeBody =>
      'The old code stops working. Members stay.';

  @override
  String get fridgeSpaceCancel => 'Cancel';

  @override
  String get fridgeSpaceNewCodeConfirm => 'Make new code';

  @override
  String get fridgeSpaceInviteHint =>
      'They tap \"Join with an invite code\" and enter:';

  @override
  String get fridgeSpaceCopyCode => 'Copy code';

  @override
  String get fridgeSpaceCopied => 'Copied';

  @override
  String get fridgeSpaceMakeNewCode => 'Make a new code';

  @override
  String get fridgeSpaceNewTitle => 'New fridge space';

  @override
  String get fridgeSpaceName => 'Name';

  @override
  String get fridgeSpaceCreateAction => 'Create';

  @override
  String get fridgeSpacePickStorage => 'Pick at least one.';

  @override
  String get fridgeSpaceJoinTitle => 'Join a fridge space';

  @override
  String get fridgeSpaceInviteCode => 'Invite code';

  @override
  String get fridgeSpaceJoinAction => 'Join';

  @override
  String get fridgeSpaceFillIn => 'Please fill this in.';

  @override
  String get addFoodTitle => 'Add food by hand.';

  @override
  String get editFoodTitle => 'Change food.';

  @override
  String get editFoodSave => 'Save changes';

  @override
  String get addFoodSubtitle =>
      'Pick what it is and we\'ll suggest when it needs eating.';

  @override
  String get addFoodWhereDoesItGo => 'Where does it go?';

  @override
  String get addFoodWhatIsIt => 'What is it?';

  @override
  String get addFoodTypeRequired => 'Choose what it is.';

  @override
  String get addFoodChooseType => 'Choose a type';

  @override
  String addFoodTypeNotKeptIn(String storage, String type) {
    String _temp0 = intl.Intl.selectLogic(storage, {
      'fridge':
          '$type isn\'t usually kept in the fridge. Choose what it is again.',
      'freezer':
          '$type isn\'t usually kept in the freezer. Choose what it is again.',
      'pantry':
          '$type isn\'t usually kept in the pantry. Choose what it is again.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get addFoodName => 'Name';

  @override
  String get addFoodNameHint => 'e.g. Greek yoghurt';

  @override
  String get addFoodNameRequired => 'Give it a name.';

  @override
  String get addFoodSubcategory => 'Subcategory (optional)';

  @override
  String get addFoodSubcategoryHint => 'e.g. Gouda';

  @override
  String get addFoodAmount => 'Amount (optional)';

  @override
  String get addFoodAmountHint => 'e.g. 500 g';

  @override
  String get addFoodBestBefore => 'Best before';

  @override
  String get addFoodDatePlaceholder => 'Choose a type first, or pick a date';

  @override
  String get addFoodSuggested => 'suggested';

  @override
  String addFoodAddTo(String storage) {
    String _temp0 = intl.Intl.selectLogic(storage, {
      'fridge': 'Add to fridge',
      'freezer': 'Add to freezer',
      'pantry': 'Add to pantry',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get typePickerTitle => 'What is it?';

  @override
  String typePickerKeepsIn(String storage) {
    String _temp0 = intl.Intl.selectLogic(storage, {
      'fridge': 'Food that keeps in the fridge',
      'freezer': 'Food that keeps in the freezer',
      'pantry': 'Food that keeps in the pantry',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get typePickerSearchAll => 'Search all types';

  @override
  String get typePickerSearchOther => 'Search other';

  @override
  String typePickerSearchCategory(String category) {
    return 'Search $category';
  }

  @override
  String get typePickerAllCategories => 'All categories';

  @override
  String get typePickerOtherCategory => 'Other';

  @override
  String typePickerGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'meatFish': 'Meat & Fish',
      'dairyEggs': 'Dairy & Eggs',
      'fruitVeg': 'Fruit & Veg',
      'breadGrains': 'Bread & Grains',
      'cupboard': 'Cupboard',
      'drinks': 'Drinks',
      'other': 'Other',
    });
    return '$_temp0';
  }

  @override
  String typePickerTypeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count types',
      one: '$count type',
    );
    return '$_temp0';
  }

  @override
  String get typePickerNoMatches => 'No types match.';

  @override
  String typePickerDaysShort(int days) {
    return '$days d';
  }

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
  String get barcodeDatabases => 'Barcode databases';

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

  @override
  String get scanTitle => 'Scan a barcode';

  @override
  String get scanConsentTitle => 'Product data from Open Food Facts';

  @override
  String get scanConsentBody =>
      'Barcodes are looked up in a database from Open Food Facts (openfoodfacts.org). When a product is not in a database on your phone, the barcode is sent to their website. We do not share your account or fridge data with them, but like any website they can see your internet address.';

  @override
  String get scanConsentAccept => 'I understand';

  @override
  String get scanNotProduct => 'That is not a product barcode.';

  @override
  String scanNotFound(String code) {
    return 'Product $code was not found.';
  }

  @override
  String get scanOffline =>
      'Not in your downloaded databases, and Open Food Facts could not be reached.';

  @override
  String scanFailed(String code) {
    return 'Could not look up $code.';
  }

  @override
  String get scanAttribution =>
      'Contains data from Open Food Facts (openfoodfacts.org), available under the Open Database License (ODbL).';

  @override
  String get cameraDenied =>
      'Camera access is needed to scan barcodes. Allow it for FridgeFriend in your phone settings.';

  @override
  String get cameraFailed => 'The camera could not be started.';

  @override
  String get openSettings => 'Open settings';

  @override
  String get databasesIntro =>
      'Download the countries you shop in to scan products without internet. Anything not found is looked up on Open Food Facts.';

  @override
  String databaseDeleteConfirm(String name) {
    return 'Delete the $name database? Scanning falls back to the internet for its products.';
  }

  @override
  String get tapToRetry => 'Tap to retry';

  @override
  String get databaseDownloaded => 'Downloaded';

  @override
  String get databaseUpdateAvailable => 'Update available';

  @override
  String get databaseUpdate => 'Update';

  @override
  String get databaseDownload => 'Download';

  @override
  String databaseProducts(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString products';
  }

  @override
  String databaseUpdated(String date) {
    return 'updated $date';
  }

  @override
  String get databaseInvalid => 'The downloaded database is not valid.';

  @override
  String settingsTestSent(String body) {
    return 'Sent: $body';
  }

  @override
  String get fridgesManage => 'Manage fridges';

  @override
  String get fridgeRenameTitle => 'Rename fridge space';

  @override
  String get fridgeYourRole => 'Your role';

  @override
  String get fridgeMembers => 'Members';

  @override
  String fridgeMemberYou(String name) {
    return '$name (you)';
  }

  @override
  String get fridgeRemove => 'Remove';

  @override
  String fridgeRemoveMemberConfirm(String name, String space) {
    return 'Remove $name from $space? They lose access to its food until they join again with an invite code.';
  }

  @override
  String get fridgeLeave => 'Leave fridge space';

  @override
  String fridgeLeaveConfirm(String space) {
    return 'Leave $space? To come back you need a new invite code.';
  }

  @override
  String get fridgeDelete => 'Delete fridge space';

  @override
  String fridgeDeleteConfirm(String space) {
    return 'Delete $space for everyone? Its food and members are removed, and this can\'t be undone.';
  }

  @override
  String get fridgeAccessLimited => 'Time-limited access';

  @override
  String get fridgeAccessNoLimit => 'No time limit';

  @override
  String fridgeAccessUntil(String date) {
    return 'Until $date';
  }

  @override
  String get fridgeAccessClear => 'Remove time limit';

  @override
  String get fridgeCanAdd => 'Can add food';

  @override
  String get fridgeCanUse => 'Can use and remove food';
}
