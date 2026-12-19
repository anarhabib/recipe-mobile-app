import 'package:flutter/services.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

part 'screen_awake.g.dart';

/// Keeps the phone's screen on, or lets it turn off by itself again.
typedef ScreenAwake = Future<void> Function({required bool on});

/// How the app keeps the screen on. A provider, so tests can see the calls
/// without a real phone.
@riverpod
ScreenAwake screenAwake(Ref ref) => _toggleWakelock;

Future<void> _toggleWakelock({required bool on}) async {
  try {
    await WakelockPlus.toggle(enable: on);
  } on PlatformException catch (error) {
    // Cooking still works, only the screen may turn off.
    Logger('screenAwake').warning('Could not change the wakelock', error);
  }
}
