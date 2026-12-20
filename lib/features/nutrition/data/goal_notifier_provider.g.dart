// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goal_notifier_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The phone's notifications about the calorie goal.

@ProviderFor(phoneGoalNotices)
final phoneGoalNoticesProvider = PhoneGoalNoticesProvider._();

/// The phone's notifications about the calorie goal.

final class PhoneGoalNoticesProvider
    extends $FunctionalProvider<GoalNotifier, GoalNotifier, GoalNotifier>
    with $Provider<GoalNotifier> {
  /// The phone's notifications about the calorie goal.
  PhoneGoalNoticesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'phoneGoalNoticesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$phoneGoalNoticesHash();

  @$internal
  @override
  $ProviderElement<GoalNotifier> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GoalNotifier create(Ref ref) {
    return phoneGoalNotices(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoalNotifier value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoalNotifier>(value),
    );
  }
}

String _$phoneGoalNoticesHash() => r'8230cae1dfb061c565006c744897f4c794e8c7f9';
