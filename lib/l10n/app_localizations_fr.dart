// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get back => 'Retour';

  @override
  String get settings => 'Réglages';

  @override
  String get allow => 'Autoriser';

  @override
  String get done => 'Terminé';

  @override
  String get quickTimer => 'Minuteur rapide';

  @override
  String get tasksAndBreaks => 'Tâches et pauses';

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
      other: '$n heures',
      one: '1 heure',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String spokenSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n secondes',
      one: '1 seconde',
    );
    return '$_temp0';
  }

  @override
  String taskCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tâches',
      one: '1 tâche',
    );
    return '$_temp0';
  }

  @override
  String get settingsModes => 'Modes';

  @override
  String get quickTimerSettingDescription =>
      'Un simple compte à rebours, sans liste de tâches.';

  @override
  String get tasksSettingDescription =>
      'Des blocs de concentration liés à une liste de tâches.';

  @override
  String get appearance => 'Apparence';

  @override
  String get theme => 'Thème';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeSystem => 'Système';

  @override
  String get sessionDefaults => 'Valeurs par défaut';

  @override
  String get focusTime => 'Concentration';

  @override
  String get breakAfter => 'Pause ensuite';

  @override
  String get countdownWarning => 'Alerte de fin';

  @override
  String get soundAndNotifications => 'Son et notifications';

  @override
  String get sounds => 'Sons';

  @override
  String get soundsDescription =>
      'Jouer un carillon à la fin de la concentration ou de la pause.';

  @override
  String get enableNotifications => 'Activer les notifications';

  @override
  String get notificationsDescription =>
      'Être alerté à la fin de la concentration ou de la pause.';

  @override
  String get notificationsBlocked =>
      'Les notifications sont bloquées — activez-les dans les Réglages du système.';

  @override
  String get about => 'À propos';

  @override
  String get sessionHistory => 'Historique des sessions';

  @override
  String get privacyPolicy => 'Confidentialité';

  @override
  String get aboutApp => 'App';

  @override
  String get version => 'Version';

  @override
  String get builtWith => 'Conçue avec';

  @override
  String get preciseTiming => 'Heure précise';

  @override
  String get preciseTimingBody =>
      'Les alertes peuvent arriver avec quelques minutes de retard. Autorisez les alarmes exactes pour être prévenu dès la fin du minuteur.';

  @override
  String get phaseFocus => 'Concentration';

  @override
  String get phaseBreak => 'Pause';

  @override
  String nextTask(String title) {
    return 'Ensuite : $title';
  }

  @override
  String get lastTask => 'La dernière, et c\'est fini';

  @override
  String get timeForBreak => 'C\'est l\'heure de la pause';

  @override
  String get markDoneEarly => 'Marquer comme terminée en avance';

  @override
  String get doneEarly => 'Terminé en avance';

  @override
  String taskProgress(int current, int total) {
    return 'Tâche $current sur $total';
  }

  @override
  String roundProgress(int current, int total, String task) {
    return 'Tour $current sur $total, $task';
  }

  @override
  String get timeUp => 'Temps écoulé';

  @override
  String timeRemaining(String time) {
    return '$time restantes';
  }

  @override
  String timeRemainingPaused(String time) {
    return '$time restantes, en pause';
  }

  @override
  String phaseTimer(String phase) {
    return 'Minuteur : $phase';
  }

  @override
  String get paused => 'En pause';

  @override
  String get skip => 'Passer';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Reprendre';

  @override
  String get stop => 'Arrêter';

  @override
  String get sessionComplete => 'Session terminée !';

  @override
  String roundsComplete(int rounds) {
    return '$rounds tours terminés.\nBeau travail !';
  }

  @override
  String roundsOfTasks(int rounds, int tasks) {
    return '$rounds tours de $tasks tâches.\nBeau travail !';
  }

  @override
  String tasksFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vous avez terminé $count tâches.',
      one: 'Vous avez terminé 1 tâche.',
    );
    return '$_temp0\nBeau travail !';
  }

  @override
  String timeFocused(String time) {
    return '$time de concentration';
  }

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get yesterday => 'Hier';

  @override
  String historyEntry(String time, String tasks) {
    return '$time · $tasks';
  }

  @override
  String get noSessions => 'Aucune session';

  @override
  String get noSessionsBody => 'Les sessions terminées apparaissent ici.';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get addTask => 'Ajouter une tâche';

  @override
  String tasksDone(int done, int total) {
    return '$done tâches sur $total terminées';
  }

  @override
  String get repeatList => 'Répéter la liste';

  @override
  String startSession(String tasks, String duration) {
    return 'Démarrer · $tasks · $duration';
  }

  @override
  String get noTasks => 'Aucune tâche';

  @override
  String get noTasksBody =>
      'Ajoutez des tâches avec leur durée\net leurs pauses, puis lancez-vous.';

  @override
  String get addFirstTask => 'Ajouter une première tâche';

  @override
  String get focusFor => 'Concentration pendant';

  @override
  String get thenBreakFor => 'Puis pause pendant';

  @override
  String get repeat => 'Répéter';

  @override
  String get startTimer => 'Démarrer';

  @override
  String focusAmount(String time) {
    return '$time de travail';
  }

  @override
  String breakAmount(String time) {
    return '$time de pause';
  }

  @override
  String get modeQuestion => 'Comment voulez-vous travailler aujourd\'hui ?';

  @override
  String get quickTimerModeDescription =>
      'Choisissez une durée et concentrez-vous, sans réglages.';

  @override
  String get tasksModeDescription =>
      'Ajoutez des tâches avec leur durée et leurs pauses.';

  @override
  String startTasks(String tasks) {
    return 'Démarrer · $tasks';
  }

  @override
  String sessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions',
      one: '1 session',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int days) {
    return '$days jours d\'affilée';
  }

  @override
  String get onboardingFocusTitle => 'Concentré, sans distraction';

  @override
  String get onboardingFocusBody =>
      'Réglez le minuteur et entrez dans le flow. Pas d\'interruptions, juste le travail.';

  @override
  String get onboardingTasksTitle => 'Tâches et pauses minutées';

  @override
  String get onboardingTasksBody =>
      'Créez une liste de tâches avec vos blocs de concentration et des pauses automatiques.';

  @override
  String get onboardingReadyTitle => 'Prêt à vous lancer ?';

  @override
  String get onboardingReadyBody =>
      'Vos sessions restent sur votre appareil. Rien n\'est suivi ni partagé.';

  @override
  String get stayOnTrack => 'Gardez le cap';

  @override
  String get stayOnTrackBody =>
      'Soyez prévenu à la fin de la concentration ou de la pause.';

  @override
  String get notNow => 'Plus tard';

  @override
  String pageOf(int page, int total) {
    return 'Page $page sur $total';
  }

  @override
  String get getStarted => 'Commencer';

  @override
  String get continueLabel => 'Continuer';

  @override
  String get privacyDataTitle => 'Stockage des données';

  @override
  String get privacyDataBody =>
      'Toutes les données restent sur votre appareil. Rien n\'est envoyé à un serveur ni à des tiers. Si vous sauvegardez votre téléphone avec Google ou iCloud, cette sauvegarde peut inclure vos données Flowdo.';

  @override
  String get privacyNotificationsTitle => 'Notifications';

  @override
  String get privacyNotificationsBody =>
      'Les notifications servent uniquement à signaler la fin des minuteurs. Aucune donnée n\'est collectée ni partagée.';

  @override
  String get privacyAnalyticsTitle => 'Statistiques';

  @override
  String get privacyAnalyticsBody =>
      'Aucune — pas de suivi, pas de statistiques, pas de rapports de plantage.';

  @override
  String get privacyContactTitle => 'Contact';

  @override
  String privacyContactBody(String email, String url) {
    return 'Des questions ? Écrivez à $email ou ouvrez un ticket sur $url.';
  }

  @override
  String get newTask => 'Nouvelle tâche';

  @override
  String get editTask => 'Modifier la tâche';

  @override
  String get deleteTask => 'Supprimer la tâche';

  @override
  String get taskTitleHint => 'Sur quoi voulez-vous travailler ?';

  @override
  String get taskNoteHint => 'Ajouter une note (facultatif)';

  @override
  String get saveChanges => 'Enregistrer';

  @override
  String get markDone => 'Marquer comme terminée';

  @override
  String get markNotDone => 'Marquer comme non terminée';

  @override
  String get reorder => 'Réorganiser';

  @override
  String get adjust => 'Ajuster';

  @override
  String get swipeToAdjust => 'Balayez vers le haut ou le bas pour ajuster';

  @override
  String repeatTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Répéter $n fois',
      one: 'Répéter une fois',
    );
    return '$_temp0';
  }

  @override
  String get repeatFewer => 'Moins de répétitions';

  @override
  String get repeatMore => 'Plus de répétitions';

  @override
  String get alertSessionDoneBody => 'Tout est fait. Beau travail !';

  @override
  String alertTaskDone(String title) {
    return '$title : terminé !';
  }

  @override
  String get alertTaskFallback => 'Tâche';

  @override
  String get alertBreakBody => 'C\'est l\'heure de la pause.';

  @override
  String get alertNextTaskBody => 'Passage à la tâche suivante.';

  @override
  String get alertBreakOver => 'Fin de la pause !';

  @override
  String get alertBackToWork => 'Au travail !';

  @override
  String get language => 'Langue';

  @override
  String get languageSameAsPhone => 'Comme le téléphone';

  @override
  String get extras => 'Extras';

  @override
  String get extrasUnlocked => 'Débloqué';

  @override
  String get extrasOnce => 'Payez une fois, gardez-les. Sans abonnement.';

  @override
  String get extrasWidgetTitle => 'Widget d\'écran d\'accueil';

  @override
  String get extrasWidgetBody => 'Voyez le temps restant sans ouvrir l\'app.';

  @override
  String get extrasWidgetNeedsIos => 'Nécessite iOS 17 ou version ultérieure.';

  @override
  String get extrasColoursTitle => 'Thèmes de couleur';

  @override
  String get extrasColoursBody =>
      'Violet, rose et bleu, en clair et en sombre.';

  @override
  String get extrasThanks => 'Les extras sont débloqués. Merci !';

  @override
  String unlockFor(String price) {
    return 'Débloquer pour $price';
  }

  @override
  String get restorePurchase => 'Restaurer l\'achat';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get storeUnavailable => 'La boutique est injoignable pour le moment.';

  @override
  String get purchaseFailed => 'Cela n\'a pas fonctionné. Veuillez réessayer.';

  @override
  String get purchasePending =>
      'Paiement en attente de confirmation. Les extras se débloqueront juste après.';

  @override
  String get nothingToRestore => 'Aucun achat antérieur trouvé sur ce compte.';

  @override
  String get widgetLocked => 'Débloquer dans Flowdo';

  @override
  String get colour => 'Couleur';

  @override
  String get colourAmber => 'Ambre';

  @override
  String get colourViolet => 'Violet';

  @override
  String get colourRose => 'Rose';

  @override
  String get colourBlue => 'Bleu';

  @override
  String get privacyPurchasesTitle => 'Achats';

  @override
  String get privacyPurchasesBody =>
      'Apple ou Google gère le paiement des extras. Flowdo demande à la boutique de votre téléphone si vous les possédez et ne voit jamais vos données de paiement.';
}
