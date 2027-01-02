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
  String get settingsGuestBody =>
      'FridgeFriend používate ako hosť. Vaše jedlo je uložené len v tomto telefóne. Prihláste sa, aby bolo v bezpečí a mohli ste zdieľať chladničku: vaše jedlo pôjde s vami.';

  @override
  String get settingsSignInOrCreate => 'Prihláste sa alebo vytvorte účet';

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
  String dashboardEditedUndo(String name) {
    return 'Upravené: $name';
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
  String dashboardCantAddTo(String space) {
    return 'Nemôžete pridávať jedlo do: $space.';
  }

  @override
  String dashboardMovedUndo(String name, String storage) {
    return '$name presunuté do: $storage';
  }

  @override
  String dashboardRemovedCount(int count) {
    return 'Odstránené: $count';
  }

  @override
  String get dashboardSignInForSpaces =>
      'Prihláste sa, aby ste mali jedlo v chladničkách, ktoré zdieľate s ostatnými.';

  @override
  String get dashboardSpacesFailed =>
      'Vaše chladničky sa nepodarilo načítať. Skúšam znova.';

  @override
  String dashboardSwitchedTo(String space) {
    return 'Prepnuté na: $space';
  }

  @override
  String get dashboardFirstDibs => 'Zjesť ako prvé';

  @override
  String get dashboardFineForAWhile => 'Ešte vydrží';

  @override
  String get dashboardRemoveAll => 'Odstrániť všetko';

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
  String get foodEdit => 'Upraviť';

  @override
  String get foodDetailsType => 'Druh';

  @override
  String get foodDetailsSubcategory => 'Podkategória';

  @override
  String get foodDetailsOpened => 'Otvorené';

  @override
  String get foodDetailsEatBy => 'Spotrebovať do';

  @override
  String foodDetailsExpiredDaysAgo(int days) {
    return 'expirovalo pred $days d.';
  }

  @override
  String get foodDetailsToday => 'dnes';

  @override
  String foodDetailsInDays(int days) {
    return 'o $days d.';
  }

  @override
  String foodDetailsMoveTo(String storage) {
    return 'Presunúť do: $storage';
  }

  @override
  String get fridgeSpaceNoneTitle => 'Zatiaľ nemáte chladničku';

  @override
  String get fridgeSpaceNoneBody =>
      'Chladnička je miesto, kde býva vaše jedlo: domov, kancelária alebo spoločný byt. Vytvorte si vlastnú alebo sa pripojte k existujúcej pomocou kódu pozvánky od jej vlastníka.';

  @override
  String get fridgeSpaceCreate => 'Vytvoriť chladničku';

  @override
  String get fridgeSpaceJoinWithCode => 'Pripojiť sa pomocou kódu pozvánky';

  @override
  String get fridgeSpaceOwner => 'Vlastník';

  @override
  String get fridgeSpaceMember => 'Člen';

  @override
  String fridgeSpaceInvite(String space) {
    return 'Pozvať ľudí do: $space';
  }

  @override
  String get fridgeSpaceNewCodeTitle => 'Vytvoriť nový kód?';

  @override
  String get fridgeSpaceNewCodeBody =>
      'Starý kód prestane fungovať. Členovia zostanú.';

  @override
  String get fridgeSpaceCancel => 'Zrušiť';

  @override
  String get fridgeSpaceNewCodeConfirm => 'Vytvoriť nový kód';

  @override
  String get fridgeSpaceInviteHint =>
      'Klepnú na „Pripojiť sa pomocou kódu pozvánky“ a zadajú:';

  @override
  String get fridgeSpaceCopyCode => 'Kopírovať kód';

  @override
  String get fridgeSpaceCopied => 'Skopírované';

  @override
  String get fridgeSpaceMakeNewCode => 'Vytvoriť nový kód';

  @override
  String get fridgeSpaceNewTitle => 'Nová chladnička';

  @override
  String get fridgeSpaceName => 'Názov';

  @override
  String get fridgeSpaceCreateAction => 'Vytvoriť';

  @override
  String get fridgeSpacePickStorage => 'Vyberte aspoň jedno.';

  @override
  String get fridgeSpaceJoinTitle => 'Pripojiť sa k chladničke';

  @override
  String get fridgeSpaceInviteCode => 'Kód pozvánky';

  @override
  String get fridgeSpaceJoinAction => 'Pripojiť sa';

  @override
  String get fridgeSpaceFillIn => 'Vyplňte toto pole.';

  @override
  String get addFoodTitle => 'Pridajte jedlo ručne.';

  @override
  String get editFoodTitle => 'Upravte jedlo.';

  @override
  String get editFoodSave => 'Uložiť zmeny';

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
  String get addFoodSubcategory => 'Podkategória (nepovinné)';

  @override
  String get addFoodSubcategoryHint => 'napr. Gouda';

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
  String typePickerGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'meatFish': 'Mäso a ryby',
      'dairyEggs': 'Mliečne výrobky a vajcia',
      'fruitVeg': 'Ovocie a zelenina',
      'breadGrains': 'Pečivo a obilniny',
      'cupboard': 'Trvanlivé potraviny',
      'drinks': 'Nápoje',
      'other': 'Ostatné',
    });
    return '$_temp0';
  }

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
  String get barcodeDatabases => 'Databázy čiarových kódov';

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
  String get scanTitle => 'Naskenovať čiarový kód';

  @override
  String get scanConsentTitle => 'Údaje o produktoch z Open Food Facts';

  @override
  String get scanConsentBody =>
      'Čiarové kódy sa vyhľadávajú v databáze Open Food Facts (openfoodfacts.org). Ak produkt nie je v databáze v telefóne, čiarový kód sa odošle na ich web. Údaje o vašom účte ani chladničke im neposkytujeme, ale ako každý web môžu vidieť vašu internetovú adresu.';

  @override
  String get scanConsentAccept => 'Rozumiem';

  @override
  String get scanNotProduct => 'Toto nie je čiarový kód produktu.';

  @override
  String scanNotFound(String code) {
    return 'Produkt $code sa nenašiel.';
  }

  @override
  String get scanOffline =>
      'Nie je v stiahnutých databázach a Open Food Facts sa nepodarilo kontaktovať.';

  @override
  String scanFailed(String code) {
    return 'Nepodarilo sa vyhľadať $code.';
  }

  @override
  String get scanAttribution =>
      'Obsahuje údaje z Open Food Facts (openfoodfacts.org), dostupné pod licenciou Open Database License (ODbL).';

  @override
  String get cameraDenied =>
      'Na skenovanie čiarových kódov je potrebný prístup ku kamere. Povoľte ho pre FridgeFriend v nastaveniach telefónu.';

  @override
  String get cameraFailed => 'Kameru sa nepodarilo spustiť.';

  @override
  String get openSettings => 'Otvoriť nastavenia';

  @override
  String get databasesIntro =>
      'Stiahnite si krajiny, v ktorých nakupujete, aby ste mohli skenovať produkty bez internetu. Čo sa nenájde, vyhľadá sa v Open Food Facts.';

  @override
  String databaseDeleteConfirm(String name) {
    return 'Odstrániť databázu $name? Skenovanie jej produktov bude používať internet.';
  }

  @override
  String get tapToRetry => 'Klepnutím skúste znova';

  @override
  String get databaseDownloaded => 'Stiahnuté';

  @override
  String get databaseUpdateAvailable => 'Dostupná aktualizácia';

  @override
  String get databaseUpdate => 'Aktualizovať';

  @override
  String get databaseDownload => 'Stiahnuť';

  @override
  String databaseProducts(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Produkty: $countString';
  }

  @override
  String databaseUpdated(String date) {
    return 'aktualizované $date';
  }

  @override
  String get databaseInvalid => 'Stiahnutá databáza je neplatná.';

  @override
  String settingsTestSent(String body) {
    return 'Odoslané: $body';
  }

  @override
  String get fridgesManage => 'Spravovať chladničky';

  @override
  String get fridgeRenameTitle => 'Premenovať chladničku';

  @override
  String get fridgeYourRole => 'Vaša rola';

  @override
  String get fridgeMembers => 'Členovia';

  @override
  String fridgeMemberYou(String name) {
    return '$name (vy)';
  }

  @override
  String get fridgeRemove => 'Odstrániť';

  @override
  String fridgeRemoveMemberConfirm(String name, String space) {
    return 'Odstrániť $name z: $space? Stratí prístup k jedlu, kým sa znova nepripojí pomocou kódu pozvánky.';
  }

  @override
  String get fridgeLeave => 'Opustiť chladničku';

  @override
  String fridgeLeaveConfirm(String space) {
    return 'Opustiť $space? Ak sa chcete vrátiť, potrebujete nový kód pozvánky.';
  }

  @override
  String get fridgeDelete => 'Odstrániť chladničku';

  @override
  String fridgeDeleteConfirm(String space) {
    return 'Odstrániť $space pre všetkých? Jedlo aj členovia sa odstránia a nedá sa to vrátiť späť.';
  }

  @override
  String get fridgeAccessLimited => 'Časovo obmedzený prístup';

  @override
  String get fridgeAccessNoLimit => 'Bez časového limitu';

  @override
  String fridgeAccessUntil(String date) {
    return 'Do $date';
  }

  @override
  String get fridgeAccessClear => 'Odstrániť časový limit';

  @override
  String get fridgeCanAdd => 'Môže pridávať jedlo';

  @override
  String get fridgeCanUse => 'Môže používať a odstraňovať jedlo';
}
