// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get back => 'Back';

  @override
  String get settings => 'Settings';

  @override
  String get allow => 'Allow';

  @override
  String get done => 'Done';

  @override
  String get quickTimer => 'Quick timer';

  @override
  String get tasksAndBreaks => 'Tasks & breaks';

  @override
  String durHoursMinutes(int h, int m) {
    return '${h}h ${m}m';
  }

  @override
  String durHours(int h) {
    return '${h}h';
  }

  @override
  String durMinutesSeconds(int m, int s) {
    return '${m}m ${s}s';
  }

  @override
  String durMinutes(int m) {
    return '${m}m';
  }

  @override
  String durSeconds(int s) {
    return '${s}s';
  }

  @override
  String get unitHours => 'h';

  @override
  String get unitMinutes => 'm';

  @override
  String get unitSeconds => 's';

  @override
  String spokenHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hours',
      one: '1 hour',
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
      other: '$n seconds',
      one: '1 second',
    );
    return '$_temp0';
  }

  @override
  String taskCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasks',
      one: '1 task',
    );
    return '$_temp0';
  }

  @override
  String get settingsModes => 'Modes';

  @override
  String get quickTimerSettingDescription =>
      'Simple countdown with no task list.';

  @override
  String get tasksSettingDescription => 'Focus blocks linked to a task list.';

  @override
  String get appearance => 'Appearance';

  @override
  String get theme => 'Theme';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System';

  @override
  String get sessionDefaults => 'Session defaults';

  @override
  String get focusTime => 'Focus time';

  @override
  String get breakAfter => 'Break after';

  @override
  String get countdownWarning => 'Countdown warning';

  @override
  String get soundAndNotifications => 'Sound & notifications';

  @override
  String get sounds => 'Sounds';

  @override
  String get soundsDescription => 'Play a chime when focus or break ends.';

  @override
  String get enableNotifications => 'Enable notifications';

  @override
  String get notificationsDescription =>
      'Get alerted when focus or break time ends.';

  @override
  String get notificationsBlocked =>
      'Notifications are blocked — enable them in System Settings.';

  @override
  String get about => 'About';

  @override
  String get sessionHistory => 'Session history';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get aboutApp => 'App';

  @override
  String get version => 'Version';

  @override
  String get builtWith => 'Built with';

  @override
  String get preciseTiming => 'Precise timing';

  @override
  String get preciseTimingBody =>
      'Alerts may arrive a few minutes late. Allow exact alarms to be told the moment your timer ends.';

  @override
  String get phaseFocus => 'Focus';

  @override
  String get phaseBreak => 'Break';

  @override
  String nextTask(String title) {
    return 'Next: $title';
  }

  @override
  String get lastTask => 'Last one, then you are done';

  @override
  String get timeForBreak => 'Time for a break';

  @override
  String get markDoneEarly => 'Mark done early';

  @override
  String get doneEarly => 'Done early';

  @override
  String taskProgress(int current, int total) {
    return 'Task $current of $total';
  }

  @override
  String roundProgress(int current, int total, String task) {
    return 'Round $current of $total, $task';
  }

  @override
  String get timeUp => 'Time up';

  @override
  String timeRemaining(String time) {
    return '$time remaining';
  }

  @override
  String timeRemainingPaused(String time) {
    return '$time remaining, paused';
  }

  @override
  String phaseTimer(String phase) {
    return '$phase timer';
  }

  @override
  String get paused => 'Paused';

  @override
  String get skip => 'Skip';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Resume';

  @override
  String get stop => 'Stop';

  @override
  String get sessionComplete => 'Session complete!';

  @override
  String roundsComplete(int rounds) {
    return '$rounds rounds complete.\nGreat work!';
  }

  @override
  String roundsOfTasks(int rounds, int tasks) {
    return '$rounds rounds, $tasks tasks each.\nGreat work!';
  }

  @override
  String tasksFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You finished $count tasks.',
      one: 'You finished 1 task.',
    );
    return '$_temp0\nGreat work!';
  }

  @override
  String timeFocused(String time) {
    return '$time focused';
  }

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String historyEntry(String time, String tasks) {
    return '$time · $tasks';
  }

  @override
  String get noSessions => 'No sessions yet';

  @override
  String get noSessionsBody => 'Finished sessions show up here.';

  @override
  String get reset => 'Reset';

  @override
  String get addTask => 'Add task';

  @override
  String tasksDone(int done, int total) {
    return '$done of $total tasks done';
  }

  @override
  String get repeatList => 'Repeat list';

  @override
  String startSession(String tasks, String duration) {
    return 'Start session · $tasks · $duration';
  }

  @override
  String get noTasks => 'No tasks yet';

  @override
  String get noTasksBody =>
      'Add tasks with custom focus time\nand breaks, then start your flow.';

  @override
  String get addFirstTask => 'Add first task';

  @override
  String get focusFor => 'Focus for';

  @override
  String get thenBreakFor => 'Then break for';

  @override
  String get repeat => 'Repeat';

  @override
  String get startTimer => 'Start timer';

  @override
  String focusAmount(String time) {
    return '$time focus';
  }

  @override
  String breakAmount(String time) {
    return '$time break';
  }

  @override
  String get modeQuestion => 'How do you want to work today?';

  @override
  String get quickTimerModeDescription =>
      'Set a duration and start focusing — no setup needed.';

  @override
  String get tasksModeDescription =>
      'Add tasks with custom focus time and breaks.';

  @override
  String startTasks(String tasks) {
    return 'Start $tasks';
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
    return '${days}d streak';
  }

  @override
  String get onboardingFocusTitle => 'Focus without distraction';

  @override
  String get onboardingFocusBody =>
      'Set your timer and get into flow. No interruptions, just work.';

  @override
  String get onboardingTasksTitle => 'Tasks & timed breaks';

  @override
  String get onboardingTasksBody =>
      'Build a task list with custom focus blocks and automatic breaks.';

  @override
  String get onboardingReadyTitle => 'Ready to flow?';

  @override
  String get onboardingReadyBody =>
      'Your sessions stay on your device. Nothing is tracked or shared.';

  @override
  String get stayOnTrack => 'Stay on track';

  @override
  String get stayOnTrackBody =>
      'Get notified when your focus or break time ends.';

  @override
  String get notNow => 'Not now';

  @override
  String pageOf(int page, int total) {
    return 'Page $page of $total';
  }

  @override
  String get getStarted => 'Get started';

  @override
  String get continueLabel => 'Continue';

  @override
  String get privacyDataTitle => 'Data storage';

  @override
  String get privacyDataBody =>
      'All data stays on your device. Nothing is sent to any server or third party. If you back up your phone with Google or iCloud, that backup may include your Flowdo data.';

  @override
  String get privacyNotificationsTitle => 'Notifications';

  @override
  String get privacyNotificationsBody =>
      'Notifications are used only to alert you when timers end. No notification data is collected or shared.';

  @override
  String get privacyAnalyticsTitle => 'Analytics';

  @override
  String get privacyAnalyticsBody =>
      'None — no tracking, no analytics, no crash reporting.';

  @override
  String get privacyContactTitle => 'Contact';

  @override
  String privacyContactBody(String email, String url) {
    return 'Questions or concerns? Email $email, or open an issue at $url.';
  }

  @override
  String get newTask => 'New task';

  @override
  String get editTask => 'Edit task';

  @override
  String get deleteTask => 'Delete task';

  @override
  String get taskTitleHint => 'What do you want to work on?';

  @override
  String get taskNoteHint => 'Add a note (optional)';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get markDone => 'Mark done';

  @override
  String get markNotDone => 'Mark not done';

  @override
  String get reorder => 'Reorder';

  @override
  String get adjust => 'Adjust';

  @override
  String get swipeToAdjust => 'Swipe up or down to adjust';

  @override
  String repeatTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Repeat $n times',
      one: 'Repeat once',
    );
    return '$_temp0';
  }

  @override
  String get repeatFewer => 'Repeat fewer times';

  @override
  String get repeatMore => 'Repeat more times';

  @override
  String get alertSessionDoneBody => 'All done. Great work!';

  @override
  String alertTaskDone(String title) {
    return '$title done!';
  }

  @override
  String get alertTaskFallback => 'Task';

  @override
  String get alertBreakBody => 'Time for a break.';

  @override
  String get alertNextTaskBody => 'Moving to next task.';

  @override
  String get alertBreakOver => 'Break over!';

  @override
  String get alertBackToWork => 'Back to work!';

  @override
  String get language => 'Language';

  @override
  String get languageSameAsPhone => 'Same as phone';

  @override
  String get extras => 'Extras';

  @override
  String get extrasUnlocked => 'Unlocked';

  @override
  String get extrasOnce => 'Pay once and keep them. No subscription.';

  @override
  String get extrasWidgetTitle => 'Home screen widget';

  @override
  String get extrasWidgetBody => 'See the time left without opening the app.';

  @override
  String get extrasWidgetNeedsIos => 'Needs iOS 17 or newer.';

  @override
  String get extrasColoursTitle => 'Colour themes';

  @override
  String get extrasColoursBody => 'Violet, rose and blue, in light and dark.';

  @override
  String get extrasThanks => 'Extras are unlocked. Thank you!';

  @override
  String unlockFor(String price) {
    return 'Unlock for $price';
  }

  @override
  String get restorePurchase => 'Restore purchase';

  @override
  String get tryAgain => 'Try again';

  @override
  String get storeUnavailable => 'The store can\'t be reached right now.';

  @override
  String get purchaseFailed => 'That didn\'t work. Please try again.';

  @override
  String get purchasePending =>
      'Waiting for your payment to go through. Extras unlock right after.';

  @override
  String get nothingToRestore =>
      'No earlier purchase found on this store account.';

  @override
  String get widgetLocked => 'Unlock in Flowdo';

  @override
  String get colour => 'Colour';

  @override
  String get colourAmber => 'Amber';

  @override
  String get colourViolet => 'Violet';

  @override
  String get colourRose => 'Rose';

  @override
  String get colourBlue => 'Blue';

  @override
  String get privacyPurchasesTitle => 'Purchases';

  @override
  String get privacyPurchasesBody =>
      'Apple or Google handles the payment for Extras. Flowdo asks the store on your phone whether you own them, and never sees your payment details.';
}
