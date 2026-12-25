// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'FridgeFriend';

  @override
  String get loading => 'Ładowanie…';

  @override
  String get commonTryAgain => 'Spróbuj ponownie';

  @override
  String get commonUndo => 'Cofnij';

  @override
  String get commonBack => 'Wstecz';

  @override
  String get errorsGeneric => 'Coś poszło nie tak. Spróbuj ponownie.';

  @override
  String get errorsOffline =>
      'Brak połączenia z serwerem. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String errorsStatus(int status) {
    return 'Coś poszło nie tak ($status).';
  }

  @override
  String storage(String location) {
    String _temp0 = intl.Intl.selectLogic(location, {
      'fridge': 'Lodówka',
      'freezer': 'Zamrażarka',
      'pantry': 'Spiżarnia',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get navMyFood => 'Strona główna';

  @override
  String get navSettings => 'Ustawienia';

  @override
  String get navAddFood => 'Dodaj jedzenie';

  @override
  String get authSignOut => 'Wyloguj się';

  @override
  String get loginName => 'Imię';

  @override
  String get loginNameRequired => 'Wpisz swoje imię';

  @override
  String get loginEmail => 'E-mail';

  @override
  String get loginEmailInvalid => 'Wpisz prawidłowy e-mail';

  @override
  String get loginPassword => 'Hasło';

  @override
  String get loginPasswordTooShort => 'Co najmniej 8 znaków';

  @override
  String get loginConfirmPassword => 'Potwierdź hasło';

  @override
  String get loginPasswordsDontMatch => 'Hasła nie są takie same';

  @override
  String get loginSignIn => 'Zaloguj się';

  @override
  String get loginCreateAccount => 'Utwórz konto';

  @override
  String get loginSwitchToSignIn => 'Masz konto? Zaloguj się';

  @override
  String get loginSwitchToRegister => 'Nowy tutaj? Utwórz konto';

  @override
  String get loginContinueWithGoogle => 'Kontynuuj z Google';

  @override
  String get loginContinueWithApple => 'Kontynuuj z Apple';

  @override
  String get loginContinueWithEmail => 'Kontynuuj przez e-mail';

  @override
  String get loginContinueAsGuest => 'Kontynuuj jako gość';

  @override
  String get loginOtherWays => 'Inne sposoby logowania';

  @override
  String get loginTagline => 'Mniej marnowania. Więcej spokoju.';

  @override
  String get loginTermsPrivacy => 'Regulamin · Prywatność';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get settingsAccount => 'Konto';

  @override
  String get settingsGuestBody =>
      'Korzystasz z FridgeFriend jako gość. Twoje jedzenie jest zapisane tylko na tym telefonie. Zaloguj się, aby je zabezpieczyć i udostępniać lodówkę: Twoje jedzenie przejdzie z Tobą.';

  @override
  String get settingsSignInOrCreate => 'Zaloguj się lub utwórz konto';

  @override
  String settingsSignedInAs(String name) {
    return 'Zalogowano jako $name';
  }

  @override
  String get settingsCreateContainerOn => 'createContainer jest włączone';

  @override
  String get settingsFridges => 'Twoje lodówki';

  @override
  String get settingsFridgesComingSoon => 'Zarządzanie lodówkami już wkrótce.';

  @override
  String get settingsSendTest => 'Wyślij testowe powiadomienie';

  @override
  String settingsTestSent(String body) {
    return 'Wysłano: $body';
  }

  @override
  String get settingsTest1Enabled => 'Funkcja test1 jest włączona';

  @override
  String get settingsTest1Dialog => 'To jest włączone';

  @override
  String get notificationsOffTitle => 'Powiadomienia są wyłączone';

  @override
  String get notificationsOffBody =>
      'Nie dowiesz się o jedzeniu, które wkrótce straci ważność, dopóki nie włączysz powiadomień dla FridgeFriend.';

  @override
  String get notificationsOffNotNow => 'Nie teraz';

  @override
  String get notificationsOffOpenSettings => 'Otwórz ustawienia';

  @override
  String get guestFoodTitle => 'Dodać jedzenie do konta?';

  @override
  String get guestFoodBody =>
      'Masz jedzenie zapisane na tym telefonie. Czy chcesz dodać je do swojego konta?';

  @override
  String get guestFoodAddToAccount => 'Dodaj do konta';

  @override
  String get guestFoodKeepOnPhone => 'Zostaw na tym telefonie';

  @override
  String get dashboardNotificationsUnread => 'Powiadomienia, nieprzeczytane';

  @override
  String get dashboardSearchFood => 'Szukaj';

  @override
  String get dashboardGridView => 'Widok siatki';

  @override
  String get dashboardListView => 'Widok listy';

  @override
  String get dashboardEmptyStorage => 'Na razie nic tu nie ma.';

  @override
  String get dashboardNoMatches => 'Brak pasującego jedzenia.';

  @override
  String dashboardComingSoon(String feature) {
    return '$feature: wkrótce.';
  }

  @override
  String get dashboardFeatureSwitchingFridges => 'Przełączanie lodówek';

  @override
  String get dashboardFeatureNotifications => 'Powiadomienia';

  @override
  String dashboardOpenedUndo(String name, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$name otwarte · zjedz do $dateString';
  }

  @override
  String dashboardAddedUndo(String name) {
    return 'Dodano: $name';
  }

  @override
  String dashboardRemovedUndo(String name) {
    return 'Usunięto: $name';
  }

  @override
  String get dashboardSyncRejected =>
      'Nie udało się zapisać niektórych zmian: ktoś inny usunął to jedzenie albo nie możesz już zmieniać tej lodówki.';

  @override
  String get dashboardSyncFailed =>
      'Nie udało się odświeżyć jedzenia. To, co jest na telefonie, zostaje, a próba zostanie ponowiona później.';

  @override
  String get offlineBanner =>
      'Jesteś offline. Zmiany są zapisywane na tym telefonie i zsynchronizują się po powrocie online.';

  @override
  String offlineChangesWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zmiany czeka.',
      many: '$count zmian czeka.',
      few: '$count zmiany czekają.',
      one: '$count zmiana czeka.',
    );
    return '$_temp0';
  }

  @override
  String get dashboardSwipeHintTitle => 'Wskazówka:';

  @override
  String get dashboardSwipeHintBody =>
      'przesuń kartę →, aby oznaczyć ją jako otwartą, lub ←, aby ją usunąć.';

  @override
  String get dashboardSwipeHintClose => 'Zamknij wskazówkę';

  @override
  String get filtersTitle => 'Sortuj i filtruj';

  @override
  String get filtersButton => 'Sortuj i filtruj';

  @override
  String get filtersReset => 'Resetuj';

  @override
  String get filtersSortBy => 'Sortuj według';

  @override
  String get filtersShow => 'Pokaż';

  @override
  String filtersShowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pokaż $count produktu',
      many: 'Pokaż $count produktów',
      few: 'Pokaż $count produkty',
      one: 'Pokaż $count produkt',
    );
    return '$_temp0';
  }

  @override
  String get filtersTapToReverse => 'Dotknij ponownie, aby odwrócić';

  @override
  String sortLabel(String sort) {
    String _temp0 = intl.Intl.selectLogic(sort, {
      'expiry': 'Data ważności',
      'added': 'Ostatnio dodane',
      'name': 'Nazwa',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String sortDetail(String sort) {
    String _temp0 = intl.Intl.selectLogic(sort, {
      'expiry': 'Najszybciej tracące ważność',
      'added': 'Najnowsze',
      'name': 'A–Z',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String sortDetailReversed(String sort) {
    String _temp0 = intl.Intl.selectLogic(sort, {
      'expiry': 'Najpóźniej tracące ważność',
      'added': 'Najstarsze',
      'name': 'Z–A',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get foodUnopened => 'Nieotwarte';

  @override
  String foodOpenedOn(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Otwarto $dateString';
  }

  @override
  String get foodExpired => 'Przeterminowane';

  @override
  String get foodToday => 'Dziś';

  @override
  String foodDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dnia',
      many: '$count dni',
      few: '$count dni',
      one: '$count dzień',
    );
    return '$_temp0';
  }

  @override
  String get foodMarkOpened => 'Oznacz jako otwarte';

  @override
  String get foodRemove => 'Usuń';

  @override
  String get addFoodTitle => 'Dodaj jedzenie ręcznie.';

  @override
  String get addFoodSubtitle =>
      'Wybierz, co to jest, a podpowiemy, kiedy trzeba to zjeść.';

  @override
  String get addFoodWhereDoesItGo => 'Gdzie to trafi?';

  @override
  String get addFoodWhatIsIt => 'Co to jest?';

  @override
  String get addFoodTypeRequired => 'Wybierz, co to jest.';

  @override
  String get addFoodChooseType => 'Wybierz rodzaj';

  @override
  String addFoodTypeNotKeptIn(String storage, String type) {
    String _temp0 = intl.Intl.selectLogic(storage, {
      'fridge':
          '$type zwykle nie przechowuje się w lodówce. Wybierz ponownie, co to jest.',
      'freezer':
          '$type zwykle nie przechowuje się w zamrażarce. Wybierz ponownie, co to jest.',
      'pantry':
          '$type zwykle nie przechowuje się w spiżarni. Wybierz ponownie, co to jest.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get addFoodName => 'Nazwa';

  @override
  String get addFoodNameHint => 'np. jogurt grecki';

  @override
  String get addFoodNameRequired => 'Podaj nazwę.';

  @override
  String get addFoodAmount => 'Ilość (opcjonalnie)';

  @override
  String get addFoodAmountHint => 'np. 500 g';

  @override
  String get addFoodBestBefore => 'Najlepiej spożyć przed';

  @override
  String get addFoodDatePlaceholder => 'Wybierz rodzaj lub datę';

  @override
  String get addFoodSuggested => 'sugerowana';

  @override
  String addFoodAddTo(String storage) {
    String _temp0 = intl.Intl.selectLogic(storage, {
      'fridge': 'Dodaj do lodówki',
      'freezer': 'Dodaj do zamrażarki',
      'pantry': 'Dodaj do spiżarni',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get typePickerTitle => 'Co to jest?';

  @override
  String typePickerKeepsIn(String storage) {
    String _temp0 = intl.Intl.selectLogic(storage, {
      'fridge': 'Jedzenie do przechowywania w lodówce',
      'freezer': 'Jedzenie do przechowywania w zamrażarce',
      'pantry': 'Jedzenie do przechowywania w spiżarni',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get typePickerSearchAll => 'Szukaj we wszystkich rodzajach';

  @override
  String get typePickerSearchOther => 'Szukaj w innych';

  @override
  String typePickerSearchCategory(String category) {
    return 'Szukaj: $category';
  }

  @override
  String get typePickerAllCategories => 'Wszystkie kategorie';

  @override
  String get typePickerOtherCategory => 'Inne';

  @override
  String typePickerTypeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rodzaju',
      many: '$count rodzajów',
      few: '$count rodzaje',
      one: '$count rodzaj',
    );
    return '$_temp0';
  }

  @override
  String get typePickerNoMatches => 'Brak pasujących rodzajów.';

  @override
  String typePickerDaysShort(int days) {
    return '$days d.';
  }

  @override
  String get settings => 'Ustawienia';

  @override
  String get close => 'Zamknij';

  @override
  String get subscribe => 'Subskrybuj';

  @override
  String get restoreSubscription => 'Przywróć subskrypcję';

  @override
  String get comingSoon => 'Wkrótce.';

  @override
  String get accountSection => 'Konto';

  @override
  String get generalSection => 'Ogólne';

  @override
  String get userSettings => 'Ustawienia użytkownika';

  @override
  String get devices => 'Urządzenia';

  @override
  String get language => 'Język';

  @override
  String get theme => 'Motyw';

  @override
  String get privacyPolicy => 'Polityka prywatności';

  @override
  String get termsOfService => 'Regulamin';

  @override
  String get deleteAccount => 'Usuń konto';

  @override
  String get deleteAccountWarning =>
      'To trwale usunie Twoje konto oraz lodówki, w których jesteś tylko Ty. Opuścisz wszystkie pozostałe lodówki. Tego nie można cofnąć.\n\nWpisz DELETE, aby potwierdzić.';

  @override
  String get deleteAccountTypeWord => 'Wpisz DELETE';

  @override
  String get systemDefault => 'Domyślny systemowy';

  @override
  String get themeLight => 'Jasny';

  @override
  String get themeDark => 'Ciemny';

  @override
  String get changeDisplayName => 'Zmień nazwę wyświetlaną';

  @override
  String get changeEmail => 'Zmień e-mail';

  @override
  String get changePassword => 'Zmień hasło';

  @override
  String get signOut => 'Wyloguj się';

  @override
  String get signOutConfirm =>
      'Wylogować się z FridgeFriend na tym urządzeniu?';

  @override
  String get displayName => 'Nazwa wyświetlana';

  @override
  String get email => 'E-mail';

  @override
  String get currentPassword => 'Obecne hasło';

  @override
  String get newPassword => 'Nowe hasło';

  @override
  String get save => 'Zapisz';

  @override
  String get cancel => 'Anuluj';

  @override
  String get delete => 'Usuń';

  @override
  String get thisDevice => 'To urządzenie';

  @override
  String lastActive(String date) {
    return 'Ostatnia aktywność: $date';
  }

  @override
  String get logOutDevice => 'Wyloguj';

  @override
  String logOutDeviceConfirm(String device) {
    return 'Wylogować $device?';
  }

  @override
  String get noDevices => 'Brak zalogowanych urządzeń.';

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get notifications => 'Powiadomienia';

  @override
  String get firstWarning => 'Pierwsze ostrzeżenie';

  @override
  String get dangerNotice => 'Ostrzeżenie krytyczne';

  @override
  String daysBefore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dnia wcześniej',
      many: '$count dni wcześniej',
      few: '$count dni wcześniej',
      one: '1 dzień wcześniej',
    );
    return '$_temp0';
  }

  @override
  String get sendTestNotification => 'Wyślij testowe powiadomienie';

  @override
  String get notificationsAllowSystem =>
      'Powiadomienia są wyłączone w ustawieniach systemu.';
}
