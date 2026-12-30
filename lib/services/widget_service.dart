import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// What the home screen widget shows from [from] until the next moment.
class WidgetMoment {
  /// Counts down to [endsAt].
  const WidgetMoment.running({
    required this.from,
    required this.label,
    required DateTime this.startedAt,
    required DateTime this.endsAt,
    required this.isBreak,
    this.title,
  }) : time = null,
       left = null;

  /// Holds still at [time], with [left] of the phase to go, from 1 down to 0.
  const WidgetMoment.paused({
    required this.from,
    required this.label,
    required String this.time,
    required double this.left,
    required this.isBreak,
    this.title,
  }) : startedAt = null,
       endsAt = null;

  /// Nothing is running, and [label] names what a tap opens.
  const WidgetMoment.idle({required this.from, required this.label})
    : startedAt = null,
      endsAt = null,
      time = null,
      left = null,
      isBreak = false,
      title = null;

  final DateTime from;
  final String label;
  final String? title;
  final DateTime? startedAt;
  final DateTime? endsAt;
  final String? time;
  final double? left;
  final bool isBreak;

  Map<String, dynamic> toJson() => {
    'from': from.millisecondsSinceEpoch,
    'label': label,
    'title': ?title,
    'startedAt': ?startedAt?.millisecondsSinceEpoch,
    'endsAt': ?endsAt?.millisecondsSinceEpoch,
    'time': ?time,
    'left': ?left,
    'isBreak': isBreak,
  };
}

/// Hands the home screen widget everything it will need until the app next
/// runs. The widget lives outside the app and only picks the latest moment
/// that has begun.
class WidgetService {
  static const channel = MethodChannel('com.wyrobowa.flowdo/widget');

  static Future<void> update(List<WidgetMoment> moments) async {
    if (kIsWeb) return;
    if (defaultTargetPlatform != TargetPlatform.android &&
        defaultTargetPlatform != TargetPlatform.iOS) {
      return;
    }
    try {
      await channel.invokeMethod<void>('update', jsonEncode(moments));
    } on MissingPluginException {
      // No widget here, as in tests.
    } on PlatformException catch (e) {
      debugPrint('Could not update the widget: $e');
    }
  }
}
