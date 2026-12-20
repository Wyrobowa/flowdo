import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// The version the build was made with, from `version:` in pubspec.yaml, so
/// Settings never shows a number someone forgot to update. Null if the
/// platform cannot say.
final appVersionProvider = FutureProvider<String?>((ref) async {
  try {
    return (await PackageInfo.fromPlatform()).version;
  } catch (e) {
    debugPrint('Could not read the app version: $e');
    return null;
  }
});
