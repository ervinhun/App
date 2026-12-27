// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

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
    return 'Ehhez nem adhatsz hozzá ételt: $space.';
  }

  @override
  String dashboardMovedUndo(String name, String storage) {
    return '$name áthelyezve ide: $storage';
  }

  @override
  String dashboardRemovedCount(int count) {
    return '$count eltávolítva';
  }

  @override
  String get dashboardSignInForSpaces =>
      'Jelentkezz be, hogy az ételeid a másokkal közös hűtőidben legyenek.';

  @override
  String get dashboardSpacesFailed =>
      'Nem sikerült betölteni a hűtőidet. Újrapróbálkozás…';

  @override
  String dashboardSwitchedTo(String space) {
    return 'Átváltva erre: $space';
  }

  @override
  String get dashboardFirstDibs => 'Ezeket edd meg először';

  @override
  String get dashboardFineForAWhile => 'Ezek még elállnak egy darabig';

  @override
  String get dashboardRemoveAll => 'Összes eltávolítása';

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
  String get foodDetailsType => 'Típus';

  @override
  String get foodDetailsOpened => 'Felbontva';

  @override
  String get foodDetailsEatBy => 'Fogyaszd el eddig';

  @override
  String foodDetailsExpiredDaysAgo(int days) {
    return '$days napja lejárt';
  }

  @override
  String get foodDetailsToday => 'ma';

  @override
  String foodDetailsInDays(int days) {
    return '$days nap múlva';
  }

  @override
  String foodDetailsMoveTo(String storage) {
    return 'Áthelyezés ide: $storage';
  }

  @override
  String get fridgeSpaceNoneTitle => 'Még nincs hűtőd';

  @override
  String get fridgeSpaceNoneBody =>
      'A hűtő az, ahol az ételeid laknak: az otthonod, az irodád vagy egy közös albérlet. Hozz létre egy sajátot, vagy csatlakozz egyhez a tulajdonosától kapott meghívókóddal.';

  @override
  String get fridgeSpaceCreate => 'Hűtő létrehozása';

  @override
  String get fridgeSpaceJoinWithCode => 'Csatlakozás meghívókóddal';

  @override
  String get fridgeSpaceOwner => 'Tulajdonos';

  @override
  String get fridgeSpaceMember => 'Tag';

  @override
  String fridgeSpaceInvite(String space) {
    return 'Meghívás ide: $space';
  }

  @override
  String get fridgeSpaceNewCodeTitle => 'Új kódot készítesz?';

  @override
  String get fridgeSpaceNewCodeBody =>
      'A régi kód nem fog működni. A tagok maradnak.';

  @override
  String get fridgeSpaceCancel => 'Mégse';

  @override
  String get fridgeSpaceNewCodeConfirm => 'Új kód';

  @override
  String get fridgeSpaceInviteHint =>
      'Koppintsanak a \"Csatlakozás meghívókóddal\" gombra, és írják be:';

  @override
  String get fridgeSpaceCopyCode => 'Kód másolása';

  @override
  String get fridgeSpaceCopied => 'Másolva';

  @override
  String get fridgeSpaceMakeNewCode => 'Új kód készítése';

  @override
  String get fridgeSpaceNewTitle => 'Új hűtő';

  @override
  String get fridgeSpaceName => 'Név';

  @override
  String get fridgeSpaceCreateAction => 'Létrehozás';

  @override
  String get fridgeSpacePickStorage => 'Válassz legalább egyet.';

  @override
  String get fridgeSpaceJoinTitle => 'Csatlakozás egy hűtőhöz';

  @override
  String get fridgeSpaceInviteCode => 'Meghívókód';

  @override
  String get fridgeSpaceJoinAction => 'Csatlakozás';

  @override
  String get fridgeSpaceFillIn => 'Kérjük, töltsd ki.';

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
  String get settings => 'Beállítások';

  @override
  String get close => 'Bezár';

  @override
  String get subscribe => 'Előfizetés';

  @override
  String get restoreSubscription => 'Előfizetés visszaállítása';

  @override
  String get comingSoon => 'Hamarosan.';

  @override
  String get accountSection => 'Fiók';

  @override
  String get generalSection => 'Általános';

  @override
  String get userSettings => 'Felhasználói beállítások';

  @override
  String get devices => 'Eszközök';

  @override
  String get barcodeDatabases => 'Vonalkód-adatbázisok';

  @override
  String get language => 'Nyelv';

  @override
  String get theme => 'Téma';

  @override
  String get privacyPolicy => 'Adatvédelmi irányelvek';

  @override
  String get termsOfService => 'Felhasználási feltételek';

  @override
  String get deleteAccount => 'Fiók törlése';

  @override
  String get deleteAccountWarning =>
      'Ez véglegesen törli a fiókodat és azokat a hűtőket, amelyekben csak te vagy tag. Minden más hűtőből kilépsz. Ez nem vonható vissza.\n\nA megerősítéshez írd be: DELETE.';

  @override
  String get deleteAccountTypeWord => 'Írd be: DELETE';

  @override
  String get systemDefault => 'Rendszer alapértelmezett';

  @override
  String get themeLight => 'Világos';

  @override
  String get themeDark => 'Sötét';

  @override
  String get changeDisplayName => 'Megjelenített név módosítása';

  @override
  String get changeEmail => 'E-mail módosítása';

  @override
  String get changePassword => 'Jelszó módosítása';

  @override
  String get signOut => 'Kijelentkezés';

  @override
  String get signOutConfirm =>
      'Kijelentkezel a FridgeFriendből ezen az eszközön?';

  @override
  String get displayName => 'Megjelenített név';

  @override
  String get email => 'E-mail';

  @override
  String get currentPassword => 'Jelenlegi jelszó';

  @override
  String get newPassword => 'Új jelszó';

  @override
  String get save => 'Mentés';

  @override
  String get cancel => 'Mégse';

  @override
  String get delete => 'Törlés';

  @override
  String get thisDevice => 'Ez az eszköz';

  @override
  String lastActive(String date) {
    return 'Utoljára aktív: $date';
  }

  @override
  String get logOutDevice => 'Kijelentkezés';

  @override
  String logOutDeviceConfirm(String device) {
    return 'Kijelentkezteted ezt: $device?';
  }

  @override
  String get noDevices => 'Nincs bejelentkezett eszköz.';

  @override
  String get retry => 'Újra';

  @override
  String get notifications => 'Értesítések';

  @override
  String get firstWarning => 'Első figyelmeztetés';

  @override
  String get dangerNotice => 'Veszélyjelzés';

  @override
  String daysBefore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nappal előtte',
      one: '1 nappal előtte',
    );
    return '$_temp0';
  }

  @override
  String get sendTestNotification => 'Teszt értesítés küldése';

  @override
  String get notificationsAllowSystem =>
      'Az értesítések ki vannak kapcsolva a rendszerbeállításokban.';

  @override
  String get scanTitle => 'Vonalkód beolvasása';

  @override
  String get scanConsentTitle => 'Termékadatok az Open Food Factsből';

  @override
  String get scanConsentBody =>
      'A vonalkódokat az Open Food Facts (openfoodfacts.org) adatbázisában keressük. Ha egy termék nincs a telefonodon lévő adatbázisban, a vonalkód az ő weboldalukra kerül. A fiókod és a hűtőd adatait nem osztjuk meg velük, de mint minden weboldal, ők is látják az internetcímedet.';

  @override
  String get scanConsentAccept => 'Értem';

  @override
  String get scanNotProduct => 'Ez nem termék-vonalkód.';

  @override
  String scanNotFound(String code) {
    return 'A(z) $code termék nem található.';
  }

  @override
  String get scanOffline =>
      'Nincs a letöltött adatbázisokban, és az Open Food Facts nem érhető el.';

  @override
  String scanFailed(String code) {
    return 'A(z) $code keresése nem sikerült.';
  }

  @override
  String get scanAttribution =>
      'Az Open Food Facts (openfoodfacts.org) adatait tartalmazza, az Open Database License (ODbL) alapján.';

  @override
  String get cameraDenied =>
      'A vonalkódok beolvasásához kamera-hozzáférés kell. Engedélyezd a FridgeFriendnek a telefon beállításaiban.';

  @override
  String get cameraFailed => 'A kamerát nem sikerült elindítani.';

  @override
  String get openSettings => 'Beállítások megnyitása';

  @override
  String get databasesIntro =>
      'Töltsd le azokat az országokat, ahol vásárolsz, hogy internet nélkül is beolvashasd a termékeket. Ami nem található, azt az Open Food Factsben keressük.';

  @override
  String databaseDeleteConfirm(String name) {
    return 'Törlöd a(z) $name adatbázist? A termékeit a beolvasás ezután az interneten keresi.';
  }

  @override
  String get tapToRetry => 'Koppints az újrapróbáláshoz';

  @override
  String get databaseDownloaded => 'Letöltve';

  @override
  String get databaseUpdateAvailable => 'Frissítés érhető el';

  @override
  String get databaseUpdate => 'Frissítés';

  @override
  String get databaseDownload => 'Letöltés';

  @override
  String databaseProducts(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString termék';
  }

  @override
  String databaseUpdated(String date) {
    return 'frissítve: $date';
  }

  @override
  String get databaseInvalid => 'A letöltött adatbázis érvénytelen.';
}
