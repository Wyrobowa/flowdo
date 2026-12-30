import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('zh'),
  ];

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @allow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get allow;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @quickTimer.
  ///
  /// In en, this message translates to:
  /// **'Quick timer'**
  String get quickTimer;

  /// No description provided for @tasksAndBreaks.
  ///
  /// In en, this message translates to:
  /// **'Tasks & breaks'**
  String get tasksAndBreaks;

  /// Compact duration, e.g. 1h 40m
  ///
  /// In en, this message translates to:
  /// **'{h}h {m}m'**
  String durHoursMinutes(int h, int m);

  /// No description provided for @durHours.
  ///
  /// In en, this message translates to:
  /// **'{h}h'**
  String durHours(int h);

  /// No description provided for @durMinutesSeconds.
  ///
  /// In en, this message translates to:
  /// **'{m}m {s}s'**
  String durMinutesSeconds(int m, int s);

  /// No description provided for @durMinutes.
  ///
  /// In en, this message translates to:
  /// **'{m}m'**
  String durMinutes(int m);

  /// No description provided for @durSeconds.
  ///
  /// In en, this message translates to:
  /// **'{s}s'**
  String durSeconds(int s);

  /// Short unit shown on the hours tile of the time picker
  ///
  /// In en, this message translates to:
  /// **'h'**
  String get unitHours;

  /// No description provided for @unitMinutes.
  ///
  /// In en, this message translates to:
  /// **'m'**
  String get unitMinutes;

  /// No description provided for @unitSeconds.
  ///
  /// In en, this message translates to:
  /// **'s'**
  String get unitSeconds;

  /// Read by the screen reader
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 hour} other{{n} hours}}'**
  String spokenHours(int n);

  /// No description provided for @spokenMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 minute} other{{n} minutes}}'**
  String spokenMinutes(int n);

  /// No description provided for @spokenSeconds.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 second} other{{n} seconds}}'**
  String spokenSeconds(int n);

  /// No description provided for @taskCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 task} other{{count} tasks}}'**
  String taskCount(int count);

  /// No description provided for @settingsModes.
  ///
  /// In en, this message translates to:
  /// **'Modes'**
  String get settingsModes;

  /// No description provided for @quickTimerSettingDescription.
  ///
  /// In en, this message translates to:
  /// **'Simple countdown with no task list.'**
  String get quickTimerSettingDescription;

  /// No description provided for @tasksSettingDescription.
  ///
  /// In en, this message translates to:
  /// **'Focus blocks linked to a task list.'**
  String get tasksSettingDescription;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @sessionDefaults.
  ///
  /// In en, this message translates to:
  /// **'Session defaults'**
  String get sessionDefaults;

  /// No description provided for @focusTime.
  ///
  /// In en, this message translates to:
  /// **'Focus time'**
  String get focusTime;

  /// No description provided for @breakAfter.
  ///
  /// In en, this message translates to:
  /// **'Break after'**
  String get breakAfter;

  /// No description provided for @countdownWarning.
  ///
  /// In en, this message translates to:
  /// **'Countdown warning'**
  String get countdownWarning;

  /// No description provided for @soundAndNotifications.
  ///
  /// In en, this message translates to:
  /// **'Sound & notifications'**
  String get soundAndNotifications;

  /// No description provided for @sounds.
  ///
  /// In en, this message translates to:
  /// **'Sounds'**
  String get sounds;

  /// No description provided for @soundsDescription.
  ///
  /// In en, this message translates to:
  /// **'Play a chime when focus or break ends.'**
  String get soundsDescription;

  /// No description provided for @enableNotifications.
  ///
  /// In en, this message translates to:
  /// **'Enable notifications'**
  String get enableNotifications;

  /// No description provided for @notificationsDescription.
  ///
  /// In en, this message translates to:
  /// **'Get alerted when focus or break time ends.'**
  String get notificationsDescription;

  /// No description provided for @notificationsBlocked.
  ///
  /// In en, this message translates to:
  /// **'Notifications are blocked — enable them in System Settings.'**
  String get notificationsBlocked;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @sessionHistory.
  ///
  /// In en, this message translates to:
  /// **'Session history'**
  String get sessionHistory;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @aboutApp.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get aboutApp;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @builtWith.
  ///
  /// In en, this message translates to:
  /// **'Built with'**
  String get builtWith;

  /// No description provided for @preciseTiming.
  ///
  /// In en, this message translates to:
  /// **'Precise timing'**
  String get preciseTiming;

  /// No description provided for @preciseTimingBody.
  ///
  /// In en, this message translates to:
  /// **'Alerts may arrive a few minutes late. Allow exact alarms to be told the moment your timer ends.'**
  String get preciseTimingBody;

  /// No description provided for @phaseFocus.
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get phaseFocus;

  /// No description provided for @phaseBreak.
  ///
  /// In en, this message translates to:
  /// **'Break'**
  String get phaseBreak;

  /// No description provided for @nextTask.
  ///
  /// In en, this message translates to:
  /// **'Next: {title}'**
  String nextTask(String title);

  /// No description provided for @lastTask.
  ///
  /// In en, this message translates to:
  /// **'Last one, then you are done'**
  String get lastTask;

  /// No description provided for @timeForBreak.
  ///
  /// In en, this message translates to:
  /// **'Time for a break'**
  String get timeForBreak;

  /// No description provided for @markDoneEarly.
  ///
  /// In en, this message translates to:
  /// **'Mark done early'**
  String get markDoneEarly;

  /// No description provided for @doneEarly.
  ///
  /// In en, this message translates to:
  /// **'Done early'**
  String get doneEarly;

  /// No description provided for @taskProgress.
  ///
  /// In en, this message translates to:
  /// **'Task {current} of {total}'**
  String taskProgress(int current, int total);

  /// No description provided for @roundProgress.
  ///
  /// In en, this message translates to:
  /// **'Round {current} of {total}, {task}'**
  String roundProgress(int current, int total, String task);

  /// No description provided for @timeUp.
  ///
  /// In en, this message translates to:
  /// **'Time up'**
  String get timeUp;

  /// No description provided for @timeRemaining.
  ///
  /// In en, this message translates to:
  /// **'{time} remaining'**
  String timeRemaining(String time);

  /// No description provided for @timeRemainingPaused.
  ///
  /// In en, this message translates to:
  /// **'{time} remaining, paused'**
  String timeRemainingPaused(String time);

  /// No description provided for @phaseTimer.
  ///
  /// In en, this message translates to:
  /// **'{phase} timer'**
  String phaseTimer(String phase);

  /// No description provided for @paused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get paused;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @sessionComplete.
  ///
  /// In en, this message translates to:
  /// **'Session complete!'**
  String get sessionComplete;

  /// No description provided for @roundsComplete.
  ///
  /// In en, this message translates to:
  /// **'{rounds} rounds complete.\nGreat work!'**
  String roundsComplete(int rounds);

  /// No description provided for @roundsOfTasks.
  ///
  /// In en, this message translates to:
  /// **'{rounds} rounds, {tasks} tasks each.\nGreat work!'**
  String roundsOfTasks(int rounds, int tasks);

  /// No description provided for @tasksFinished.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You finished 1 task.} other{You finished {count} tasks.}}\nGreat work!'**
  String tasksFinished(int count);

  /// No description provided for @timeFocused.
  ///
  /// In en, this message translates to:
  /// **'{time} focused'**
  String timeFocused(String time);

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// Time of day, then a task count
  ///
  /// In en, this message translates to:
  /// **'{time} · {tasks}'**
  String historyEntry(String time, String tasks);

  /// No description provided for @noSessions.
  ///
  /// In en, this message translates to:
  /// **'No sessions yet'**
  String get noSessions;

  /// No description provided for @noSessionsBody.
  ///
  /// In en, this message translates to:
  /// **'Finished sessions show up here.'**
  String get noSessionsBody;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @addTask.
  ///
  /// In en, this message translates to:
  /// **'Add task'**
  String get addTask;

  /// No description provided for @tasksDone.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} tasks done'**
  String tasksDone(int done, int total);

  /// No description provided for @repeatList.
  ///
  /// In en, this message translates to:
  /// **'Repeat list'**
  String get repeatList;

  /// No description provided for @startSession.
  ///
  /// In en, this message translates to:
  /// **'Start session · {tasks} · {duration}'**
  String startSession(String tasks, String duration);

  /// No description provided for @noTasks.
  ///
  /// In en, this message translates to:
  /// **'No tasks yet'**
  String get noTasks;

  /// No description provided for @noTasksBody.
  ///
  /// In en, this message translates to:
  /// **'Add tasks with custom focus time\nand breaks, then start your flow.'**
  String get noTasksBody;

  /// No description provided for @addFirstTask.
  ///
  /// In en, this message translates to:
  /// **'Add first task'**
  String get addFirstTask;

  /// No description provided for @focusFor.
  ///
  /// In en, this message translates to:
  /// **'Focus for'**
  String get focusFor;

  /// No description provided for @thenBreakFor.
  ///
  /// In en, this message translates to:
  /// **'Then break for'**
  String get thenBreakFor;

  /// No description provided for @repeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get repeat;

  /// No description provided for @startTimer.
  ///
  /// In en, this message translates to:
  /// **'Start timer'**
  String get startTimer;

  /// No description provided for @focusAmount.
  ///
  /// In en, this message translates to:
  /// **'{time} focus'**
  String focusAmount(String time);

  /// No description provided for @breakAmount.
  ///
  /// In en, this message translates to:
  /// **'{time} break'**
  String breakAmount(String time);

  /// No description provided for @modeQuestion.
  ///
  /// In en, this message translates to:
  /// **'How do you want to work today?'**
  String get modeQuestion;

  /// No description provided for @quickTimerModeDescription.
  ///
  /// In en, this message translates to:
  /// **'Set a duration and start focusing — no setup needed.'**
  String get quickTimerModeDescription;

  /// No description provided for @tasksModeDescription.
  ///
  /// In en, this message translates to:
  /// **'Add tasks with custom focus time and breaks.'**
  String get tasksModeDescription;

  /// No description provided for @startTasks.
  ///
  /// In en, this message translates to:
  /// **'Start {tasks}'**
  String startTasks(String tasks);

  /// No description provided for @sessionCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 session} other{{count} sessions}}'**
  String sessionCount(int count);

  /// Days in a row with a finished session
  ///
  /// In en, this message translates to:
  /// **'{days}d streak'**
  String streakDays(int days);

  /// No description provided for @onboardingFocusTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus without distraction'**
  String get onboardingFocusTitle;

  /// No description provided for @onboardingFocusBody.
  ///
  /// In en, this message translates to:
  /// **'Set your timer and get into flow. No interruptions, just work.'**
  String get onboardingFocusBody;

  /// No description provided for @onboardingTasksTitle.
  ///
  /// In en, this message translates to:
  /// **'Tasks & timed breaks'**
  String get onboardingTasksTitle;

  /// No description provided for @onboardingTasksBody.
  ///
  /// In en, this message translates to:
  /// **'Build a task list with custom focus blocks and automatic breaks.'**
  String get onboardingTasksBody;

  /// No description provided for @onboardingReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Ready to flow?'**
  String get onboardingReadyTitle;

  /// No description provided for @onboardingReadyBody.
  ///
  /// In en, this message translates to:
  /// **'Your sessions stay on your device. Nothing is tracked or shared.'**
  String get onboardingReadyBody;

  /// No description provided for @stayOnTrack.
  ///
  /// In en, this message translates to:
  /// **'Stay on track'**
  String get stayOnTrack;

  /// No description provided for @stayOnTrackBody.
  ///
  /// In en, this message translates to:
  /// **'Get notified when your focus or break time ends.'**
  String get stayOnTrackBody;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @pageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {total}'**
  String pageOf(int page, int total);

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @privacyDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Data storage'**
  String get privacyDataTitle;

  /// No description provided for @privacyDataBody.
  ///
  /// In en, this message translates to:
  /// **'All data stays on your device. Nothing is sent to any server or third party. If you back up your phone with Google or iCloud, that backup may include your Flowdo data.'**
  String get privacyDataBody;

  /// No description provided for @privacyNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get privacyNotificationsTitle;

  /// No description provided for @privacyNotificationsBody.
  ///
  /// In en, this message translates to:
  /// **'Notifications are used only to alert you when timers end. No notification data is collected or shared.'**
  String get privacyNotificationsBody;

  /// No description provided for @privacyAnalyticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get privacyAnalyticsTitle;

  /// No description provided for @privacyAnalyticsBody.
  ///
  /// In en, this message translates to:
  /// **'None — no tracking, no analytics, no crash reporting.'**
  String get privacyAnalyticsBody;

  /// No description provided for @privacyContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get privacyContactTitle;

  /// No description provided for @privacyContactBody.
  ///
  /// In en, this message translates to:
  /// **'Questions or concerns? Email {email}, or open an issue at {url}.'**
  String privacyContactBody(String email, String url);

  /// No description provided for @newTask.
  ///
  /// In en, this message translates to:
  /// **'New task'**
  String get newTask;

  /// No description provided for @editTask.
  ///
  /// In en, this message translates to:
  /// **'Edit task'**
  String get editTask;

  /// No description provided for @deleteTask.
  ///
  /// In en, this message translates to:
  /// **'Delete task'**
  String get deleteTask;

  /// No description provided for @taskTitleHint.
  ///
  /// In en, this message translates to:
  /// **'What do you want to work on?'**
  String get taskTitleHint;

  /// No description provided for @taskNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Add a note (optional)'**
  String get taskNoteHint;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @markDone.
  ///
  /// In en, this message translates to:
  /// **'Mark done'**
  String get markDone;

  /// No description provided for @markNotDone.
  ///
  /// In en, this message translates to:
  /// **'Mark not done'**
  String get markNotDone;

  /// No description provided for @reorder.
  ///
  /// In en, this message translates to:
  /// **'Reorder'**
  String get reorder;

  /// No description provided for @adjust.
  ///
  /// In en, this message translates to:
  /// **'Adjust'**
  String get adjust;

  /// No description provided for @swipeToAdjust.
  ///
  /// In en, this message translates to:
  /// **'Swipe up or down to adjust'**
  String get swipeToAdjust;

  /// No description provided for @repeatTimes.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Repeat once} other{Repeat {n} times}}'**
  String repeatTimes(int n);

  /// No description provided for @repeatFewer.
  ///
  /// In en, this message translates to:
  /// **'Repeat fewer times'**
  String get repeatFewer;

  /// No description provided for @repeatMore.
  ///
  /// In en, this message translates to:
  /// **'Repeat more times'**
  String get repeatMore;

  /// No description provided for @alertSessionDoneBody.
  ///
  /// In en, this message translates to:
  /// **'All done. Great work!'**
  String get alertSessionDoneBody;

  /// No description provided for @alertTaskDone.
  ///
  /// In en, this message translates to:
  /// **'{title} done!'**
  String alertTaskDone(String title);

  /// No description provided for @alertTaskFallback.
  ///
  /// In en, this message translates to:
  /// **'Task'**
  String get alertTaskFallback;

  /// No description provided for @alertBreakBody.
  ///
  /// In en, this message translates to:
  /// **'Time for a break.'**
  String get alertBreakBody;

  /// No description provided for @alertNextTaskBody.
  ///
  /// In en, this message translates to:
  /// **'Moving to next task.'**
  String get alertNextTaskBody;

  /// No description provided for @alertBreakOver.
  ///
  /// In en, this message translates to:
  /// **'Break over!'**
  String get alertBreakOver;

  /// No description provided for @alertBackToWork.
  ///
  /// In en, this message translates to:
  /// **'Back to work!'**
  String get alertBackToWork;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// Language option: follow the phone's language
  ///
  /// In en, this message translates to:
  /// **'Same as phone'**
  String get languageSameAsPhone;

  /// No description provided for @extras.
  ///
  /// In en, this message translates to:
  /// **'Extras'**
  String get extras;

  /// No description provided for @extrasUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Unlocked'**
  String get extrasUnlocked;

  /// No description provided for @extrasOnce.
  ///
  /// In en, this message translates to:
  /// **'Pay once and keep them. No subscription.'**
  String get extrasOnce;

  /// No description provided for @extrasWidgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Home screen widget'**
  String get extrasWidgetTitle;

  /// No description provided for @extrasWidgetBody.
  ///
  /// In en, this message translates to:
  /// **'See the time left without opening the app.'**
  String get extrasWidgetBody;

  /// No description provided for @extrasWidgetNeedsIos.
  ///
  /// In en, this message translates to:
  /// **'Needs iOS 17 or newer.'**
  String get extrasWidgetNeedsIos;

  /// No description provided for @extrasColoursTitle.
  ///
  /// In en, this message translates to:
  /// **'Colour themes'**
  String get extrasColoursTitle;

  /// No description provided for @extrasColoursBody.
  ///
  /// In en, this message translates to:
  /// **'Violet, rose and blue, in light and dark.'**
  String get extrasColoursBody;

  /// No description provided for @extrasThanks.
  ///
  /// In en, this message translates to:
  /// **'Extras are unlocked. Thank you!'**
  String get extrasThanks;

  /// Button; the price comes from the store
  ///
  /// In en, this message translates to:
  /// **'Unlock for {price}'**
  String unlockFor(String price);

  /// No description provided for @restorePurchase.
  ///
  /// In en, this message translates to:
  /// **'Restore purchase'**
  String get restorePurchase;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @storeUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The store can\'t be reached right now.'**
  String get storeUnavailable;

  /// No description provided for @purchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'That didn\'t work. Please try again.'**
  String get purchaseFailed;

  /// No description provided for @purchasePending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for your payment to go through. Extras unlock right after.'**
  String get purchasePending;

  /// No description provided for @nothingToRestore.
  ///
  /// In en, this message translates to:
  /// **'No earlier purchase found on this store account.'**
  String get nothingToRestore;

  /// On the small home screen widget before Extras are bought; keep it short
  ///
  /// In en, this message translates to:
  /// **'Unlock in Flowdo'**
  String get widgetLocked;

  /// No description provided for @colour.
  ///
  /// In en, this message translates to:
  /// **'Colour'**
  String get colour;

  /// No description provided for @colourAmber.
  ///
  /// In en, this message translates to:
  /// **'Amber'**
  String get colourAmber;

  /// No description provided for @colourViolet.
  ///
  /// In en, this message translates to:
  /// **'Violet'**
  String get colourViolet;

  /// No description provided for @colourRose.
  ///
  /// In en, this message translates to:
  /// **'Rose'**
  String get colourRose;

  /// No description provided for @colourBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get colourBlue;

  /// No description provided for @privacyPurchasesTitle.
  ///
  /// In en, this message translates to:
  /// **'Purchases'**
  String get privacyPurchasesTitle;

  /// No description provided for @privacyPurchasesBody.
  ///
  /// In en, this message translates to:
  /// **'Apple or Google handles the payment for Extras. Flowdo asks the store on your phone whether you own them, and never sees your payment details.'**
  String get privacyPurchasesBody;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'it',
    'ja',
    'ko',
    'nl',
    'pl',
    'pt',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
