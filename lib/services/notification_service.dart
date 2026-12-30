import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

/// The app's own sounds that an alert can ring with. Each is `<file>.wav`: in
/// `Library/Sounds` on iPhone, written by `SoundService`, and in `res/raw` on
/// Android.
enum Chime {
  focusEnd('focus_end', 'Focus ends'),
  breakEnd('break_end', 'Break ends'),
  complete('complete', 'Session complete'),
  countdown3('countdown_3', 'Countdown, 3 s'),
  countdown5('countdown_5', 'Countdown, 5 s'),
  countdown7('countdown_7', 'Countdown, 7 s'),
  countdown10('countdown_10', 'Countdown, 10 s');

  const Chime(this.file, this.channelName);

  final String file;

  /// Android ties a sound to a channel for good, so each chime has its own.
  final String channelName;

  /// One tick a second for the last [seconds], in one of the lengths that
  /// Settings offers.
  static Chime countdown(int seconds) => switch (seconds) {
    <= 3 => countdown3,
    <= 5 => countdown5,
    <= 7 => countdown7,
    _ => countdown10,
  };
}

/// Countdown alerts have ids from here up, clear of those for phase ends.
const _countdownIds = 1000000;

/// An alert for the moment a phase ends, or for the countdown to it.
class PhaseAlert {
  const PhaseAlert({
    required this.id,
    required this.title,
    required this.body,
    required this.at,
    this.chime,
  }) : countdown = null;

  /// Ticks through the last [countdown] of the phase that [phaseId] ends.
  const PhaseAlert.countdown({
    required int phaseId,
    required this.title,
    required this.body,
    required this.at,
    required Duration this.countdown,
    required Chime this.chime,
  }) : id = _countdownIds + phaseId;

  final int id;
  final String title;
  final String body;
  final DateTime at;

  /// What it rings with when it arrives by itself. Null for silence.
  final Chime? chime;

  /// How long it counts down, or null for the end of a phase.
  final Duration? countdown;
}

class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();
  static bool _tzInitialized = false;

  static Future<void> init() async {
    if (kIsWeb) return;
    if (!_tzInitialized) {
      tz.initializeTimeZones();
      _tzInitialized = true;
    }
    const android = AndroidInitializationSettings('ic_notification');
    const darwin = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
      // Show banner/alert even while the app is in the foreground
      defaultPresentAlert: true,
      defaultPresentBanner: true,
      defaultPresentSound: false, // we play our own sounds
    );
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: android,
        iOS: darwin,
        macOS: darwin,
      ),
    );
    // Rang with the phone's default sound. Its sound cannot be changed.
    await _android?.deleteNotificationChannel(channelId: 'flowdo_timer');
    await clearCountdowns();
  }

  static AndroidFlutterLocalNotificationsPlugin? get _android =>
      _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();

  /// Requests system notification permission. Returns true if granted.
  static Future<bool> requestPermission() async {
    if (kIsWeb) return false;

    final android = _android;
    if (android != null) {
      // Android 13+ requires POST_NOTIFICATIONS to be granted at runtime.
      return await android.requestNotificationsPermission() ?? false;
    }

    bool granted = false;
    final macOS = _plugin.resolvePlatformSpecificImplementation<
        MacOSFlutterLocalNotificationsPlugin>();
    if (macOS != null) {
      granted = await macOS.requestPermissions(
            alert: true, badge: true, sound: true) ??
          false;
    }
    final iOS = _plugin.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    if (iOS != null) {
      granted = await iOS.requestPermissions(
            alert: true, badge: true, sound: true) ??
          false;
    }
    if (macOS == null && iOS == null) granted = true;
    return granted;
  }

  /// Whether alerts can be scheduled to fire at an exact time. Only ever false
  /// on Android 12, where the user can revoke the exact-alarm permission.
  static Future<bool> canScheduleExact() async {
    if (kIsWeb) return false;
    final android = _android;
    if (android == null) return true;
    return await android.canScheduleExactNotifications() ?? false;
  }

  /// Sends the user to the system screen where exact alarms are granted.
  /// Android-only; returns false if there was nothing to ask for.
  static Future<bool> requestExactAlarms() async {
    if (kIsWeb) return false;
    final android = _android;
    if (android == null) return false;
    return await android.requestExactAlarmsPermission() ?? false;
  }

  /// [chime] is for scheduled alerts: phones suspend the app, so it can't play
  /// the chime itself when they arrive. A Mac keeps it running.
  static NotificationDetails _details([Chime? chime, Duration? countdown]) =>
      NotificationDetails(
        android: AndroidNotificationDetails(
          chime == null ? 'flowdo_silent' : 'flowdo_${chime.file}',
          chime?.channelName ?? 'Without sound',
          importance: Importance.high,
          priority: Priority.high,
          // Android's category for timers. Without it, Android 15 and up mute
          // a chime that follows closely on another, as after a countdown.
          category: chime == null
              ? null
              : AndroidNotificationCategory.alarm,
          playSound: chime != null,
          sound: chime == null
              ? null
              : RawResourceAndroidNotificationSound(chime.file),
          // Out of the way by the time the phase ends.
          timeoutAfter: countdown?.inMilliseconds,
        ),
        // A named sound with presentSound off rings in the background only.
        // With the app open, it plays the chime itself.
        iOS: DarwinNotificationDetails(
          presentSound: false,
          // The open app shows the countdown itself.
          presentAlert: countdown == null,
          presentBanner: countdown == null,
          presentList: countdown == null,
          sound: chime == null ? null : '${chime.file}.wav',
        ),
        macOS: const DarwinNotificationDetails(),
      );

  /// Shows [alert] now, in place of its scheduled twin. Silent, as the app is
  /// open and plays the chime itself.
  static Future<void> show(PhaseAlert alert) async {
    if (kIsWeb) return;
    await _plugin.cancel(id: alert.id);
    await _plugin.show(
      id: alert.id,
      title: alert.title,
      body: alert.body,
      notificationDetails: _details(),
    );
  }

  static int _generation = 0;
  static Future<void> _scheduling = Future.value();

  /// Makes [alerts] the only ones pending. Alerts already delivered stay.
  ///
  /// Replacements run one after another, and a newer one cuts an older one
  /// short: a pause landing halfway through a long list must not leave the
  /// rest of that list behind it.
  static Future<void> replaceScheduled(List<PhaseAlert> alerts) {
    if (kIsWeb) return Future.value();
    final generation = ++_generation;
    return _scheduling = _scheduling.then((_) async {
      if (generation != _generation) return;
      try {
        await _plugin.cancelAllPendingNotifications();
        if (alerts.isEmpty) return;
        // Scheduling an exact alarm without the permission throws, so downgrade
        // to an inexact one instead of losing the alert entirely.
        final mode = await canScheduleExact()
            ? AndroidScheduleMode.exactAllowWhileIdle
            : AndroidScheduleMode.inexactAllowWhileIdle;
        for (final alert in alerts) {
          if (generation != _generation) return;
          if (!alert.at.isAfter(DateTime.now())) continue;
          await _plugin.zonedSchedule(
            id: alert.id,
            title: alert.title,
            body: alert.body,
            scheduledDate: tz.TZDateTime.from(alert.at, tz.local),
            notificationDetails: _details(alert.chime, alert.countdown),
            androidScheduleMode: mode,
          );
        }
      } catch (e) {
        // The permission can be revoked between the check and the call. Nothing
        // may escape: a failed link would fail every replacement after it.
        debugPrint('Could not schedule alerts: $e');
      }
    });
  }

  /// Takes away countdown messages that have arrived. iOS keeps them after the
  /// phase is over.
  static Future<void> clearCountdowns() async {
    if (defaultTargetPlatform != TargetPlatform.iOS || kIsWeb) return;
    try {
      for (final shown in await _plugin.getActiveNotifications()) {
        final id = shown.id;
        if (id != null && id >= _countdownIds) await _plugin.cancel(id: id);
      }
    } catch (e) {
      debugPrint('Could not clear countdowns: $e');
    }
  }

  static Future<void> cancelAll() async {
    if (kIsWeb) return;
    _generation++;
    await _scheduling;
    await _plugin.cancelAll();
  }
}
