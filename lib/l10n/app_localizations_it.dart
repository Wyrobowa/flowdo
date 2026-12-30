// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get back => 'Indietro';

  @override
  String get settings => 'Impostazioni';

  @override
  String get allow => 'Consenti';

  @override
  String get done => 'Fine';

  @override
  String get quickTimer => 'Timer rapido';

  @override
  String get tasksAndBreaks => 'Attività e pause';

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
      other: '$n ore',
      one: '1 ora',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n minuti',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String spokenSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n secondi',
      one: '1 secondo',
    );
    return '$_temp0';
  }

  @override
  String taskCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attività',
      one: '1 attività',
    );
    return '$_temp0';
  }

  @override
  String get settingsModes => 'Modalità';

  @override
  String get quickTimerSettingDescription =>
      'Semplice conto alla rovescia, senza elenco di attività.';

  @override
  String get tasksSettingDescription =>
      'Blocchi di concentrazione legati a un elenco di attività.';

  @override
  String get appearance => 'Aspetto';

  @override
  String get theme => 'Tema';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get sessionDefaults => 'Valori predefiniti';

  @override
  String get focusTime => 'Concentrazione';

  @override
  String get breakAfter => 'Pausa dopo';

  @override
  String get countdownWarning => 'Avviso finale';

  @override
  String get soundAndNotifications => 'Suoni e notifiche';

  @override
  String get sounds => 'Suoni';

  @override
  String get soundsDescription =>
      'Riproduci un suono alla fine della concentrazione o della pausa.';

  @override
  String get enableNotifications => 'Attiva notifiche';

  @override
  String get notificationsDescription =>
      'Ricevi un avviso alla fine della concentrazione o della pausa.';

  @override
  String get lockedCountdown => 'Conto alla rovescia a telefono bloccato';

  @override
  String get lockedCountdownDescription =>
      'Riproduci gli ultimi secondi anche in background o a telefono bloccato. Ogni volta appare un breve messaggio.';

  @override
  String get notificationsBlocked =>
      'Le notifiche sono bloccate: attivale nelle Impostazioni di sistema.';

  @override
  String get about => 'Informazioni';

  @override
  String get sessionHistory => 'Cronologia sessioni';

  @override
  String get privacyPolicy => 'Privacy';

  @override
  String get aboutApp => 'App';

  @override
  String get version => 'Versione';

  @override
  String get builtWith => 'Realizzata con';

  @override
  String get preciseTiming => 'Orario preciso';

  @override
  String get preciseTimingBody =>
      'Gli avvisi potrebbero arrivare con qualche minuto di ritardo. Consenti le sveglie esatte per saperlo appena il timer finisce.';

  @override
  String get phaseFocus => 'Concentrazione';

  @override
  String get phaseBreak => 'Pausa';

  @override
  String nextTask(String title) {
    return 'Prossima: $title';
  }

  @override
  String get lastTask => 'L\'ultima, poi hai finito';

  @override
  String get timeForBreak => 'È ora di una pausa';

  @override
  String get markDoneEarly => 'Segna come completata in anticipo';

  @override
  String get doneEarly => 'Fatto in anticipo';

  @override
  String taskProgress(int current, int total) {
    return 'Attività $current di $total';
  }

  @override
  String roundProgress(int current, int total, String task) {
    return 'Giro $current di $total, $task';
  }

  @override
  String get timeUp => 'Tempo scaduto';

  @override
  String timeRemaining(String time) {
    return 'Mancano $time';
  }

  @override
  String timeRemainingPaused(String time) {
    return 'Mancano $time, in pausa';
  }

  @override
  String phaseTimer(String phase) {
    return 'Timer: $phase';
  }

  @override
  String get paused => 'In pausa';

  @override
  String get skip => 'Salta';

  @override
  String get pause => 'Pausa';

  @override
  String get resume => 'Riprendi';

  @override
  String get stop => 'Ferma';

  @override
  String get sessionComplete => 'Sessione completata!';

  @override
  String roundsComplete(int rounds) {
    return '$rounds giri completati.\nOttimo lavoro!';
  }

  @override
  String roundsOfTasks(int rounds, int tasks) {
    return '$rounds giri da $tasks attività.\nOttimo lavoro!';
  }

  @override
  String tasksFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hai completato $count attività.',
      one: 'Hai completato 1 attività.',
    );
    return '$_temp0\nOttimo lavoro!';
  }

  @override
  String timeFocused(String time) {
    return '$time di concentrazione';
  }

  @override
  String get today => 'Oggi';

  @override
  String get yesterday => 'Ieri';

  @override
  String historyEntry(String time, String tasks) {
    return '$time · $tasks';
  }

  @override
  String get noSessions => 'Ancora nessuna sessione';

  @override
  String get noSessionsBody => 'Le sessioni completate compaiono qui.';

  @override
  String get reset => 'Reimposta';

  @override
  String get addTask => 'Aggiungi attività';

  @override
  String tasksDone(int done, int total) {
    return '$done di $total attività completate';
  }

  @override
  String get repeatList => 'Ripeti elenco';

  @override
  String startSession(String tasks, String duration) {
    return 'Avvia · $tasks · $duration';
  }

  @override
  String get noTasks => 'Ancora nessuna attività';

  @override
  String get noTasksBody =>
      'Aggiungi attività con tempi di concentrazione\ne pause, poi entra nel flusso.';

  @override
  String get addFirstTask => 'Aggiungi la prima attività';

  @override
  String get focusFor => 'Concentrazione per';

  @override
  String get thenBreakFor => 'Poi pausa di';

  @override
  String get repeat => 'Ripeti';

  @override
  String get startTimer => 'Avvia timer';

  @override
  String focusAmount(String time) {
    return '$time di lavoro';
  }

  @override
  String breakAmount(String time) {
    return '$time di pausa';
  }

  @override
  String get modeQuestion => 'Come vuoi lavorare oggi?';

  @override
  String get quickTimerModeDescription =>
      'Scegli una durata e concentrati, senza impostazioni.';

  @override
  String get tasksModeDescription =>
      'Aggiungi attività con tempi di concentrazione e pause.';

  @override
  String startTasks(String tasks) {
    return 'Avvia · $tasks';
  }

  @override
  String sessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessioni',
      one: '1 sessione',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int days) {
    return '$days giorni di fila';
  }

  @override
  String get onboardingFocusTitle => 'Concentrazione senza distrazioni';

  @override
  String get onboardingFocusBody =>
      'Imposta il timer ed entra nel flusso. Niente interruzioni, solo lavoro.';

  @override
  String get onboardingTasksTitle => 'Attività e pause';

  @override
  String get onboardingTasksBody =>
      'Crea un elenco di attività con blocchi di concentrazione e pause automatiche.';

  @override
  String get onboardingReadyTitle => 'Pronto a iniziare?';

  @override
  String get onboardingReadyBody =>
      'Le tue sessioni restano sul dispositivo. Niente viene tracciato o condiviso.';

  @override
  String get stayOnTrack => 'Resta in carreggiata';

  @override
  String get stayOnTrackBody =>
      'Ricevi un avviso alla fine della concentrazione o della pausa.';

  @override
  String get notNow => 'Non ora';

  @override
  String pageOf(int page, int total) {
    return 'Pagina $page di $total';
  }

  @override
  String get getStarted => 'Inizia';

  @override
  String get continueLabel => 'Continua';

  @override
  String get privacyDataTitle => 'Archiviazione dei dati';

  @override
  String get privacyDataBody =>
      'Tutti i dati restano sul tuo dispositivo. Nulla viene inviato a server o a terzi. Se esegui il backup del telefono con Google o iCloud, può includere i tuoi dati di Flowdo.';

  @override
  String get privacyNotificationsTitle => 'Notifiche';

  @override
  String get privacyNotificationsBody =>
      'Le notifiche servono solo ad avvisarti quando un timer finisce. Nessun dato viene raccolto o condiviso.';

  @override
  String get privacyAnalyticsTitle => 'Analisi';

  @override
  String get privacyAnalyticsBody =>
      'Nessuna: niente tracciamento, analisi o report sugli arresti anomali.';

  @override
  String get privacyContactTitle => 'Contatti';

  @override
  String privacyContactBody(String email, String url) {
    return 'Domande o dubbi? Scrivi a $email o apri una segnalazione su $url.';
  }

  @override
  String get newTask => 'Nuova attività';

  @override
  String get editTask => 'Modifica attività';

  @override
  String get deleteTask => 'Elimina attività';

  @override
  String get taskTitleHint => 'Su cosa vuoi lavorare?';

  @override
  String get taskNoteHint => 'Aggiungi una nota (facoltativa)';

  @override
  String get saveChanges => 'Salva modifiche';

  @override
  String get markDone => 'Segna come completata';

  @override
  String get markNotDone => 'Segna come da fare';

  @override
  String get reorder => 'Riordina';

  @override
  String get adjust => 'Regola';

  @override
  String get swipeToAdjust => 'Scorri su o giù per regolare';

  @override
  String repeatTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ripeti $n volte',
      one: 'Ripeti una volta',
    );
    return '$_temp0';
  }

  @override
  String get repeatFewer => 'Meno ripetizioni';

  @override
  String get repeatMore => 'Più ripetizioni';

  @override
  String get alertSessionDoneBody => 'Tutto fatto. Ottimo lavoro!';

  @override
  String alertTaskDone(String title) {
    return '$title: fatto!';
  }

  @override
  String get alertTaskFallback => 'Attività';

  @override
  String get alertBreakBody => 'È ora di una pausa.';

  @override
  String get alertNextTaskBody => 'Passiamo all\'attività successiva.';

  @override
  String get alertBreakOver => 'Pausa finita!';

  @override
  String get alertBackToWork => 'Torniamo al lavoro!';

  @override
  String alertSecondsLeft(int n) {
    return 'Mancano $n secondi';
  }

  @override
  String get language => 'Lingua';

  @override
  String get languageSameAsPhone => 'Come il telefono';
}
