// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get back => 'Zurück';

  @override
  String get settings => 'Einstellungen';

  @override
  String get allow => 'Erlauben';

  @override
  String get done => 'Fertig';

  @override
  String get quickTimer => 'Schnell-Timer';

  @override
  String get tasksAndBreaks => 'Aufgaben & Pausen';

  @override
  String durHoursMinutes(int h, int m) {
    return '$h h $m min';
  }

  @override
  String durHours(int h) {
    return '$h h';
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
  String get unitHours => 'h';

  @override
  String get unitMinutes => 'min';

  @override
  String get unitSeconds => 's';

  @override
  String spokenHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Stunden',
      one: '1 Stunde',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Minuten',
      one: '1 Minute',
    );
    return '$_temp0';
  }

  @override
  String spokenSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Sekunden',
      one: '1 Sekunde',
    );
    return '$_temp0';
  }

  @override
  String taskCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben',
      one: '1 Aufgabe',
    );
    return '$_temp0';
  }

  @override
  String get settingsModes => 'Modi';

  @override
  String get quickTimerSettingDescription =>
      'Einfacher Countdown ohne Aufgabenliste.';

  @override
  String get tasksSettingDescription =>
      'Fokusblöcke, verknüpft mit einer Aufgabenliste.';

  @override
  String get appearance => 'Darstellung';

  @override
  String get theme => 'Design';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeSystem => 'System';

  @override
  String get sessionDefaults => 'Standardwerte';

  @override
  String get focusTime => 'Fokuszeit';

  @override
  String get breakAfter => 'Pause danach';

  @override
  String get countdownWarning => 'Countdown-Hinweis';

  @override
  String get soundAndNotifications => 'Ton & Mitteilungen';

  @override
  String get sounds => 'Töne';

  @override
  String get soundsDescription =>
      'Klang abspielen, wenn Fokus oder Pause endet.';

  @override
  String get enableNotifications => 'Mitteilungen aktivieren';

  @override
  String get notificationsDescription =>
      'Benachrichtigung, wenn Fokus- oder Pausenzeit endet.';

  @override
  String get notificationsBlocked =>
      'Mitteilungen sind blockiert – aktiviere sie in den Systemeinstellungen.';

  @override
  String get about => 'Info';

  @override
  String get sessionHistory => 'Sitzungsverlauf';

  @override
  String get privacyPolicy => 'Datenschutz';

  @override
  String get aboutApp => 'App';

  @override
  String get version => 'Version';

  @override
  String get builtWith => 'Erstellt mit';

  @override
  String get preciseTiming => 'Genaue Zeit';

  @override
  String get preciseTimingBody =>
      'Hinweise können einige Minuten zu spät kommen. Erlaube exakte Wecker, um sofort zu erfahren, wann dein Timer endet.';

  @override
  String get phaseFocus => 'Fokus';

  @override
  String get phaseBreak => 'Pause';

  @override
  String nextTask(String title) {
    return 'Als Nächstes: $title';
  }

  @override
  String get lastTask => 'Die letzte, dann bist du fertig';

  @override
  String get timeForBreak => 'Zeit für eine Pause';

  @override
  String get markDoneEarly => 'Vorzeitig als erledigt markieren';

  @override
  String get doneEarly => 'Vorzeitig fertig';

  @override
  String taskProgress(int current, int total) {
    return 'Aufgabe $current von $total';
  }

  @override
  String roundProgress(int current, int total, String task) {
    return 'Runde $current von $total, $task';
  }

  @override
  String get timeUp => 'Zeit abgelaufen';

  @override
  String timeRemaining(String time) {
    return 'Noch $time';
  }

  @override
  String timeRemainingPaused(String time) {
    return 'Noch $time, pausiert';
  }

  @override
  String phaseTimer(String phase) {
    return '$phase-Timer';
  }

  @override
  String get paused => 'Pausiert';

  @override
  String get skip => 'Überspringen';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Fortsetzen';

  @override
  String get stop => 'Stopp';

  @override
  String get sessionComplete => 'Sitzung abgeschlossen!';

  @override
  String roundsComplete(int rounds) {
    return '$rounds Runden geschafft.\nGute Arbeit!';
  }

  @override
  String roundsOfTasks(int rounds, int tasks) {
    return '$rounds Runden mit je $tasks Aufgaben.\nGute Arbeit!';
  }

  @override
  String tasksFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Du hast $count Aufgaben erledigt.',
      one: 'Du hast 1 Aufgabe erledigt.',
    );
    return '$_temp0\nGute Arbeit!';
  }

  @override
  String timeFocused(String time) {
    return '$time fokussiert';
  }

  @override
  String get today => 'Heute';

  @override
  String get yesterday => 'Gestern';

  @override
  String historyEntry(String time, String tasks) {
    return '$time · $tasks';
  }

  @override
  String get noSessions => 'Noch keine Sitzungen';

  @override
  String get noSessionsBody => 'Abgeschlossene Sitzungen erscheinen hier.';

  @override
  String get reset => 'Zurücksetzen';

  @override
  String get addTask => 'Aufgabe hinzufügen';

  @override
  String tasksDone(int done, int total) {
    return '$done von $total Aufgaben erledigt';
  }

  @override
  String get repeatList => 'Liste wiederholen';

  @override
  String startSession(String tasks, String duration) {
    return 'Starten · $tasks · $duration';
  }

  @override
  String get noTasks => 'Noch keine Aufgaben';

  @override
  String get noTasksBody =>
      'Füge Aufgaben mit eigener Fokuszeit\nund Pausen hinzu und leg los.';

  @override
  String get addFirstTask => 'Erste Aufgabe hinzufügen';

  @override
  String get focusFor => 'Fokus für';

  @override
  String get thenBreakFor => 'Dann Pause für';

  @override
  String get repeat => 'Wiederholen';

  @override
  String get startTimer => 'Timer starten';

  @override
  String focusAmount(String time) {
    return '$time Fokus';
  }

  @override
  String breakAmount(String time) {
    return '$time Pause';
  }

  @override
  String get modeQuestion => 'Wie möchtest du heute arbeiten?';

  @override
  String get quickTimerModeDescription =>
      'Dauer wählen und loslegen – ohne Einrichtung.';

  @override
  String get tasksModeDescription =>
      'Aufgaben mit eigener Fokuszeit und Pausen anlegen.';

  @override
  String startTasks(String tasks) {
    return '$tasks starten';
  }

  @override
  String sessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sitzungen',
      one: '1 Sitzung',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int days) {
    return '$days Tage in Folge';
  }

  @override
  String get onboardingFocusTitle => 'Fokus ohne Ablenkung';

  @override
  String get onboardingFocusBody =>
      'Timer stellen und in den Flow kommen. Keine Unterbrechungen, nur Arbeit.';

  @override
  String get onboardingTasksTitle => 'Aufgaben & feste Pausen';

  @override
  String get onboardingTasksBody =>
      'Erstelle eine Aufgabenliste mit eigenen Fokusblöcken und automatischen Pausen.';

  @override
  String get onboardingReadyTitle => 'Bereit loszulegen?';

  @override
  String get onboardingReadyBody =>
      'Deine Sitzungen bleiben auf deinem Gerät. Nichts wird erfasst oder geteilt.';

  @override
  String get stayOnTrack => 'Bleib dran';

  @override
  String get stayOnTrackBody =>
      'Lass dich benachrichtigen, wenn Fokus- oder Pausenzeit endet.';

  @override
  String get notNow => 'Nicht jetzt';

  @override
  String pageOf(int page, int total) {
    return 'Seite $page von $total';
  }

  @override
  String get getStarted => 'Los geht\'s';

  @override
  String get continueLabel => 'Weiter';

  @override
  String get privacyDataTitle => 'Datenspeicherung';

  @override
  String get privacyDataBody =>
      'Alle Daten bleiben auf deinem Gerät. Nichts wird an Server oder Dritte gesendet. Wenn du dein Handy mit Google oder iCloud sicherst, kann das Backup deine Flowdo-Daten enthalten.';

  @override
  String get privacyNotificationsTitle => 'Mitteilungen';

  @override
  String get privacyNotificationsBody =>
      'Mitteilungen dienen nur dazu, dich über das Ende eines Timers zu informieren. Es werden keine Daten dazu erfasst oder geteilt.';

  @override
  String get privacyAnalyticsTitle => 'Analyse';

  @override
  String get privacyAnalyticsBody =>
      'Keine – kein Tracking, keine Analyse, keine Absturzberichte.';

  @override
  String get privacyContactTitle => 'Kontakt';

  @override
  String privacyContactBody(String email, String url) {
    return 'Fragen oder Anliegen? Schreib an $email oder eröffne ein Issue unter $url.';
  }

  @override
  String get newTask => 'Neue Aufgabe';

  @override
  String get editTask => 'Aufgabe bearbeiten';

  @override
  String get deleteTask => 'Aufgabe löschen';

  @override
  String get taskTitleHint => 'Woran möchtest du arbeiten?';

  @override
  String get taskNoteHint => 'Notiz hinzufügen (optional)';

  @override
  String get saveChanges => 'Änderungen sichern';

  @override
  String get markDone => 'Als erledigt markieren';

  @override
  String get markNotDone => 'Als offen markieren';

  @override
  String get reorder => 'Neu anordnen';

  @override
  String get adjust => 'Anpassen';

  @override
  String get swipeToAdjust => 'Zum Anpassen nach oben oder unten wischen';

  @override
  String repeatTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n-mal wiederholen',
      one: 'Einmal wiederholen',
    );
    return '$_temp0';
  }

  @override
  String get repeatFewer => 'Weniger Wiederholungen';

  @override
  String get repeatMore => 'Mehr Wiederholungen';

  @override
  String get alertSessionDoneBody => 'Alles erledigt. Gute Arbeit!';

  @override
  String alertTaskDone(String title) {
    return '$title erledigt!';
  }

  @override
  String get alertTaskFallback => 'Aufgabe';

  @override
  String get alertBreakBody => 'Zeit für eine Pause.';

  @override
  String get alertNextTaskBody => 'Weiter zur nächsten Aufgabe.';

  @override
  String get alertBreakOver => 'Pause vorbei!';

  @override
  String get alertBackToWork => 'Zurück an die Arbeit!';

  @override
  String get language => 'Sprache';

  @override
  String get languageSameAsPhone => 'Wie auf dem Gerät';

  @override
  String get extras => 'Extras';

  @override
  String get extrasUnlocked => 'Freigeschaltet';

  @override
  String get extrasOnce => 'Einmal zahlen und behalten. Kein Abo.';

  @override
  String get extrasWidgetTitle => 'Widget für den Startbildschirm';

  @override
  String get extrasWidgetBody => 'Sieh die Restzeit, ohne die App zu öffnen.';

  @override
  String get extrasWidgetNeedsIos => 'Benötigt iOS 17 oder neuer.';

  @override
  String get extrasColoursTitle => 'Farbthemen';

  @override
  String get extrasColoursBody => 'Violett, Rosa und Blau, hell und dunkel.';

  @override
  String get extrasThanks => 'Extras sind freigeschaltet. Danke!';

  @override
  String unlockFor(String price) {
    return 'Freischalten für $price';
  }

  @override
  String get restorePurchase => 'Kauf wiederherstellen';

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String get storeUnavailable => 'Der Store ist gerade nicht erreichbar.';

  @override
  String get purchaseFailed =>
      'Das hat nicht geklappt. Bitte versuche es erneut.';

  @override
  String get purchasePending =>
      'Deine Zahlung wird noch bearbeitet. Danach werden die Extras freigeschaltet.';

  @override
  String get nothingToRestore =>
      'Kein früherer Kauf in diesem Store-Konto gefunden.';

  @override
  String get widgetLocked => 'In Flowdo freischalten';

  @override
  String get colour => 'Farbe';

  @override
  String get colourAmber => 'Bernstein';

  @override
  String get colourViolet => 'Violett';

  @override
  String get colourRose => 'Rosa';

  @override
  String get colourBlue => 'Blau';

  @override
  String get privacyPurchasesTitle => 'Käufe';

  @override
  String get privacyPurchasesBody =>
      'Apple oder Google wickelt die Zahlung für Extras ab. Flowdo fragt den Store auf deinem Telefon, ob du sie besitzt, und sieht deine Zahlungsdaten nie.';
}
