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
  String get loading => 'Indlæser…';

  @override
  String get commonTryAgain => 'Prøv igen';

  @override
  String get commonUndo => 'Fortryd';

  @override
  String get commonBack => 'Tilbage';

  @override
  String get errorsGeneric => 'Noget gik galt. Prøv igen.';

  @override
  String get errorsOffline =>
      'Kan ikke nå serveren. Tjek din forbindelse, og prøv igen.';

  @override
  String errorsStatus(int status) {
    return 'Noget gik galt ($status).';
  }

  @override
  String storage(String location) {
    String _temp0 = intl.Intl.selectLogic(location, {
      'fridge': 'Køleskab',
      'freezer': 'Fryser',
      'pantry': 'Spisekammer',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get navMyFood => 'Min mad';

  @override
  String get navSettings => 'Indstillinger';

  @override
  String get navAddFood => 'Tilføj mad';

  @override
  String get authSignOut => 'Log ud';

  @override
  String get loginName => 'Navn';

  @override
  String get loginNameRequired => 'Indtast dit navn';

  @override
  String get loginEmail => 'E-mail';

  @override
  String get loginEmailInvalid => 'Indtast en gyldig e-mail';

  @override
  String get loginPassword => 'Adgangskode';

  @override
  String get loginPasswordTooShort => 'Mindst 8 tegn';

  @override
  String get loginConfirmPassword => 'Bekræft adgangskode';

  @override
  String get loginPasswordsDontMatch => 'Adgangskoderne er ikke ens';

  @override
  String get loginSignIn => 'Log ind';

  @override
  String get loginCreateAccount => 'Opret konto';

  @override
  String get loginSwitchToSignIn => 'Har du en konto? Log ind';

  @override
  String get loginSwitchToRegister => 'Ny her? Opret en konto';

  @override
  String get loginContinueWithGoogle => 'Fortsæt med Google';

  @override
  String get loginContinueWithApple => 'Fortsæt med Apple';

  @override
  String get loginContinueWithEmail => 'Fortsæt med e-mail';

  @override
  String get loginContinueAsGuest => 'Fortsæt som gæst';

  @override
  String get loginOtherWays => 'Andre måder at logge ind på';

  @override
  String get loginTagline => 'Mindre spild. Mere ro.';

  @override
  String get loginTermsPrivacy => 'Vilkår · Privatliv';

  @override
  String get settingsGuestBody =>
      'Du bruger FridgeFriend som gæst. Din mad gemmes kun på denne telefon. Log ind for at holde den sikker og dele dit køleskab: din mad følger med dig.';

  @override
  String get settingsSignInOrCreate => 'Log ind eller opret en konto';

  @override
  String get notificationsOffTitle => 'Notifikationer er slået fra';

  @override
  String get notificationsOffBody =>
      'Du får ikke besked om mad, der snart udløber, før du slår notifikationer til for FridgeFriend.';

  @override
  String get notificationsOffNotNow => 'Ikke nu';

  @override
  String get notificationsOffOpenSettings => 'Åbn indstillinger';

  @override
  String get guestFoodTitle => 'Tilføj mad til din konto?';

  @override
  String get guestFoodBody =>
      'Du har mad gemt på denne telefon. Vil du føje den til din konto?';

  @override
  String get guestFoodAddToAccount => 'Tilføj til konto';

  @override
  String get guestFoodKeepOnPhone => 'Behold på denne telefon';

  @override
  String get dashboardNotificationsUnread => 'Notifikationer, ulæste';

  @override
  String get dashboardSearchFood => 'Søg';

  @override
  String get dashboardGridView => 'Gittervisning';

  @override
  String get dashboardListView => 'Listevisning';

  @override
  String get dashboardEmptyStorage => 'Der er ikke noget her endnu.';

  @override
  String get dashboardNoMatches => 'Ingen mad matcher.';

  @override
  String dashboardComingSoon(String feature) {
    return '$feature kommer snart.';
  }

  @override
  String get dashboardFeatureSwitchingFridges => 'Skift køleskab';

  @override
  String get dashboardFeatureNotifications => 'Notifikationer';

  @override
  String dashboardOpenedUndo(String name, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$name åbnet · spis senest $dateString';
  }

  @override
  String dashboardAddedUndo(String name) {
    return '$name tilføjet';
  }

  @override
  String dashboardEditedUndo(String name) {
    return '$name ændret';
  }

  @override
  String dashboardRemovedUndo(String name) {
    return '$name fjernet';
  }

  @override
  String get dashboardSyncRejected =>
      'Nogle ændringer kunne ikke gemmes: en anden har fjernet den mad, eller du kan ikke længere ændre dette køleskab.';

  @override
  String get dashboardSyncFailed =>
      'Kunne ikke opdatere din mad. Det, der er på telefonen, beholdes, og vi prøver igen senere.';

  @override
  String get offlineBanner =>
      'Du er offline. Ændringer gemmes på denne telefon og synkroniseres, når du er online igen.';

  @override
  String offlineChangesWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ændringer venter.',
      one: '$count ændring venter.',
    );
    return '$_temp0';
  }

  @override
  String get dashboardSwipeHintTitle => 'Tip:';

  @override
  String get dashboardSwipeHintBody =>
      'stryg et kort → for at markere det som åbnet, eller ← for at fjerne det.';

  @override
  String get dashboardSwipeHintClose => 'Luk tip';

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
  String get filtersTitle => 'Sortér og filtrér';

  @override
  String get filtersButton => 'Sortér og filtrér';

  @override
  String get filtersReset => 'Nulstil';

  @override
  String get filtersSortBy => 'Sortér efter';

  @override
  String get filtersShow => 'Vis';

  @override
  String filtersShowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vis $count madvarer',
      one: 'Vis $count madvare',
    );
    return '$_temp0';
  }

  @override
  String get filtersTapToReverse => 'Tryk igen for at vende rækkefølgen';

  @override
  String sortLabel(String sort) {
    String _temp0 = intl.Intl.selectLogic(sort, {
      'expiry': 'Udløbsdato',
      'added': 'Senest tilføjet',
      'name': 'Navn',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String sortDetail(String sort) {
    String _temp0 = intl.Intl.selectLogic(sort, {
      'expiry': 'Udløber først',
      'added': 'Nyeste først',
      'name': 'A til Å',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String sortDetailReversed(String sort) {
    String _temp0 = intl.Intl.selectLogic(sort, {
      'expiry': 'Udløber sidst',
      'added': 'Ældste først',
      'name': 'Å til A',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get foodUnopened => 'Uåbnet';

  @override
  String foodOpenedOn(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Åbnet $dateString';
  }

  @override
  String get foodExpired => 'Udløbet';

  @override
  String get foodToday => 'I dag';

  @override
  String foodDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dage',
      one: '$count dag',
    );
    return '$_temp0';
  }

  @override
  String get foodMarkOpened => 'Markér åbnet';

  @override
  String get foodRemove => 'Fjern';

  @override
  String get foodEdit => 'Redigér';

  @override
  String get foodDetailsType => 'Type';

  @override
  String get foodDetailsSubcategory => 'Underkategori';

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
  String get addFoodTitle => 'Tilføj mad manuelt.';

  @override
  String get editFoodTitle => 'Ret mad.';

  @override
  String get editFoodSave => 'Gem ændringer';

  @override
  String get addFoodSubtitle =>
      'Vælg, hvad det er, så foreslår vi, hvornår det skal spises.';

  @override
  String get addFoodWhereDoesItGo => 'Hvor skal det hen?';

  @override
  String get addFoodWhatIsIt => 'Hvad er det?';

  @override
  String get addFoodTypeRequired => 'Vælg, hvad det er.';

  @override
  String get addFoodChooseType => 'Vælg en type';

  @override
  String addFoodTypeNotKeptIn(String storage, String type) {
    String _temp0 = intl.Intl.selectLogic(storage, {
      'fridge':
          '$type opbevares normalt ikke i køleskabet. Vælg igen, hvad det er.',
      'freezer':
          '$type opbevares normalt ikke i fryseren. Vælg igen, hvad det er.',
      'pantry':
          '$type opbevares normalt ikke i spisekammeret. Vælg igen, hvad det er.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get addFoodName => 'Navn';

  @override
  String get addFoodNameHint => 'fx græsk yoghurt';

  @override
  String get addFoodNameRequired => 'Giv det et navn.';

  @override
  String get addFoodSubcategory => 'Underkategori (valgfri)';

  @override
  String get addFoodSubcategoryHint => 'f.eks. Gouda';

  @override
  String get addFoodAmount => 'Mængde (valgfrit)';

  @override
  String get addFoodAmountHint => 'fx 500 g';

  @override
  String get addFoodBestBefore => 'Bedst før';

  @override
  String get addFoodDatePlaceholder => 'Vælg en type eller dato';

  @override
  String get addFoodSuggested => 'foreslået';

  @override
  String addFoodAddTo(String storage) {
    String _temp0 = intl.Intl.selectLogic(storage, {
      'fridge': 'Tilføj til køleskab',
      'freezer': 'Tilføj til fryser',
      'pantry': 'Tilføj til spisekammer',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get typePickerTitle => 'Hvad er det?';

  @override
  String typePickerKeepsIn(String storage) {
    String _temp0 = intl.Intl.selectLogic(storage, {
      'fridge': 'Mad, der kan opbevares i køleskabet',
      'freezer': 'Mad, der kan opbevares i fryseren',
      'pantry': 'Mad, der kan opbevares i spisekammeret',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get typePickerSearchAll => 'Søg i alle typer';

  @override
  String get typePickerSearchOther => 'Søg i andet';

  @override
  String typePickerSearchCategory(String category) {
    return 'Søg i $category';
  }

  @override
  String get typePickerAllCategories => 'Alle kategorier';

  @override
  String get typePickerOtherCategory => 'Andet';

  @override
  String typePickerGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'meatFish': 'Kød & fisk',
      'dairyEggs': 'Mejeri & æg',
      'fruitVeg': 'Frugt & grønt',
      'breadGrains': 'Brød & korn',
      'cupboard': 'Kolonial',
      'drinks': 'Drikkevarer',
      'other': 'Andet',
    });
    return '$_temp0';
  }

  @override
  String typePickerTypeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count typer',
      one: '$count type',
    );
    return '$_temp0';
  }

  @override
  String get typePickerNoMatches => 'Ingen typer matcher.';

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
  String get noDevices => 'Ingen indloggede enheder.';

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

  @override
  String settingsTestSent(String body) {
    return 'Sendt: $body';
  }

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
  String get fridgeAccessClear => 'Fjern tidsgrænsen';

  @override
  String get fridgeCanAdd => 'Kan tilføje mad';

  @override
  String get fridgeCanUse => 'Kan bruge og fjerne mad';
}
