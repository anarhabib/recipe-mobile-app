// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timer_notices.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The phone's notifications for the step timer. Kept, because they are set
/// up only once.

@ProviderFor(timerNotices)
final timerNoticesProvider = TimerNoticesProvider._();

/// The phone's notifications for the step timer. Kept, because they are set
/// up only once.

final class TimerNoticesProvider
    extends $FunctionalProvider<TimerNotifier, TimerNotifier, TimerNotifier>
    with $Provider<TimerNotifier> {
  /// The phone's notifications for the step timer. Kept, because they are set
  /// up only once.
  TimerNoticesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'timerNoticesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$timerNoticesHash();

  @$internal
  @override
  $ProviderElement<TimerNotifier> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TimerNotifier create(Ref ref) {
    return timerNotices(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TimerNotifier value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TimerNotifier>(value),
    );
  }
}

String _$timerNoticesHash() => r'3e5a493dc597e373c21b403ab6d8bebd686bd2eb';
