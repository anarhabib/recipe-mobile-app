import 'package:flutter/services.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'timer_alarm.g.dart';

/// Tells the cook that the time is up, with a sound and a vibration.
typedef TimerAlarm = Future<void> Function();

/// The phone's own code answers on this channel: `MainActivity.kt` on
/// Android and `AppDelegate.swift` on iOS.
const _channel = MethodChannel('nush/timer_alarm');

/// How the app rings. A provider, so tests can count the rings.
@riverpod
TimerAlarm timerAlarm(Ref ref) => _ring;

Future<void> _ring() async {
  try {
    await _channel.invokeMethod<void>('ring');
  } on PlatformException catch (error) {
    // The screen still says that the time is up.
    Logger('timerAlarm').warning('Could not ring', error);
  }
}
