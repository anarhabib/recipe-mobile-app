import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/core/utils/clock.dart';
import 'package:nush/features/nutrition/data/daily_goals_store.dart';
import 'package:nush/features/nutrition/data/goal_days.dart';
import 'package:nush/features/nutrition/data/goal_weeks_done.dart';
import 'package:nush/features/nutrition/data/meal_log_store.dart';
import 'package:nush/features/nutrition/domain/entities/daily_goals.dart';
import 'package:nush/features/nutrition/domain/entities/meal_dish.dart';
import 'package:nush/features/nutrition/domain/entities/meal_log.dart';
import 'package:nush/features/recipes/data/repositories/recipe_repository_provider.dart';

import '../../../app/seeded_recipe_repository.dart';

void main() {
  final today = DateTime(2026, 12, 20);
  late MemoryLocalStore phone;

  setUp(() => phone = MemoryLocalStore());

  /// One plov (about 950 kcal) on each of the last [days] days, with today.
  Future<ProviderContainer> start({required int days, int? goal}) async {
    final app = ProviderContainer.test(
      retry: (_, _) => null,
      overrides: [
        localStoreProvider.overrideWithValue(phone),
        recipeRepositoryProvider.overrideWithValue(seededRecipeRepository()),
        clockProvider.overrideWithValue(() => today),
      ],
    )..listen(goalWeeksDoneProvider, (_, _) {});
    if (goal != null) {
      app
          .read(dailyGoalsStoreProvider.notifier)
          .replace(DailyGoals(picked: {.calories: goal}));
    }
    await app.read(mealLogStoreProvider.future);
    app.read(mealLogStoreProvider.notifier).replaceAll([
      for (var ago = 0; ago < days; ago++)
        MealLog(
          date: DateTime(today.year, today.month, today.day - ago),
          slot: .lunch,
          dish: const MealDish.recipe('shah-plov'),
        ),
    ]);
    await pumpEventQueue();

    return app;
  }

  test('seven good days before today give a badge', () async {
    final app = await start(days: 8, goal: 950);

    expect(app.read(goalWeeksDoneProvider), [DateTime(2026, 12, 19)]);
  });

  test('today counts only when it is over', () async {
    final app = await start(days: 7, goal: 950);

    expect(app.read(goalDaysProvider).value, hasLength(7));
    expect(app.read(goalWeeksDoneProvider), isEmpty);
  });

  test('the badge stays when the goal changes and after a restart', () async {
    final app = await start(days: 8, goal: 950);
    app
        .read(dailyGoalsStoreProvider.notifier)
        .replace(const DailyGoals(picked: {.calories: 3000}));
    await pumpEventQueue();
    expect(app.read(goalWeeksDoneProvider), hasLength(1));

    final again = await start(days: 8, goal: 950);
    expect(again.read(goalWeeksDoneProvider), hasLength(1));
  });

  test('without own goals no day is judged', () async {
    final app = await start(days: 8);

    expect(app.read(goalDaysProvider).value, isEmpty);
    expect(app.read(goalWeeksDoneProvider), isEmpty);
  });

  test('a broken saved value starts empty', () async {
    await phone.write(StoreKey.goalWeeks, '{oops');

    expect((await start(days: 1)).read(goalWeeksDoneProvider), isEmpty);
  });
}
