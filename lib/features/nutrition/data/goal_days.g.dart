// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goal_days.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// How each day of the diary went. Days without a result are left out: an
/// empty one, and today while there is still something to eat.
///
/// Empty without own goals: nobody is judged by a goal they didn't set.

@ProviderFor(goalDays)
final goalDaysProvider = GoalDaysProvider._();

/// How each day of the diary went. Days without a result are left out: an
/// empty one, and today while there is still something to eat.
///
/// Empty without own goals: nobody is judged by a goal they didn't set.

final class GoalDaysProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<DateTime, DayResult>>,
          Map<DateTime, DayResult>,
          FutureOr<Map<DateTime, DayResult>>
        >
    with
        $FutureModifier<Map<DateTime, DayResult>>,
        $FutureProvider<Map<DateTime, DayResult>> {
  /// How each day of the diary went. Days without a result are left out: an
  /// empty one, and today while there is still something to eat.
  ///
  /// Empty without own goals: nobody is judged by a goal they didn't set.
  GoalDaysProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'goalDaysProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$goalDaysHash();

  @$internal
  @override
  $FutureProviderElement<Map<DateTime, DayResult>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Map<DateTime, DayResult>> create(Ref ref) {
    return goalDays(ref);
  }
}

String _$goalDaysHash() => r'6d76bbd0941de778c33ba45d0cf419d17659ddf9';
