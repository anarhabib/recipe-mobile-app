// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_joke_today.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Today's joke about a meal that isn't healthy, for the notification and
/// the Diary. Null without own goals: only someone who asked for a goal
/// hears about it.

@ProviderFor(foodJokeToday)
final foodJokeTodayProvider = FoodJokeTodayProvider._();

/// Today's joke about a meal that isn't healthy, for the notification and
/// the Diary. Null without own goals: only someone who asked for a goal
/// hears about it.

final class FoodJokeTodayProvider
    extends
        $FunctionalProvider<
          AsyncValue<FoodJoke?>,
          FoodJoke?,
          FutureOr<FoodJoke?>
        >
    with $FutureModifier<FoodJoke?>, $FutureProvider<FoodJoke?> {
  /// Today's joke about a meal that isn't healthy, for the notification and
  /// the Diary. Null without own goals: only someone who asked for a goal
  /// hears about it.
  FoodJokeTodayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'foodJokeTodayProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$foodJokeTodayHash();

  @$internal
  @override
  $FutureProviderElement<FoodJoke?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<FoodJoke?> create(Ref ref) {
    return foodJokeToday(ref);
  }
}

String _$foodJokeTodayHash() => r'0b059a44ad8bd3f076aeac63002a0c3882b28224';
