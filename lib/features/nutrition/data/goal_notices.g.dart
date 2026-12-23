// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goal_notices.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Keeps the notifications about the calorie goal right. It starts again
/// with every meal, goal, language and day. `App` holds it.
///
/// A meal that goes over the goal is told at once. Under the goal, the
/// phone reminds in the evening. Only today and tomorrow are planned, so
/// someone who stops opening the app is left in peace.

@ProviderFor(GoalNotices)
final goalNoticesProvider = GoalNoticesProvider._();

/// Keeps the notifications about the calorie goal right. It starts again
/// with every meal, goal, language and day. `App` holds it.
///
/// A meal that goes over the goal is told at once. Under the goal, the
/// phone reminds in the evening. Only today and tomorrow are planned, so
/// someone who stops opening the app is left in peace.
final class GoalNoticesProvider
    extends $AsyncNotifierProvider<GoalNotices, void> {
  /// Keeps the notifications about the calorie goal right. It starts again
  /// with every meal, goal, language and day. `App` holds it.
  ///
  /// A meal that goes over the goal is told at once. Under the goal, the
  /// phone reminds in the evening. Only today and tomorrow are planned, so
  /// someone who stops opening the app is left in peace.
  GoalNoticesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'goalNoticesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$goalNoticesHash();

  @$internal
  @override
  GoalNotices create() => GoalNotices();
}

String _$goalNoticesHash() => r'2414e9495cce664f2c5c9070bf2a869a847e3009';

/// Keeps the notifications about the calorie goal right. It starts again
/// with every meal, goal, language and day. `App` holds it.
///
/// A meal that goes over the goal is told at once. Under the goal, the
/// phone reminds in the evening. Only today and tomorrow are planned, so
/// someone who stops opening the app is left in peace.

abstract class _$GoalNotices extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
