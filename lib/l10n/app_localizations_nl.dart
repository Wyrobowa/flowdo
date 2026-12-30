// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get back => 'Terug';

  @override
  String get settings => 'Instellingen';

  @override
  String get allow => 'Sta toe';

  @override
  String get done => 'Klaar';

  @override
  String get quickTimer => 'Snelle timer';

  @override
  String get tasksAndBreaks => 'Taken en pauzes';

  @override
  String durHoursMinutes(int h, int m) {
    return '$h u $m min';
  }

  @override
  String durHours(int h) {
    return '$h u';
  }

  @override
  String durMinutesSeconds(int m, int s) {
    return '$m min $s s';
  }

  @override
  String durMinutes(int m) {
    return '$m min';
  }

  @override
  String durSeconds(int s) {
    return '$s s';
  }

  @override
  String get unitHours => 'u';

  @override
  String get unitMinutes => 'min';

  @override
  String get unitSeconds => 's';

  @override
  String spokenHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n uur',
      one: '1 uur',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n minuten',
      one: '1 minuut',
    );
    return '$_temp0';
  }

  @override
  String spokenSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n seconden',
      one: '1 seconde',
    );
    return '$_temp0';
  }

  @override
  String taskCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count taken',
      one: '1 taak',
    );
    return '$_temp0';
  }

  @override
  String get settingsModes => 'Modi';

  @override
  String get quickTimerSettingDescription =>
      'Eenvoudig aftellen zonder takenlijst.';

  @override
  String get tasksSettingDescription =>
      'Focusblokken gekoppeld aan een takenlijst.';

  @override
  String get appearance => 'Weergave';

  @override
  String get theme => 'Thema';

  @override
  String get themeLight => 'Licht';

  @override
  String get themeDark => 'Donker';

  @override
  String get themeSystem => 'Systeem';

  @override
  String get sessionDefaults => 'Standaardwaarden';

  @override
  String get focusTime => 'Focustijd';

  @override
  String get breakAfter => 'Pauze daarna';

  @override
  String get countdownWarning => 'Aftelwaarschuwing';

  @override
  String get soundAndNotifications => 'Geluid en meldingen';

  @override
  String get sounds => 'Geluiden';

  @override
  String get soundsDescription =>
      'Speel een belletje als focus of pauze eindigt.';

  @override
  String get enableNotifications => 'Meldingen aan';

  @override
  String get notificationsDescription =>
      'Krijg een melding als je focus- of pauzetijd eindigt.';

  @override
  String get notificationsBlocked =>
      'Meldingen zijn geblokkeerd — zet ze aan in de systeeminstellingen.';

  @override
  String get about => 'Over';

  @override
  String get sessionHistory => 'Sessiegeschiedenis';

  @override
  String get privacyPolicy => 'Privacybeleid';

  @override
  String get aboutApp => 'App';

  @override
  String get version => 'Versie';

  @override
  String get builtWith => 'Gemaakt met';

  @override
  String get preciseTiming => 'Precieze timing';

  @override
  String get preciseTimingBody =>
      'Meldingen kunnen een paar minuten te laat komen. Sta exacte alarmen toe om het meteen te weten als je timer afloopt.';

  @override
  String get phaseFocus => 'Focus';

  @override
  String get phaseBreak => 'Pauze';

  @override
  String nextTask(String title) {
    return 'Volgende: $title';
  }

  @override
  String get lastTask => 'De laatste, dan ben je klaar';

  @override
  String get timeForBreak => 'Tijd voor een pauze';

  @override
  String get markDoneEarly => 'Eerder als klaar markeren';

  @override
  String get doneEarly => 'Eerder klaar';

  @override
  String taskProgress(int current, int total) {
    return 'Taak $current van $total';
  }

  @override
  String roundProgress(int current, int total, String task) {
    return 'Ronde $current van $total, $task';
  }

  @override
  String get timeUp => 'Tijd is om';

  @override
  String timeRemaining(String time) {
    return 'Nog $time';
  }

  @override
  String timeRemainingPaused(String time) {
    return 'Nog $time, gepauzeerd';
  }

  @override
  String phaseTimer(String phase) {
    return 'Timer: $phase';
  }

  @override
  String get paused => 'Gepauzeerd';

  @override
  String get skip => 'Overslaan';

  @override
  String get pause => 'Pauzeer';

  @override
  String get resume => 'Hervat';

  @override
  String get stop => 'Stop';

  @override
  String get sessionComplete => 'Sessie voltooid!';

  @override
  String roundsComplete(int rounds) {
    return '$rounds rondes voltooid.\nGoed gedaan!';
  }

  @override
  String roundsOfTasks(int rounds, int tasks) {
    return '$rounds rondes van $tasks taken.\nGoed gedaan!';
  }

  @override
  String tasksFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Je hebt $count taken afgerond.',
      one: 'Je hebt 1 taak afgerond.',
    );
    return '$_temp0\nGoed gedaan!';
  }

  @override
  String timeFocused(String time) {
    return '$time gefocust';
  }

  @override
  String get today => 'Vandaag';

  @override
  String get yesterday => 'Gisteren';

  @override
  String historyEntry(String time, String tasks) {
    return '$time · $tasks';
  }

  @override
  String get noSessions => 'Nog geen sessies';

  @override
  String get noSessionsBody => 'Afgeronde sessies verschijnen hier.';

  @override
  String get reset => 'Herstel';

  @override
  String get addTask => 'Taak toevoegen';

  @override
  String tasksDone(int done, int total) {
    return '$done van $total taken klaar';
  }

  @override
  String get repeatList => 'Lijst herhalen';

  @override
  String startSession(String tasks, String duration) {
    return 'Start · $tasks · $duration';
  }

  @override
  String get noTasks => 'Nog geen taken';

  @override
  String get noTasksBody =>
      'Voeg taken toe met eigen focustijd\nen pauzes, en kom in de flow.';

  @override
  String get addFirstTask => 'Eerste taak toevoegen';

  @override
  String get focusFor => 'Focus gedurende';

  @override
  String get thenBreakFor => 'Dan pauze van';

  @override
  String get repeat => 'Herhalen';

  @override
  String get startTimer => 'Start timer';

  @override
  String focusAmount(String time) {
    return '$time focus';
  }

  @override
  String breakAmount(String time) {
    return '$time pauze';
  }

  @override
  String get modeQuestion => 'Hoe wil je vandaag werken?';

  @override
  String get quickTimerModeDescription =>
      'Kies een duur en ga aan de slag — zonder instellen.';

  @override
  String get tasksModeDescription =>
      'Voeg taken toe met eigen focustijd en pauzes.';

  @override
  String startTasks(String tasks) {
    return 'Start · $tasks';
  }

  @override
  String sessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessies',
      one: '1 sessie',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int days) {
    return '$days dagen op rij';
  }

  @override
  String get onboardingFocusTitle => 'Focus zonder afleiding';

  @override
  String get onboardingFocusBody =>
      'Zet je timer en kom in de flow. Geen onderbrekingen, alleen werk.';

  @override
  String get onboardingTasksTitle => 'Taken en vaste pauzes';

  @override
  String get onboardingTasksBody =>
      'Maak een takenlijst met eigen focusblokken en automatische pauzes.';

  @override
  String get onboardingReadyTitle => 'Klaar om te beginnen?';

  @override
  String get onboardingReadyBody =>
      'Je sessies blijven op je apparaat. Niets wordt gevolgd of gedeeld.';

  @override
  String get stayOnTrack => 'Blijf op koers';

  @override
  String get stayOnTrackBody =>
      'Krijg een melding als je focus- of pauzetijd eindigt.';

  @override
  String get notNow => 'Niet nu';

  @override
  String pageOf(int page, int total) {
    return 'Pagina $page van $total';
  }

  @override
  String get getStarted => 'Aan de slag';

  @override
  String get continueLabel => 'Verder';

  @override
  String get privacyDataTitle => 'Gegevensopslag';

  @override
  String get privacyDataBody =>
      'Alle gegevens blijven op je apparaat. Er wordt niets naar een server of derden gestuurd. Als je een back-up van je telefoon maakt met Google of iCloud, kunnen je Flowdo-gegevens daarin staan.';

  @override
  String get privacyNotificationsTitle => 'Meldingen';

  @override
  String get privacyNotificationsBody =>
      'Meldingen worden alleen gebruikt om te laten weten dat een timer afloopt. Er worden geen gegevens verzameld of gedeeld.';

  @override
  String get privacyAnalyticsTitle => 'Analyse';

  @override
  String get privacyAnalyticsBody =>
      'Geen — geen tracking, geen analyse, geen crashrapporten.';

  @override
  String get privacyContactTitle => 'Contact';

  @override
  String privacyContactBody(String email, String url) {
    return 'Vragen of opmerkingen? Mail naar $email of open een issue op $url.';
  }

  @override
  String get newTask => 'Nieuwe taak';

  @override
  String get editTask => 'Taak bewerken';

  @override
  String get deleteTask => 'Taak verwijderen';

  @override
  String get taskTitleHint => 'Waar wil je aan werken?';

  @override
  String get taskNoteHint => 'Voeg een notitie toe (optioneel)';

  @override
  String get saveChanges => 'Wijzigingen bewaren';

  @override
  String get markDone => 'Markeer als klaar';

  @override
  String get markNotDone => 'Markeer als niet klaar';

  @override
  String get reorder => 'Volgorde wijzigen';

  @override
  String get adjust => 'Aanpassen';

  @override
  String get swipeToAdjust => 'Veeg omhoog of omlaag om aan te passen';

  @override
  String repeatTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n keer herhalen',
      one: 'Eén keer herhalen',
    );
    return '$_temp0';
  }

  @override
  String get repeatFewer => 'Minder herhalingen';

  @override
  String get repeatMore => 'Meer herhalingen';

  @override
  String get alertSessionDoneBody => 'Alles klaar. Goed gedaan!';

  @override
  String alertTaskDone(String title) {
    return '$title klaar!';
  }

  @override
  String get alertTaskFallback => 'Taak';

  @override
  String get alertBreakBody => 'Tijd voor een pauze.';

  @override
  String get alertNextTaskBody => 'Door naar de volgende taak.';

  @override
  String get alertBreakOver => 'Pauze voorbij!';

  @override
  String get alertBackToWork => 'Weer aan het werk!';

  @override
  String get language => 'Taal';

  @override
  String get languageSameAsPhone => 'Zoals de telefoon';

  @override
  String get extras => 'Extra\'s';

  @override
  String get extrasUnlocked => 'Ontgrendeld';

  @override
  String get extrasOnce => 'Eén keer betalen en houden. Geen abonnement.';

  @override
  String get extrasWidgetTitle => 'Widget op je beginscherm';

  @override
  String get extrasWidgetBody =>
      'Zie de resterende tijd zonder de app te openen.';

  @override
  String get extrasWidgetNeedsIos => 'Vereist iOS 17 of nieuwer.';

  @override
  String get extrasColoursTitle => 'Kleurthema\'s';

  @override
  String get extrasColoursBody => 'Violet, roze en blauw, licht en donker.';

  @override
  String get extrasThanks => 'Extra\'s zijn ontgrendeld. Bedankt!';

  @override
  String unlockFor(String price) {
    return 'Ontgrendel voor $price';
  }

  @override
  String get restorePurchase => 'Aankoop herstellen';

  @override
  String get tryAgain => 'Opnieuw proberen';

  @override
  String get storeUnavailable => 'De winkel is nu niet bereikbaar.';

  @override
  String get purchaseFailed => 'Dat is niet gelukt. Probeer het opnieuw.';

  @override
  String get purchasePending =>
      'Wachten tot je betaling is verwerkt. Daarna worden de extra\'s ontgrendeld.';

  @override
  String get nothingToRestore =>
      'Geen eerdere aankoop gevonden in dit winkelaccount.';

  @override
  String get widgetLocked => 'Ontgrendel in Flowdo';

  @override
  String get colour => 'Kleur';

  @override
  String get colourAmber => 'Amber';

  @override
  String get colourViolet => 'Violet';

  @override
  String get colourRose => 'Roze';

  @override
  String get colourBlue => 'Blauw';

  @override
  String get privacyPurchasesTitle => 'Aankopen';

  @override
  String get privacyPurchasesBody =>
      'Apple of Google verwerkt de betaling voor Extra\'s. Flowdo vraagt de winkel op je telefoon of je ze hebt en ziet nooit je betaalgegevens.';
}
