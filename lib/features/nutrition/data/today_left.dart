import 'package:mise/core/errors/result.dart';
import 'package:mise/core/utils/today.dart';
import 'package:mise/features/nutrition/data/daily_goals_store.dart';
import 'package:mise/features/nutrition/data/meal_log_store.dart';
import 'package:mise/features/nutrition/data/own_meal_summaries.dart';
import 'package:mise/features/nutrition/domain/entities/daily_goals.dart';
import 'package:mise/features/nutrition/domain/entities/nutrient.dart';
import 'package:mise/features/nutrition/domain/services/diary_calculator.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:mise/features/recipes/domain/entities/nutrition.dart';
import 'package:mise/features/recipes/domain/services/goal_fit.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'today_left.g.dart';

/// What is left of today's goals after the meals in the diary. With
/// standard goals too: they follow the calories, like on the Diary's rings.
@Riverpod(keepAlive: true)
Future<Nutrition> todayLeft(Ref ref) async {
  final goals = ref.watch(dailyGoalsStoreProvider);
  final today = ref.watch(todayProvider);
  final repository = ref.watch(recipeRepositoryProvider);
  final logs = await ref.watch(mealLogStoreProvider.future);
  final ownMeals = await ref.watch(ownMealSummariesProvider.future);
  final recipes = switch (await repository.recipes()) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };

  final eaten = DiaryCalculator.total(
    DiaryCalculator.meals(
      logs.where((log) => log.date == today).toList(),
      recipes,
      ownMeals: ownMeals,
    ),
  );

  return GoalFit.leftOf(_asNutrition(goals), eaten);
}

Nutrition _asNutrition(DailyGoals goals) {
  return Nutrition(
    calories: goals.of(Nutrient.calories).toDouble(),
    protein: goals.of(Nutrient.protein).toDouble(),
    carbs: goals.of(Nutrient.carbs).toDouble(),
    fat: goals.of(Nutrient.fat).toDouble(),
    fiber: goals.of(Nutrient.fiber).toDouble(),
  );
}
