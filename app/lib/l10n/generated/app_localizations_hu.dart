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
  String get loading => 'Betöltés…';

  @override
  String get commonTryAgain => 'Próbáld újra';

  @override
  String get commonUndo => 'Mégse';

  @override
  String get commonBack => 'Vissza';

  @override
  String get errorsGeneric => 'Valami hiba történt. Próbáld újra.';

  @override
  String get errorsOffline =>
      'A szerver nem érhető el. Ellenőrizd a kapcsolatot, és próbáld újra.';

  @override
  String errorsStatus(int status) {
    return 'Valami hiba történt ($status).';
  }

  @override
  String storage(String location) {
    String _temp0 = intl.Intl.selectLogic(location, {
      'fridge': 'Hűtő',
      'freezer': 'Fagyasztó',
      'pantry': 'Spájz',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get navMyFood => 'Főoldal';

  @override
  String get navSettings => 'Beállítások';

  @override
  String get navAddFood => 'Hozzáadás';

  @override
  String get authSignOut => 'Kijelentkezés';

  @override
  String get loginName => 'Név';

  @override
  String get loginNameRequired => 'Add meg a neved';

  @override
  String get loginEmail => 'E-mail';

  @override
  String get loginEmailInvalid => 'Adj meg érvényes e-mail-címet';

  @override
  String get loginPassword => 'Jelszó';

  @override
  String get loginPasswordTooShort => 'Legalább 8 karakter';

  @override
  String get loginConfirmPassword => 'Jelszó megerősítése';

  @override
  String get loginPasswordsDontMatch => 'A jelszavak nem egyeznek';

  @override
  String get loginSignIn => 'Bejelentkezés';

  @override
  String get loginCreateAccount => 'Fiók létrehozása';

  @override
  String get loginSwitchToSignIn => 'Van fiókod? Jelentkezz be';

  @override
  String get loginSwitchToRegister => 'Új vagy? Hozz létre fiókot';

  @override
  String get loginContinueWithGoogle => 'Folytatás Google-lel';

  @override
  String get loginContinueWithApple => 'Folytatás Apple-lel';

  @override
  String get loginContinueWithEmail => 'Folytatás e-maillel';

  @override
  String get loginContinueAsGuest => 'Folytatás vendégként';

  @override
  String get loginOtherWays => 'Más bejelentkezési módok';

  @override
  String get loginTagline => 'Kevesebb pazarlás. Több nyugalom.';

  @override
  String get loginTermsPrivacy => 'Feltételek · Adatvédelem';

  @override
  String get settingsGuestBody =>
      'Vendégként használod a FridgeFriendet. Az ételeid csak ezen a telefonon vannak mentve. Jelentkezz be, hogy biztonságban legyenek, és megoszthasd a helyedet másokkal: az ételeid veled jönnek.';

  @override
  String get settingsSignInOrCreate => 'Bejelentkezés vagy fiók létrehozása';

  @override
  String get notificationsOffTitle => 'Az értesítések ki vannak kapcsolva';

  @override
  String get notificationsOffBody =>
      'Amíg nem kapcsolod be a FridgeFriend értesítéseit, nem szólunk, ha valami hamarosan lejár.';

  @override
  String get notificationsOffNotNow => 'Most nem';

  @override
  String get notificationsOffOpenSettings => 'Beállítások megnyitása';

  @override
  String get guestFoodTitle => 'Hozzáadod az ételeket a fiókodhoz?';

  @override
  String get guestFoodBody =>
      'Ezen a telefonon mentett ételeid vannak. Szeretnéd hozzáadni őket a fiókodhoz?';

  @override
  String get guestFoodAddToAccount => 'Hozzáadás a fiókhoz';

  @override
  String get guestFoodKeepOnPhone => 'Marad a telefonon';

  @override
  String get dashboardNotificationsUnread => 'Értesítések, olvasatlan';

  @override
  String get dashboardSearchFood => 'Keresés';

  @override
  String get dashboardGridView => 'Rácsnézet';

  @override
  String get dashboardListView => 'Listanézet';

  @override
  String get dashboardEmptyStorage => 'Itt még nincs semmi.';

  @override
  String get dashboardNoMatches => 'Nincs egyező étel.';

  @override
  String dashboardComingSoon(String feature) {
    return '$feature: hamarosan érkezik.';
  }

  @override
  String get dashboardFeatureSwitchingFridges => 'Hely váltása';

  @override
  String get dashboardFeatureNotifications => 'Értesítések';

  @override
  String dashboardOpenedUndo(String name, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$name felbontva · fogyaszd el eddig: $dateString';
  }

  @override
  String dashboardAddedUndo(String name) {
    return '$name hozzáadva';
  }

  @override
  String dashboardEditedUndo(String name) {
    return '$name módosítva';
  }

  @override
  String dashboardRemovedUndo(String name) {
    return '$name eltávolítva';
  }

  @override
  String get dashboardSyncRejected =>
      'Néhány módosítást nem sikerült menteni: valaki más eltávolította az ételt, vagy már nem módosíthatod ezt a helyet.';

  @override
  String get dashboardSyncFailed =>
      'Nem sikerült frissíteni az ételeidet. A telefonon lévők megmaradnak, később újra próbáljuk.';

  @override
  String get offlineBanner =>
      'Nincs kapcsolat. A módosítások a telefonon mentődnek, és újra online állapotban szinkronizálódnak.';

  @override
  String offlineChangesWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count módosítás vár.',
      one: '$count módosítás vár.',
    );
    return '$_temp0';
  }

  @override
  String get dashboardSwipeHintTitle => 'Tipp:';

  @override
  String get dashboardSwipeHintBody =>
      'húzd a kártyát → a felbontottként jelöléséhez, vagy ← az eltávolításhoz.';

  @override
  String get dashboardSwipeHintClose => 'Tipp bezárása';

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
      'Jelentkezz be, hogy az ételeid a másokkal közös helyeiden legyenek.';

  @override
  String get dashboardSpacesFailed =>
      'Nem sikerült betölteni a helyeidet. Újrapróbálkozás…';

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
  String get filtersTitle => 'Rendezés és szűrés';

  @override
  String get filtersButton => 'Rendezés és szűrés';

  @override
  String get filtersReset => 'Visszaállítás';

  @override
  String get filtersSortBy => 'Rendezés';

  @override
  String get filtersShow => 'Megjelenítés';

  @override
  String filtersShowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count étel mutatása',
      one: '$count étel mutatása',
    );
    return '$_temp0';
  }

  @override
  String get filtersTapToReverse => 'Koppints újra a megfordításhoz';

  @override
  String sortLabel(String sort) {
    String _temp0 = intl.Intl.selectLogic(sort, {
      'expiry': 'Lejárati dátum',
      'added': 'Legutóbb hozzáadott',
      'name': 'Név',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String sortDetail(String sort) {
    String _temp0 = intl.Intl.selectLogic(sort, {
      'expiry': 'Legkorábbi elöl',
      'added': 'Legújabb elöl',
      'name': 'A–Z',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String sortDetailReversed(String sort) {
    String _temp0 = intl.Intl.selectLogic(sort, {
      'expiry': 'Legkésőbbi elöl',
      'added': 'Legrégebbi elöl',
      'name': 'Z–A',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get foodUnopened => 'Bontatlan';

  @override
  String foodOpenedOn(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Felbontva: $dateString';
  }

  @override
  String get foodExpired => 'Lejárt';

  @override
  String get foodToday => 'Ma';

  @override
  String foodDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nap',
      one: '$count nap',
    );
    return '$_temp0';
  }

  @override
  String get foodMarkOpened => 'Felbontottnak jelöl';

  @override
  String get foodRemove => 'Eltávolítás';

  @override
  String get foodEdit => 'Szerkesztés';

  @override
  String get foodDetailsType => 'Típus';

  @override
  String get foodDetailsSubcategory => 'Alkategória';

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
  String get fridgeSpaceNoneTitle => 'Még nincs egy helyed sem';

  @override
  String get fridgeSpaceNoneBody =>
      'A hely az, ahol az ételeid laknak: az otthonod, az irodád vagy egy közös albérlet. Hozz létre egy sajátot, vagy csatlakozz egyhez a tulajdonosától kapott meghívókóddal.';

  @override
  String get fridgeSpaceCreate => 'Hely létrehozása';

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
  String get fridgeSpaceNewTitle => 'Új hely';

  @override
  String get fridgeSpaceName => 'Név';

  @override
  String get fridgeSpaceCreateAction => 'Létrehozás';

  @override
  String get fridgeSpacePickStorage => 'Válassz legalább egyet.';

  @override
  String get fridgeSpaceJoinTitle => 'Csatlakozás egy helyhez';

  @override
  String get fridgeSpaceInviteCode => 'Meghívókód';

  @override
  String get fridgeSpaceJoinAction => 'Csatlakozás';

  @override
  String get fridgeSpaceFillIn => 'Kérjük, töltsd ki.';

  @override
  String get addFoodTitle => 'Étel hozzáadása kézzel.';

  @override
  String get editFoodTitle => 'Étel módosítása.';

  @override
  String get editFoodSave => 'Módosítások mentése';

  @override
  String get addFoodSubtitle =>
      'Válaszd ki, mi az, és javasoljuk, mikor érdemes megenni.';

  @override
  String get addFoodWhereDoesItGo => 'Hová kerül?';

  @override
  String get addFoodWhatIsIt => 'Mi ez?';

  @override
  String get addFoodTypeRequired => 'Válaszd ki, mi ez.';

  @override
  String get addFoodChooseType => 'Válassz típust';

  @override
  String addFoodTypeNotKeptIn(String storage, String type) {
    String _temp0 = intl.Intl.selectLogic(storage, {
      'fridge':
          '$type általában nem a hűtőben tárolandó. Válaszd ki újra, mi ez.',
      'freezer':
          '$type általában nem a fagyasztóban tárolandó. Válaszd ki újra, mi ez.',
      'pantry':
          '$type általában nem a spájzban tárolandó. Válaszd ki újra, mi ez.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get addFoodName => 'Név';

  @override
  String get addFoodNameHint => 'pl. görög joghurt';

  @override
  String get addFoodNameRequired => 'Adj neki nevet.';

  @override
  String get addFoodSubcategory => 'Alkategória (nem kötelező)';

  @override
  String get addFoodSubcategoryHint => 'pl. Gouda';

  @override
  String get addFoodAmount => 'Mennyiség (nem kötelező)';

  @override
  String get addFoodAmountHint => 'pl. 500 g';

  @override
  String get addFoodBestBefore => 'Minőségét megőrzi';

  @override
  String get addFoodDatePlaceholder => 'Válassz típust vagy dátumot';

  @override
  String get addFoodSuggested => 'javasolt';

  @override
  String addFoodAddTo(String storage) {
    String _temp0 = intl.Intl.selectLogic(storage, {
      'fridge': 'Hozzáadás a hűtőhöz',
      'freezer': 'Hozzáadás a fagyasztóhoz',
      'pantry': 'Hozzáadás a spájzhoz',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get typePickerTitle => 'Mi ez?';

  @override
  String typePickerKeepsIn(String storage) {
    String _temp0 = intl.Intl.selectLogic(storage, {
      'fridge': 'Hűtőben tárolható ételek',
      'freezer': 'Fagyasztóban tárolható ételek',
      'pantry': 'Spájzban tárolható ételek',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get typePickerSearchAll => 'Keresés az összes típusban';

  @override
  String get typePickerSearchOther => 'Keresés: egyéb';

  @override
  String typePickerSearchCategory(String category) {
    return 'Keresés: $category';
  }

  @override
  String get typePickerAllCategories => 'Összes kategória';

  @override
  String get typePickerOtherCategory => 'Egyéb';

  @override
  String typePickerGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'meatFish': 'Hús és hal',
      'dairyEggs': 'Tejtermék és tojás',
      'fruitVeg': 'Gyümölcs és zöldség',
      'breadGrains': 'Pékáru és gabona',
      'cupboard': 'Szárazáru',
      'drinks': 'Italok',
      'other': 'Egyéb',
    });
    return '$_temp0';
  }

  @override
  String typePickerTypeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count típus',
      one: '$count típus',
    );
    return '$_temp0';
  }

  @override
  String get typePickerNoMatches => 'Nincs egyező típus.';

  @override
  String typePickerDaysShort(int days) {
    return '$days n.';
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
      'Ez véglegesen törli a fiókodat és azokat a helyeket, amelyekben csak te vagy tag. Minden más helyről kilépsz. Ez nem vonható vissza.\n\nA megerősítéshez írd be: DELETE.';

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
      'A vonalkódokat az Open Food Facts (openfoodfacts.org) adatbázisában keressük. Ha egy termék nincs a telefonodon lévő adatbázisban, a vonalkód az ő weboldalukra kerül. A fiókod és a helyeid adatait nem osztjuk meg velük, de mint minden weboldal, ők is látják az internetcímedet.';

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

  @override
  String settingsTestSent(String body) {
    return 'Elküldve: $body';
  }

  @override
  String get fridgesManage => 'Helyek kezelése';

  @override
  String get fridgeRenameTitle => 'Hely átnevezése';

  @override
  String get fridgeYourRole => 'Szereped';

  @override
  String get fridgeMembers => 'Tagok';

  @override
  String fridgeMemberYou(String name) {
    return '$name (te)';
  }

  @override
  String get fridgeRemove => 'Eltávolítás';

  @override
  String fridgeRemoveMemberConfirm(String name, String space) {
    return 'Eltávolítod $name nevű tagot innen: $space? Elveszíti a hozzáférést az ételekhez, amíg meghívókóddal újra nem csatlakozik.';
  }

  @override
  String get fridgeLeave => 'Kilépés a helyről';

  @override
  String fridgeLeaveConfirm(String space) {
    return 'Kilépsz innen: $space? A visszatéréshez új meghívókód kell.';
  }

  @override
  String get fridgeDelete => 'Hely törlése';

  @override
  String fridgeDeleteConfirm(String space) {
    return 'Mindenkinek törlöd ezt: $space? Az ételek és a tagok is törlődnek, és ez nem vonható vissza.';
  }

  @override
  String get fridgeAccessLimited => 'Időkorlátos hozzáférés';

  @override
  String get fridgeAccessNoLimit => 'Nincs időkorlát';

  @override
  String fridgeAccessUntil(String date) {
    return 'Eddig: $date';
  }

  @override
  String get fridgeAccessClear => 'Időkorlát törlése';

  @override
  String get fridgeCanAdd => 'Hozzáadhat ételt';

  @override
  String get fridgeCanUse => 'Használhat és törölhet ételt';
}
