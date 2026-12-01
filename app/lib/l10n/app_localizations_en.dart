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
  String get commonTryAgain => 'Try again';

  @override
  String get commonUndo => 'Undo';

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
  String get navManagement => 'Management';

  @override
  String get navYou => 'You';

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
  String get loginOr => 'or';

  @override
  String get loginContinueWithGoogle => 'Continue with Google';

  @override
  String get loginContinueWithApple => 'Continue with Apple';

  @override
  String get profileTitle => 'You';

  @override
  String profileSignedInAs(String name) {
    return 'Signed in as $name';
  }

  @override
  String get profileCreateContainerOn => 'createContainer is on';

  @override
  String get fridgesTitle => 'Your fridges';

  @override
  String get fridgesComingSoon => 'Fridge management is coming soon.';

  @override
  String get fridgesSendTest => 'Send test notification';

  @override
  String fridgesTestSent(String body) {
    return 'Sent: $body';
  }

  @override
  String get fridgesTest1Enabled => 'Feature test1 is enabled';

  @override
  String get fridgesTest1Dialog => 'This is enabled';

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
  String dashboardGreeting(DateTime date, String name) {
    final intl.DateFormat dateDateFormat = intl.DateFormat(
      'EEE, d MMM',
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return '$dateString · Hello, $name!';
  }

  @override
  String get dashboardUserNameFallback => 'there';

  @override
  String get dashboardNotificationsUnread => 'Notifications, unread';

  @override
  String get dashboardSearchFood => 'Search food';

  @override
  String get dashboardGridView => 'Grid view';

  @override
  String get dashboardListView => 'List view';

  @override
  String dashboardFilter(String filter) {
    String _temp0 = intl.Intl.selectLogic(filter, {
      'all': 'All',
      'expiring': 'Expiring',
      'dairy': 'Dairy',
      'veg': 'Veg',
      'meat': 'Meat',
      'fish': 'Fish',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get dashboardFirstDibs => 'First dibs';

  @override
  String get dashboardEmptyStorage => 'Nothing in here yet.';

  @override
  String get dashboardNoMatches => 'No food matches.';

  @override
  String get dashboardScan => 'Scan';

  @override
  String get dashboardAddManual => 'Add manual';

  @override
  String dashboardComingSoon(String feature) {
    return '$feature is coming soon.';
  }

  @override
  String get dashboardFeatureScanning => 'Scanning';

  @override
  String get dashboardFeatureSwitchingFridges => 'Switching fridges';

  @override
  String get dashboardFeatureNotifications => 'Notifications';

  @override
  String get dashboardFeatureMoreFilters => 'More filters';

  @override
  String dashboardOpenedUndo(String name, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat('d MMM', localeName);
    final String dateString = dateDateFormat.format(date);

    return '$name opened · eat by $dateString';
  }

  @override
  String dashboardAddedUndo(String name) {
    return '$name added';
  }

  @override
  String dashboardRemovedUndo(String name) {
    return '$name removed';
  }

  @override
  String get dashboardSwipeHintTitle => 'Tip:';

  @override
  String get dashboardSwipeHintBody =>
      'swipe a card → to mark it opened, or ← to remove it.';

  @override
  String get dashboardSwipeHintClose => 'Close tip';

  @override
  String get foodUnopened => 'Unopened';

  @override
  String foodOpenedOn(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat('d MMM', localeName);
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
  String get addFoodBack => 'Back to my food';

  @override
  String get addFoodTitle => 'Add food by hand.';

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
}
