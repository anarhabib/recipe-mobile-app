import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'photo_attempt.g.dart';

/// Counts how often the photos were tried. Every photo on the screen watches
/// it: one that failed is loaded again, and the others stay as they are.
///
/// One clock serves all photos, so ten missing ones don't start ten timers.
@Riverpod(keepAlive: true)
class PhotoAttempt extends _$PhotoAttempt {
  /// How long to wait before each new try. The last one repeats for as long
  /// as a photo on the screen is missing.
  static const waits = [
    Duration(seconds: 5),
    Duration(seconds: 15),
    Duration(seconds: 30),
    Duration(minutes: 1),
  ];

  Timer? _timer;
  var _failures = 0;

  @override
  int build() {
    // Often the internet is back when the user returns to the app.
    final lifecycle = AppLifecycleListener(onResume: _onResume);
    ref
      ..onDispose(lifecycle.dispose)
      ..onDispose(() => _timer?.cancel());

    return 1;
  }

  /// Tries again now, and starts with the short waits again.
  void tryAgain() {
    _timer?.cancel();
    _failures = 0;
    state++;
  }

  /// A photo couldn't be loaded, so all missing ones are tried again later.
  void photoFailed() {
    if (_timer?.isActive ?? false) return;

    final wait = waits[_failures.clamp(0, waits.length - 1)];
    _failures++;
    _timer = Timer(wait, () => state++);
  }

  void _onResume() {
    if (_timer?.isActive ?? false) tryAgain();
  }
}
