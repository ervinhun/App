// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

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
  String get fridges => 'Hűtők';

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
  String get remove => 'Eltávolítás';

  @override
  String get leave => 'Kilépés';

  @override
  String get create => 'Létrehozás';

  @override
  String get join => 'Csatlakozás';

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
  String get createFridge => 'Hűtő létrehozása';

  @override
  String get joinFridge => 'Csatlakozás meghívóval';

  @override
  String get fridgeName => 'Hűtő neve';

  @override
  String get inviteCode => 'Meghívókód';

  @override
  String get copyCode => 'Kód másolása';

  @override
  String get codeCopied => 'Kód kimásolva';

  @override
  String get regenerateCode => 'Új kód generálása';

  @override
  String get members => 'Tagok';

  @override
  String get owner => 'Tulajdonos';

  @override
  String get canPut => 'Ételt adhat hozzá';

  @override
  String get canUse => 'Ételt használhat';

  @override
  String removeMemberConfirm(String name) {
    return 'Eltávolítod a hűtőből: $name?';
  }

  @override
  String get leaveFridge => 'Kilépés a hűtőből';

  @override
  String leaveFridgeConfirm(String fridge) {
    return 'Kilépsz innen: $fridge?';
  }

  @override
  String get deleteFridge => 'Hűtő törlése';

  @override
  String deleteFridgeConfirm(String fridge) {
    return 'Törlöd ezt: $fridge, a tartalmával együtt?';
  }

  @override
  String get renameFridge => 'Hűtő átnevezése';

  @override
  String get noFridges => 'Még nincs hűtőd.';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tag',
      one: '1 tag',
    );
    return '$_temp0';
  }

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
  String accessUntil(String date) {
    return 'Hozzáférés eddig: $date';
  }

  @override
  String get limitAccess => 'Hozzáférés korlátozása eddig…';

  @override
  String get removeAccessLimit => 'Időkorlát törlése';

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
