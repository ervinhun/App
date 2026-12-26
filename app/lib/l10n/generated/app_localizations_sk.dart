// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get appTitle => 'FridgeFriend';

  @override
  String get loading => 'Načítava sa…';

  @override
  String get commonTryAgain => 'Skúsiť znova';

  @override
  String get commonUndo => 'Vrátiť späť';

  @override
  String get commonBack => 'Späť';

  @override
  String get errorsGeneric => 'Niečo sa pokazilo. Skúste to znova.';

  @override
  String get errorsOffline =>
      'Server je nedostupný. Skontrolujte pripojenie a skúste to znova.';

  @override
  String errorsStatus(int status) {
    return 'Niečo sa pokazilo ($status).';
  }

  @override
  String storage(String location) {
    String _temp0 = intl.Intl.selectLogic(location, {
      'fridge': 'Chladnička',
      'freezer': 'Mraznička',
      'pantry': 'Špajza',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get navMyFood => 'Domov';

  @override
  String get navSettings => 'Nastavenia';

  @override
  String get navAddFood => 'Pridať jedlo';

  @override
  String get authSignOut => 'Odhlásiť sa';

  @override
  String get loginName => 'Meno';

  @override
  String get loginNameRequired => 'Zadajte svoje meno';

  @override
  String get loginEmail => 'E-mail';

  @override
  String get loginEmailInvalid => 'Zadajte platný e-mail';

  @override
  String get loginPassword => 'Heslo';

  @override
  String get loginPasswordTooShort => 'Aspoň 8 znakov';

  @override
  String get loginConfirmPassword => 'Potvrďte heslo';

  @override
  String get loginPasswordsDontMatch => 'Heslá sa nezhodujú';

  @override
  String get loginSignIn => 'Prihlásiť sa';

  @override
  String get loginCreateAccount => 'Vytvoriť účet';

  @override
  String get loginSwitchToSignIn => 'Máte účet? Prihláste sa';

  @override
  String get loginSwitchToRegister => 'Ste tu prvýkrát? Vytvorte si účet';

  @override
  String get loginContinueWithGoogle => 'Pokračovať cez Google';

  @override
  String get loginContinueWithApple => 'Pokračovať cez Apple';

  @override
  String get loginContinueWithEmail => 'Pokračovať cez e-mail';

  @override
  String get loginContinueAsGuest => 'Pokračovať ako hosť';

  @override
  String get loginOtherWays => 'Iné spôsoby prihlásenia';

  @override
  String get loginTagline => 'Menej plytvania. Viac pokoja.';

  @override
  String get loginTermsPrivacy => 'Podmienky · Súkromie';

  @override
  String get settingsTitle => 'Nastavenia';

  @override
  String get settingsAccount => 'Účet';

  @override
  String get settingsGuestBody =>
      'FridgeFriend používate ako hosť. Vaše jedlo je uložené len v tomto telefóne. Prihláste sa, aby bolo v bezpečí a mohli ste zdieľať chladničku: vaše jedlo pôjde s vami.';

  @override
  String get settingsSignInOrCreate => 'Prihláste sa alebo vytvorte účet';

  @override
  String settingsSignedInAs(String name) {
    return 'Ste prihlásení ako $name';
  }

  @override
  String get settingsCreateContainerOn => 'createContainer je zapnuté';

  @override
  String get settingsFridges => 'Vaše chladničky';

  @override
  String get settingsFridgesComingSoon =>
      'Správa chladničiek bude čoskoro k dispozícii.';

  @override
  String get settingsSendTest => 'Odoslať testovacie upozornenie';

  @override
  String settingsTestSent(String body) {
    return 'Odoslané: $body';
  }

  @override
  String get settingsTest1Enabled => 'Funkcia test1 je zapnutá';

  @override
  String get settingsTest1Dialog => 'Toto je zapnuté';

  @override
  String get notificationsOffTitle => 'Upozornenia sú vypnuté';

  @override
  String get notificationsOffBody =>
      'Nedozviete sa o jedle, ktorému čoskoro vyprší platnosť, kým nezapnete upozornenia pre FridgeFriend.';

  @override
  String get notificationsOffNotNow => 'Teraz nie';

  @override
  String get notificationsOffOpenSettings => 'Otvoriť nastavenia';

  @override
  String get guestFoodTitle => 'Pridať jedlo do účtu?';

  @override
  String get guestFoodBody =>
      'V tomto telefóne máte uložené jedlo. Chcete ho pridať do svojho účtu?';

  @override
  String get guestFoodAddToAccount => 'Pridať do účtu';

  @override
  String get guestFoodKeepOnPhone => 'Ponechať v tomto telefóne';

  @override
  String get dashboardNotificationsUnread => 'Upozornenia, neprečítané';

  @override
  String get dashboardSearchFood => 'Hľadať';

  @override
  String get dashboardGridView => 'Zobrazenie mriežky';

  @override
  String get dashboardListView => 'Zobrazenie zoznamu';

  @override
  String get dashboardEmptyStorage => 'Zatiaľ tu nič nie je.';

  @override
  String get dashboardNoMatches => 'Žiadne zodpovedajúce jedlo.';

  @override
  String dashboardComingSoon(String feature) {
    return '$feature: čoskoro.';
  }

  @override
  String get dashboardFeatureSwitchingFridges => 'Prepínanie chladničiek';

  @override
  String get dashboardFeatureNotifications => 'Upozornenia';

  @override
  String dashboardOpenedUndo(String name, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Otvorené: $name · spotrebujte do $dateString';
  }

  @override
  String dashboardAddedUndo(String name) {
    return 'Pridané: $name';
  }

  @override
  String dashboardRemovedUndo(String name) {
    return 'Odstránené: $name';
  }

  @override
  String get dashboardSyncRejected =>
      'Niektoré zmeny sa nepodarilo uložiť: niekto iný toto jedlo odstránil alebo už túto chladničku nemôžete meniť.';

  @override
  String get dashboardSyncFailed =>
      'Jedlo sa nepodarilo obnoviť. To, čo je v telefóne, zostáva a skúsime to znova neskôr.';

  @override
  String get offlineBanner =>
      'Ste offline. Zmeny sa ukladajú v tomto telefóne a po opätovnom pripojení sa synchronizujú.';

  @override
  String offlineChangesWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Čaká $count zmien.',
      many: 'Čaká $count zmeny.',
      few: 'Čakajú $count zmeny.',
      one: 'Čaká $count zmena.',
    );
    return '$_temp0';
  }

  @override
  String get dashboardSwipeHintTitle => 'Tip:';

  @override
  String get dashboardSwipeHintBody =>
      'potiahnite kartu →, aby ste ju označili ako otvorenú, alebo ←, aby ste ju odstránili.';

  @override
  String get dashboardSwipeHintClose => 'Zavrieť tip';

  @override
  String get filtersTitle => 'Zoradiť a filtrovať';

  @override
  String get filtersButton => 'Zoradiť a filtrovať';

  @override
  String get filtersReset => 'Resetovať';

  @override
  String get filtersSortBy => 'Zoradiť podľa';

  @override
  String get filtersShow => 'Zobraziť';

  @override
  String filtersShowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zobraziť $count potravín',
      many: 'Zobraziť $count potraviny',
      few: 'Zobraziť $count potraviny',
      one: 'Zobraziť $count potravinu',
    );
    return '$_temp0';
  }

  @override
  String get filtersTapToReverse => 'Ťuknutím znova obrátite poradie';

  @override
  String sortLabel(String sort) {
    String _temp0 = intl.Intl.selectLogic(sort, {
      'expiry': 'Dátum spotreby',
      'added': 'Naposledy pridané',
      'name': 'Názov',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String sortDetail(String sort) {
    String _temp0 = intl.Intl.selectLogic(sort, {
      'expiry': 'Najskôr končiace',
      'added': 'Najnovšie',
      'name': 'A–Z',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String sortDetailReversed(String sort) {
    String _temp0 = intl.Intl.selectLogic(sort, {
      'expiry': 'Najneskôr končiace',
      'added': 'Najstaršie',
      'name': 'Z–A',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get foodUnopened => 'Neotvorené';

  @override
  String foodOpenedOn(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Otvorené $dateString';
  }

  @override
  String get foodExpired => 'Expirované';

  @override
  String get foodToday => 'Dnes';

  @override
  String foodDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dní',
      many: '$count dňa',
      few: '$count dni',
      one: '$count deň',
    );
    return '$_temp0';
  }

  @override
  String get foodMarkOpened => 'Označiť ako otvorené';

  @override
  String get foodRemove => 'Odstrániť';

  @override
  String get addFoodTitle => 'Pridajte jedlo ručne.';

  @override
  String get addFoodSubtitle =>
      'Vyberte, čo to je, a navrhneme, kedy to treba zjesť.';

  @override
  String get addFoodWhereDoesItGo => 'Kam to patrí?';

  @override
  String get addFoodWhatIsIt => 'Čo to je?';

  @override
  String get addFoodTypeRequired => 'Vyberte, čo to je.';

  @override
  String get addFoodChooseType => 'Vyberte druh';

  @override
  String addFoodTypeNotKeptIn(String storage, String type) {
    String _temp0 = intl.Intl.selectLogic(storage, {
      'fridge':
          '$type sa zvyčajne neskladuje v chladničke. Vyberte znova, čo to je.',
      'freezer':
          '$type sa zvyčajne neskladuje v mrazničke. Vyberte znova, čo to je.',
      'pantry':
          '$type sa zvyčajne neskladuje v špajzi. Vyberte znova, čo to je.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get addFoodName => 'Názov';

  @override
  String get addFoodNameHint => 'napr. grécky jogurt';

  @override
  String get addFoodNameRequired => 'Zadajte názov.';

  @override
  String get addFoodAmount => 'Množstvo (voliteľné)';

  @override
  String get addFoodAmountHint => 'napr. 500 g';

  @override
  String get addFoodBestBefore => 'Minimálna trvanlivosť do';

  @override
  String get addFoodDatePlaceholder => 'Vyberte druh alebo dátum';

  @override
  String get addFoodSuggested => 'navrhnutý';

  @override
  String addFoodAddTo(String storage) {
    String _temp0 = intl.Intl.selectLogic(storage, {
      'fridge': 'Pridať do chladničky',
      'freezer': 'Pridať do mrazničky',
      'pantry': 'Pridať do špajze',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get typePickerTitle => 'Čo to je?';

  @override
  String typePickerKeepsIn(String storage) {
    String _temp0 = intl.Intl.selectLogic(storage, {
      'fridge': 'Jedlo na uskladnenie v chladničke',
      'freezer': 'Jedlo na uskladnenie v mrazničke',
      'pantry': 'Jedlo na uskladnenie v špajzi',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get typePickerSearchAll => 'Hľadať vo všetkých druhoch';

  @override
  String get typePickerSearchOther => 'Hľadať v iných';

  @override
  String typePickerSearchCategory(String category) {
    return 'Hľadať: $category';
  }

  @override
  String get typePickerAllCategories => 'Všetky kategórie';

  @override
  String get typePickerOtherCategory => 'Iné';

  @override
  String typePickerTypeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count druhov',
      many: '$count druhu',
      few: '$count druhy',
      one: '$count druh',
    );
    return '$_temp0';
  }

  @override
  String get typePickerNoMatches => 'Žiadne zodpovedajúce druhy.';

  @override
  String typePickerDaysShort(int days) {
    return '$days d';
  }

  @override
  String get settings => 'Nastavenia';

  @override
  String get close => 'Zavrieť';

  @override
  String get subscribe => 'Predplatiť';

  @override
  String get restoreSubscription => 'Obnoviť predplatné';

  @override
  String get comingSoon => 'Čoskoro.';

  @override
  String get accountSection => 'Účet';

  @override
  String get generalSection => 'Všeobecné';

  @override
  String get userSettings => 'Nastavenia používateľa';

  @override
  String get devices => 'Zariadenia';

  @override
  String get barcodeDatabases => 'Barcode databases';

  @override
  String get language => 'Jazyk';

  @override
  String get theme => 'Motív';

  @override
  String get privacyPolicy => 'Ochrana súkromia';

  @override
  String get termsOfService => 'Podmienky používania';

  @override
  String get deleteAccount => 'Odstrániť účet';

  @override
  String get deleteAccountWarning =>
      'Týmto natrvalo odstránite svoj účet a chladničky, v ktorých ste iba vy. Opustíte všetky ostatné chladničky. Toto sa nedá vrátiť späť.\n\nNa potvrdenie napíšte DELETE.';

  @override
  String get deleteAccountTypeWord => 'Napíšte DELETE';

  @override
  String get systemDefault => 'Podľa systému';

  @override
  String get themeLight => 'Svetlý';

  @override
  String get themeDark => 'Tmavý';

  @override
  String get changeDisplayName => 'Zmeniť zobrazované meno';

  @override
  String get changeEmail => 'Zmeniť e-mail';

  @override
  String get changePassword => 'Zmeniť heslo';

  @override
  String get signOut => 'Odhlásiť sa';

  @override
  String get signOutConfirm => 'Odhlásiť sa z FridgeFriend na tomto zariadení?';

  @override
  String get displayName => 'Zobrazované meno';

  @override
  String get email => 'E-mail';

  @override
  String get currentPassword => 'Aktuálne heslo';

  @override
  String get newPassword => 'Nové heslo';

  @override
  String get save => 'Uložiť';

  @override
  String get cancel => 'Zrušiť';

  @override
  String get delete => 'Odstrániť';

  @override
  String get thisDevice => 'Toto zariadenie';

  @override
  String lastActive(String date) {
    return 'Naposledy aktívne: $date';
  }

  @override
  String get logOutDevice => 'Odhlásiť';

  @override
  String logOutDeviceConfirm(String device) {
    return 'Odhlásiť $device?';
  }

  @override
  String get noDevices => 'Žiadne prihlásené zariadenia.';

  @override
  String get retry => 'Skúsiť znova';

  @override
  String get notifications => 'Upozornenia';

  @override
  String get firstWarning => 'Prvé upozornenie';

  @override
  String get dangerNotice => 'Kritické upozornenie';

  @override
  String daysBefore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dní vopred',
      many: '$count dňa vopred',
      few: '$count dni vopred',
      one: '1 deň vopred',
    );
    return '$_temp0';
  }

  @override
  String get sendTestNotification => 'Odoslať testovacie upozornenie';

  @override
  String get notificationsAllowSystem =>
      'Upozornenia sú vypnuté v nastaveniach systému.';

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
}
