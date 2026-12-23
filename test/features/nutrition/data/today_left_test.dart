import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/utils/clock.dart';
import 'package:nush/features/nutrition/data/daily_goals_store.dart';
import 'package:nush/features/nutrition/data/meal_log_store.dart';
import 'package:nush/features/nutrition/data/today_left.dart';
import 'package:nush/features/nutrition/domain/entities/daily_goals.dart';
import 'package:nush/features/nutrition/domain/entities/meal_dish.dart';
import 'package:nush/features/nutrition/domain/entities/meal_log.dart';
import 'package:nush/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:nush/features/recipes/domain/services/nutrition_calculator.dart';

import '../../../app/seeded_recipe_repository.dart';

void main() {
  final today = DateTime(2026, 12, 20);

  ProviderContainer start() {
    return ProviderContainer.test(
      retry: (_, _) => null,
      overrides: [
        localStoreProvider.overrideWithValue(MemoryLocalStore()),
        recipeRepositoryProvider.overrideWithValue(seededRecipeRepository()),
        clockProvider.overrideWithValue(() => today),
      ],
    );
  }

  MealLog plovOn(DateTime day) {
    return MealLog(
      date: day,
      slot: .lunch,
      dish: const MealDish.recipe('shah-plov'),
    );
  }

  test('an empty day leaves the whole standard goal', () async {
    final left = await start().read(todayLeftProvider.future);

    expect(left.calories, 2000);
  });

  test("only today's meals are taken from the goals", () async {
    final app = start();
    app
        .read(dailyGoalsStoreProvider.notifier)
        .replace(const DailyGoals(picked: {.calories: 2400}));
    await app.read(mealLogStoreProvider.future);
    app.read(mealLogStoreProvider.notifier).replaceAll([
      plovOn(today),
      plovOn(DateTime(2026, 12, 19)),
    ]);

    final left = await app.read(todayLeftProvider.future);
    final plov = await seededRecipeRepository().recipeById('shah-plov');
    final serving = switch (plov) {
      Ok(:final value) => NutritionCalculator.perServing(value),
      Err() => fail('The seed has no plov'),
    };

    expect(left.calories, closeTo(2400 - serving.calories, 0.01));
  });
}
