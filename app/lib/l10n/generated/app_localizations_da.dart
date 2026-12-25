// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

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
  String get settingsTitle => 'Settings';

  @override
  String get settingsAccount => 'Account';

  @override
  String get settingsGuestBody =>
      'You\'re using FridgeFriend as a guest. Your food is saved on this phone only. Sign in to keep it safe and share your fridge: your food comes with you.';

  @override
  String get settingsSignInOrCreate => 'Sign in or create an account';

  @override
  String settingsSignedInAs(String name) {
    return 'Signed in as $name';
  }

  @override
  String get settingsCreateContainerOn => 'createContainer is on';

  @override
  String get settingsFridges => 'Your fridges';

  @override
  String get settingsFridgesComingSoon => 'Fridge management is coming soon.';

  @override
  String get settingsSendTest => 'Send test notification';

  @override
  String settingsTestSent(String body) {
    return 'Sent: $body';
  }

  @override
  String get settingsTest1Enabled => 'Feature test1 is enabled';

  @override
  String get settingsTest1Dialog => 'This is enabled';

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
    return 'Du kan ikke tilføje mad til $space.';
  }

  @override
  String dashboardMovedUndo(String name, String storage) {
    return '$name flyttet til $storage';
  }

  @override
  String dashboardRemovedCount(int count) {
    return '$count fjernet';
  }

  @override
  String get dashboardSignInForSpaces =>
      'Log ind for at have din mad i køleskabe, du deler med andre.';

  @override
  String get dashboardSpacesFailed =>
      'Dine køleskabe kunne ikke indlæses. Prøver igen.';

  @override
  String dashboardSwitchedTo(String space) {
    return 'Skiftet til $space';
  }

  @override
  String get dashboardFirstDibs => 'Spis først';

  @override
  String get dashboardFineForAWhile => 'Holder et stykke tid endnu';

  @override
  String get dashboardRemoveAll => 'Fjern alle';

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
  String get foodDetailsType => 'Type';

  @override
  String get foodDetailsOpened => 'Åbnet';

  @override
  String get foodDetailsEatBy => 'Spis senest';

  @override
  String foodDetailsExpiredDaysAgo(int days) {
    return 'udløbet for $days d. siden';
  }

  @override
  String get foodDetailsToday => 'i dag';

  @override
  String foodDetailsInDays(int days) {
    return 'om $days d.';
  }

  @override
  String foodDetailsMoveTo(String storage) {
    return 'Flyt til $storage';
  }

  @override
  String get fridgeSpaceNoneTitle => 'Du har ikke et køleskab endnu';

  @override
  String get fridgeSpaceNoneBody =>
      'Et køleskab er der, hvor din mad bor: dit hjem, dit kontor eller en lejlighed, du deler. Opret dit eget, eller bliv medlem af et med invitationskoden fra ejeren.';

  @override
  String get fridgeSpaceCreate => 'Opret et køleskab';

  @override
  String get fridgeSpaceJoinWithCode => 'Bliv medlem med en invitationskode';

  @override
  String get fridgeSpaceOwner => 'Ejer';

  @override
  String get fridgeSpaceMember => 'Medlem';

  @override
  String fridgeSpaceInvite(String space) {
    return 'Inviter folk til $space';
  }

  @override
  String get fridgeSpaceNewCodeTitle => 'Lav en ny kode?';

  @override
  String get fridgeSpaceNewCodeBody =>
      'Den gamle kode holder op med at virke. Medlemmerne bliver.';

  @override
  String get fridgeSpaceCancel => 'Annuller';

  @override
  String get fridgeSpaceNewCodeConfirm => 'Lav ny kode';

  @override
  String get fridgeSpaceInviteHint =>
      'De trykker på \"Bliv medlem med en invitationskode\" og skriver:';

  @override
  String get fridgeSpaceCopyCode => 'Kopiér kode';

  @override
  String get fridgeSpaceCopied => 'Kopieret';

  @override
  String get fridgeSpaceMakeNewCode => 'Lav en ny kode';

  @override
  String get fridgeSpaceNewTitle => 'Nyt køleskab';

  @override
  String get fridgeSpaceName => 'Navn';

  @override
  String get fridgeSpaceCreateAction => 'Opret';

  @override
  String get fridgeSpacePickStorage => 'Vælg mindst én.';

  @override
  String get fridgeSpaceJoinTitle => 'Bliv medlem af et køleskab';

  @override
  String get fridgeSpaceInviteCode => 'Invitationskode';

  @override
  String get fridgeSpaceJoinAction => 'Bliv medlem';

  @override
  String get fridgeSpaceFillIn => 'Udfyld venligst dette.';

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

  @override
  String get settings => 'Indstillinger';

  @override
  String get close => 'Luk';

  @override
  String get subscribe => 'Abonner';

  @override
  String get restoreSubscription => 'Gendan abonnement';

  @override
  String get comingSoon => 'Kommer snart.';

  @override
  String get accountSection => 'Konto';

  @override
  String get generalSection => 'Generelt';

  @override
  String get userSettings => 'Brugerindstillinger';

  @override
  String get devices => 'Enheder';

  @override
  String get language => 'Sprog';

  @override
  String get theme => 'Tema';

  @override
  String get privacyPolicy => 'Privatlivspolitik';

  @override
  String get termsOfService => 'Servicevilkår';

  @override
  String get deleteAccount => 'Slet konto';

  @override
  String get deleteAccountWarning =>
      'Dette sletter permanent din konto og de køleskabe, som kun du er med i. Du forlader alle andre køleskabe. Det kan ikke fortrydes.\n\nSkriv DELETE for at bekræfte.';

  @override
  String get deleteAccountTypeWord => 'Skriv DELETE';

  @override
  String get systemDefault => 'Systemstandard';

  @override
  String get themeLight => 'Lyst';

  @override
  String get themeDark => 'Mørkt';

  @override
  String get changeDisplayName => 'Skift visningsnavn';

  @override
  String get changeEmail => 'Skift e-mail';

  @override
  String get changePassword => 'Skift adgangskode';

  @override
  String get signOut => 'Log ud';

  @override
  String get signOutConfirm =>
      'Vil du logge ud af FridgeFriend på denne enhed?';

  @override
  String get displayName => 'Visningsnavn';

  @override
  String get email => 'E-mail';

  @override
  String get currentPassword => 'Nuværende adgangskode';

  @override
  String get newPassword => 'Ny adgangskode';

  @override
  String get save => 'Gem';

  @override
  String get cancel => 'Annuller';

  @override
  String get delete => 'Slet';

  @override
  String get thisDevice => 'Denne enhed';

  @override
  String lastActive(String date) {
    return 'Sidst aktiv $date';
  }

  @override
  String get logOutDevice => 'Log ud';

  @override
  String logOutDeviceConfirm(String device) {
    return 'Log $device ud?';
  }

  @override
  String get noDevices => 'Ingen loggede enheder.';

  @override
  String get retry => 'Prøv igen';

  @override
  String get notifications => 'Notifikationer';

  @override
  String get firstWarning => 'Første advarsel';

  @override
  String get dangerNotice => 'Fareadvarsel';

  @override
  String daysBefore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dage før',
      one: '1 dag før',
    );
    return '$_temp0';
  }

  @override
  String get sendTestNotification => 'Send testnotifikation';

  @override
  String get notificationsAllowSystem =>
      'Notifikationer er slået fra i systemindstillingerne.';

  @override
  String get fridgesManage => 'Administrer køleskabe';

  @override
  String get fridgeRenameTitle => 'Omdøb køleskab';

  @override
  String get fridgeYourRole => 'Din rolle';

  @override
  String get fridgeMembers => 'Medlemmer';

  @override
  String fridgeMemberYou(String name) {
    return '$name (dig)';
  }

  @override
  String get fridgeRemove => 'Fjern';

  @override
  String fridgeRemoveMemberConfirm(String name, String space) {
    return 'Fjern $name fra $space? Vedkommende mister adgangen til maden, indtil de bliver medlem igen med en invitationskode.';
  }

  @override
  String get fridgeLeave => 'Forlad køleskabet';

  @override
  String fridgeLeaveConfirm(String space) {
    return 'Forlad $space? For at komme tilbage skal du bruge en ny invitationskode.';
  }

  @override
  String get fridgeDelete => 'Slet køleskabet';

  @override
  String fridgeDeleteConfirm(String space) {
    return 'Slet $space for alle? Maden og medlemmerne fjernes, og det kan ikke fortrydes.';
  }

  @override
  String get fridgeAccessLimited => 'Tidsbegrænset adgang';

  @override
  String get fridgeAccessNoLimit => 'Ingen tidsgrænse';

  @override
  String fridgeAccessUntil(String date) {
    return 'Til $date';
  }

  @override
  String fridgeAccessExpiresOn(String date) {
    return 'Adgang til $date';
  }

  @override
  String get fridgeAccessClear => 'Fjern tidsgrænsen';

  @override
  String get fridgeCanAdd => 'Kan tilføje mad';

  @override
  String get fridgeCanUse => 'Kan bruge og fjerne mad';
}
