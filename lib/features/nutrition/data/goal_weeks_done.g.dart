// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goal_weeks_done.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The last days of the weeks in which the goal was reached every day.
///
/// They are saved on the phone, so a badge stays after the goal changes or
/// an old meal is deleted. Today counts only when it is over: one more meal
/// could still take the badge away.

@ProviderFor(GoalWeeksDone)
final goalWeeksDoneProvider = GoalWeeksDoneProvider._();

/// The last days of the weeks in which the goal was reached every day.
///
/// They are saved on the phone, so a badge stays after the goal changes or
/// an old meal is deleted. Today counts only when it is over: one more meal
/// could still take the badge away.
final class GoalWeeksDoneProvider
    extends $NotifierProvider<GoalWeeksDone, List<DateTime>> {
  /// The last days of the weeks in which the goal was reached every day.
  ///
  /// They are saved on the phone, so a badge stays after the goal changes or
  /// an old meal is deleted. Today counts only when it is over: one more meal
  /// could still take the badge away.
  GoalWeeksDoneProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'goalWeeksDoneProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$goalWeeksDoneHash();

  @$internal
  @override
  GoalWeeksDone create() => GoalWeeksDone();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<DateTime> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<DateTime>>(value),
    );
  }
}

String _$goalWeeksDoneHash() => r'5069b2760fca8ccaed8df85e85a07f45fc31a445';

/// The last days of the weeks in which the goal was reached every day.
///
/// They are saved on the phone, so a badge stays after the goal changes or
/// an old meal is deleted. Today counts only when it is over: one more meal
/// could still take the badge away.

abstract class _$GoalWeeksDone extends $Notifier<List<DateTime>> {
  List<DateTime> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<DateTime>, List<DateTime>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<DateTime>, List<DateTime>>,
              List<DateTime>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
