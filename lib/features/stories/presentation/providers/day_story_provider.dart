import 'package:nush/core/utils/today.dart';
import 'package:nush/features/nutrition/data/all_ingredients.dart';
import 'package:nush/features/nutrition/data/daily_goals_store.dart';
import 'package:nush/features/nutrition/data/meal_log_store.dart';
import 'package:nush/features/nutrition/data/own_meal_summaries.dart';
import 'package:nush/features/nutrition/domain/services/diary_calculator.dart';
import 'package:nush/features/own_recipes/data/recipes_with_own.dart';
import 'package:nush/features/stories/domain/entities/day_story.dart';
import 'package:nush/features/stories/presentation/providers/recipe_with_kitchen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'day_story_provider.g.dart';

/// The "Bugünkü nəticə" card of one day of the diary.
@riverpod
Future<DayStory> dayStory(Ref ref, DateTime day) async {
  final goals = ref.watch(dailyGoalsStoreProvider);
  final today = ref.watch(todayProvider);
  final repository = ref.watch(recipesWithOwnProvider);
  final logs = await ref.watch(mealLogStoreProvider.future);
  final ownMeals = await ref.watch(ownMealSummariesProvider.future);
  final foods = await ref.watch(allIngredientsProvider.future);
  final recipes = valueOf(await repository.recipes());

  return DayStory.of(
    day: day,
    today: today,
    goals: goals,
    meals: DiaryCalculator.meals(
      logs.where((log) => log.date == day).toList(),
      recipes,
      ownMeals: ownMeals,
      foods: foods,
    ),
  );
}
