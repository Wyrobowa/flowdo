import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

/// An alert for the moment a phase ends.
class PhaseAlert {
  const PhaseAlert({
    required this.id,
    required this.title,
    required this.body,
    required this.at,
    this.sound = true,
  });

  final int id;
  final String title;
  final String body;
  final DateTime at;

  /// Whether it may ring on iPhone. Android decides that per channel.
  final bool sound;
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

  /// [ringOnIPhone] is for scheduled alerts: iOS suspends the app, so it can't
  /// play its own chime when they arrive. A Mac keeps it running.
  static NotificationDetails _details({bool ringOnIPhone = false}) =>
      NotificationDetails(
        android: const AndroidNotificationDetails(
          'flowdo_timer',
          'Flowdo Timer',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(presentSound: ringOnIPhone),
        macOS: const DarwinNotificationDetails(),
      );

  /// Shows [alert] now, in place of its scheduled twin.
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
            notificationDetails: _details(ringOnIPhone: alert.sound),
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

  static Future<void> cancelAll() async {
    if (kIsWeb) return;
    _generation++;
    await _scheduling;
    await _plugin.cancelAll();
  }
}
