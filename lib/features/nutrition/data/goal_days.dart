import 'package:mise/core/errors/result.dart';
import 'package:mise/core/utils/today.dart';
import 'package:mise/features/nutrition/data/all_ingredients.dart';
import 'package:mise/features/nutrition/data/daily_goals_store.dart';
import 'package:mise/features/nutrition/data/meal_log_store.dart';
import 'package:mise/features/nutrition/data/own_meal_summaries.dart';
import 'package:mise/features/nutrition/domain/entities/day_result.dart';
import 'package:mise/features/nutrition/domain/entities/meal_log.dart';
import 'package:mise/features/nutrition/domain/services/diary_calculator.dart';
import 'package:mise/features/nutrition/domain/services/goal_day.dart';
import 'package:mise/features/own_recipes/data/recipes_with_own.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'goal_days.g.dart';

/// How each day of the diary went. Days without a result are left out: an
/// empty one, and today while there is still something to eat.
///
/// Empty without own goals: nobody is judged by a goal they didn't set.
@Riverpod(keepAlive: true)
Future<Map<DateTime, DayResult>> goalDays(Ref ref) async {
  final goals = ref.watch(dailyGoalsStoreProvider);
  if (goals.isStandard) return const {};

  final today = ref.watch(todayProvider);
  final repository = ref.watch(recipesWithOwnProvider);
  final logs = await ref.watch(mealLogStoreProvider.future);
  final recipes = switch (await repository.recipes()) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };

  final ownMeals = await ref.watch(ownMealSummariesProvider.future);

  final foods = await ref.watch(allIngredientsProvider.future);

  final logsByDay = <DateTime, List<MealLog>>{};
  for (final log in logs) {
    logsByDay.putIfAbsent(log.date, () => []).add(log);
  }

  return {
    for (final MapEntry(key: day, value: dayLogs) in logsByDay.entries)
      day: ?GoalDay.resultOf(
        eaten: DiaryCalculator.total(
          DiaryCalculator.meals(
            dayLogs,
            recipes,
            ownMeals: ownMeals,
            foods: foods,
          ),
        ).calories,
        goal: goals.of(.calories),
        isOver: day.isBefore(today),
      ),
  };
}
