// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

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
  String get fridges => 'Køleskabe';

  @override
  String get barcodeDatabases => 'Stregkodedatabaser';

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
  String get remove => 'Fjern';

  @override
  String get leave => 'Forlad';

  @override
  String get create => 'Opret';

  @override
  String get join => 'Deltag';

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
  String get createFridge => 'Opret et køleskab';

  @override
  String get joinFridge => 'Deltag med invitationskode';

  @override
  String get fridgeName => 'Køleskabets navn';

  @override
  String get inviteCode => 'Invitationskode';

  @override
  String get copyCode => 'Kopiér kode';

  @override
  String get codeCopied => 'Kode kopieret';

  @override
  String get regenerateCode => 'Generér ny kode';

  @override
  String get members => 'Medlemmer';

  @override
  String get owner => 'Ejer';

  @override
  String get canPut => 'Kan tilføje mad';

  @override
  String get canUse => 'Kan bruge mad';

  @override
  String removeMemberConfirm(String name) {
    return 'Fjern $name fra dette køleskab?';
  }

  @override
  String get leaveFridge => 'Forlad køleskab';

  @override
  String leaveFridgeConfirm(String fridge) {
    return 'Forlad $fridge?';
  }

  @override
  String get deleteFridge => 'Slet køleskab';

  @override
  String deleteFridgeConfirm(String fridge) {
    return 'Slet $fridge og alt indhold?';
  }

  @override
  String get renameFridge => 'Omdøb køleskab';

  @override
  String get noFridges => 'Du har ingen køleskabe endnu.';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count medlemmer',
      one: '1 medlem',
    );
    return '$_temp0';
  }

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
  String accessUntil(String date) {
    return 'Adgang til $date';
  }

  @override
  String get limitAccess => 'Begræns adgang til…';

  @override
  String get removeAccessLimit => 'Fjern tidsbegrænsning';

  @override
  String get notificationsAllowSystem =>
      'Notifikationer er slået fra i systemindstillingerne.';

  @override
  String get scanTitle => 'Scan en stregkode';

  @override
  String get scanConsentTitle => 'Produktdata fra Open Food Facts';

  @override
  String get scanConsentBody =>
      'Stregkoder slås op i en database fra Open Food Facts (openfoodfacts.org). Hvis et produkt ikke findes i en database på din telefon, sendes stregkoden til deres hjemmeside. Vi deler ikke din konto eller dine køleskabsdata med dem, men som alle hjemmesider kan de se din internetadresse.';

  @override
  String get scanConsentAccept => 'Jeg forstår';

  @override
  String get scanNotProduct => 'Det er ikke en produktstregkode.';

  @override
  String scanNotFound(String code) {
    return 'Produktet $code blev ikke fundet.';
  }

  @override
  String get scanOffline =>
      'Findes ikke i dine downloadede databaser, og Open Food Facts kunne ikke nås.';

  @override
  String scanFailed(String code) {
    return 'Kunne ikke slå $code op.';
  }

  @override
  String get scanAttribution =>
      'Indeholder data fra Open Food Facts (openfoodfacts.org), tilgængelig under Open Database License (ODbL).';

  @override
  String get cameraDenied =>
      'Der kræves kameraadgang for at scanne stregkoder. Tillad det for FridgeFriend i telefonens indstillinger.';

  @override
  String get cameraFailed => 'Kameraet kunne ikke startes.';

  @override
  String get openSettings => 'Åbn indstillinger';

  @override
  String get databasesIntro =>
      'Download de lande, du handler i, for at scanne produkter uden internet. Det, der ikke findes, slås op på Open Food Facts.';

  @override
  String databaseDeleteConfirm(String name) {
    return 'Slet databasen for $name? Scanning bruger internettet til dens produkter.';
  }

  @override
  String get tapToRetry => 'Tryk for at prøve igen';

  @override
  String get databaseDownloaded => 'Downloadet';

  @override
  String get databaseUpdateAvailable => 'Opdatering tilgængelig';

  @override
  String get databaseUpdate => 'Opdater';

  @override
  String get databaseDownload => 'Download';

  @override
  String databaseProducts(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString produkter';
  }

  @override
  String databaseUpdated(String date) {
    return 'opdateret $date';
  }

  @override
  String get databaseInvalid => 'Den downloadede database er ikke gyldig.';
}
