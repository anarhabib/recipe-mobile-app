import 'package:mise/features/nutrition/domain/entities/diary_dish.dart';
import 'package:mise/features/nutrition/domain/entities/diary_meal.dart';
import 'package:mise/features/nutrition/domain/entities/food_joke.dart';
import 'package:mise/features/nutrition/domain/services/snack_portions.dart';
import 'package:mise/features/recipes/domain/entities/health_problem.dart';
import 'package:mise/features/recipes/domain/entities/recipe_ingredient.dart';
import 'package:mise/features/recipes/domain/services/healthy_check.dart';

/// Finds the day's joke. There is one a day, about the first meal that
/// isn't healthy, so a second one doesn't turn the joke into nagging.
abstract final class FoodJokePicker {
  /// [meals] are the meals of [day], in the order they were written down.
  /// Null when there is nothing to joke about.
  static FoodJoke? jokeOf(Iterable<DiaryMeal> meals, {required DateTime day}) {
    for (final meal in meals) {
      final problem = _problemOf(meal.dish);
      if (problem == null) continue;

      return (meal: meal, problem: problem, dayNumber: _numberOf(day));
    }

    return null;
  }

  static HealthProblem? _problemOf(DiaryDish dish) {
    return switch (dish) {
      RecipeDiaryDish(:final recipe) => HealthyCheck.problemOf(recipe),
      OwnDiaryDish(:final summary) => HealthyCheck.excessOf(
        summary.lines,
        servings: summary.meal.servings,
      ),
      // A food's usual portion, so a few squares of chocolate count.
      FoodDiaryDish(:final ingredient) => HealthyCheck.excessOf([
        RecipeIngredient(
          ingredient: ingredient,
          amount: SnackPortions.defaultAmount(ingredient),
        ),
      ], servings: 1),
    };
  }

  // Counted in UTC, where every day has 24 hours.
  static int _numberOf(DateTime day) {
    final date = DateTime.utc(day.year, day.month, day.day);

    return date.millisecondsSinceEpoch ~/ Duration.millisecondsPerDay;
  }
}
