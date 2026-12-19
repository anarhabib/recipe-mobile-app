// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timer_alarm.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// How the app rings. A provider, so tests can count the rings.

@ProviderFor(timerAlarm)
final timerAlarmProvider = TimerAlarmProvider._();

/// How the app rings. A provider, so tests can count the rings.

final class TimerAlarmProvider
    extends $FunctionalProvider<TimerAlarm, TimerAlarm, TimerAlarm>
    with $Provider<TimerAlarm> {
  /// How the app rings. A provider, so tests can count the rings.
  TimerAlarmProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'timerAlarmProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$timerAlarmHash();

  @$internal
  @override
  $ProviderElement<TimerAlarm> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TimerAlarm create(Ref ref) {
    return timerAlarm(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TimerAlarm value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TimerAlarm>(value),
    );
  }
}

String _$timerAlarmHash() => r'07ee3f2bc10a73b6146a08a5d362a2c2de2e4891';
