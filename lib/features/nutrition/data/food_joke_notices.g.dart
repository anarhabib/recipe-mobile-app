// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_joke_notices.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Sends the day's joke to the phone as soon as the meal is written down,
/// at most once a day. `App` holds it.
///
/// Over the calorie goal it stays quiet: `GoalNotices` speaks then, and two
/// notifications about one meal are too many. The Diary still has the joke.

@ProviderFor(FoodJokeNotices)
final foodJokeNoticesProvider = FoodJokeNoticesProvider._();

/// Sends the day's joke to the phone as soon as the meal is written down,
/// at most once a day. `App` holds it.
///
/// Over the calorie goal it stays quiet: `GoalNotices` speaks then, and two
/// notifications about one meal are too many. The Diary still has the joke.
final class FoodJokeNoticesProvider
    extends $AsyncNotifierProvider<FoodJokeNotices, void> {
  /// Sends the day's joke to the phone as soon as the meal is written down,
  /// at most once a day. `App` holds it.
  ///
  /// Over the calorie goal it stays quiet: `GoalNotices` speaks then, and two
  /// notifications about one meal are too many. The Diary still has the joke.
  FoodJokeNoticesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'foodJokeNoticesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$foodJokeNoticesHash();

  @$internal
  @override
  FoodJokeNotices create() => FoodJokeNotices();
}

String _$foodJokeNoticesHash() => r'3c45df5fc0570e429044cbb47a00b04813823c84';

/// Sends the day's joke to the phone as soon as the meal is written down,
/// at most once a day. `App` holds it.
///
/// Over the calorie goal it stays quiet: `GoalNotices` speaks then, and two
/// notifications about one meal are too many. The Diary still has the joke.

abstract class _$FoodJokeNotices extends $AsyncNotifier<void> {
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
