import 'package:nush/core/errors/result.dart';
import 'package:nush/core/utils/today.dart';
import 'package:nush/features/nutrition/data/all_ingredients.dart';
import 'package:nush/features/nutrition/data/daily_goals_store.dart';
import 'package:nush/features/nutrition/data/meal_log_store.dart';
import 'package:nush/features/nutrition/data/own_meal_summaries.dart';
import 'package:nush/features/nutrition/domain/entities/food_joke.dart';
import 'package:nush/features/nutrition/domain/services/diary_calculator.dart';
import 'package:nush/features/nutrition/domain/services/food_joke_picker.dart';
import 'package:nush/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'food_joke_today.g.dart';

/// Today's joke about a meal that isn't healthy, for the notification and
/// the Diary. Null without own goals: only someone who asked for a goal
/// hears about it.
@Riverpod(keepAlive: true)
Future<FoodJoke?> foodJokeToday(Ref ref) async {
  if (ref.watch(dailyGoalsStoreProvider).isStandard) return null;

  final today = ref.watch(todayProvider);
  final repository = ref.watch(recipeRepositoryProvider);
  final logs = await ref.watch(mealLogStoreProvider.future);
  final ownMeals = await ref.watch(ownMealSummariesProvider.future);
  final foods = await ref.watch(allIngredientsProvider.future);
  final recipes = switch (await repository.recipes()) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };

  // One log at a time: all together they would be sorted by meal.
  final meals = [
    for (final log in logs)
      if (log.date == today)
        ...DiaryCalculator.meals(
          [log],
          recipes,
          ownMeals: ownMeals,
          foods: foods,
        ),
  ];

  return FoodJokePicker.jokeOf(meals, day: today);
}
