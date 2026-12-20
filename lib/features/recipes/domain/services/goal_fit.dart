import 'package:mise/features/recipes/domain/entities/nutrition.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/services/nutrition_calculator.dart';

/// Chooses dishes that fit what is left of the day's goals.
///
/// A dish fits when one serving has no more kilocalories than are left.
/// The ones that fill more of the protein and fiber still needed come
/// first; between equals, the order of the recipes stays.
abstract final class GoalFit {
  /// Below this many kilocalories left, nothing is suggested: the day is
  /// as good as done.
  static const minCaloriesLeft = 150.0;

  /// The recipes that fit [left], the best first. Empty when [left] is
  /// unknown or the day is as good as done.
  static List<Recipe> suggest(List<Recipe> recipes, Nutrition? left) {
    if (left == null || left.calories < minCaloriesLeft) return const [];

    final scored =
        [
          for (final (index, recipe) in recipes.indexed)
            if (NutritionCalculator.perServing(recipe) case final serving
                when serving.calories <= left.calories)
              (recipe: recipe, score: scoreOf(serving, left), index: index),
        ]..sort(
          (first, second) => first.score == second.score
              ? first.index.compareTo(second.index)
              : second.score.compareTo(first.score),
        );

    return [for (final item in scored) item.recipe];
  }

  /// How much of the protein and fiber still needed one [serving] gives,
  /// from 0 to 2. A nutrient with nothing left adds nothing.
  static double scoreOf(Nutrition serving, Nutrition left) {
    return _shareOf(serving.protein, left.protein) +
        _shareOf(serving.fiber, left.fiber);
  }

  static double _shareOf(double amount, double left) {
    if (left <= 0) return 0;

    return (amount / left).clamp(0, 1).toDouble();
  }

  /// What is left when [eaten] is taken from [goals]. Nothing goes below
  /// zero.
  static Nutrition leftOf(Nutrition goals, Nutrition eaten) {
    double minus(double goal, double done) => goal > done ? goal - done : 0;

    return Nutrition(
      calories: minus(goals.calories, eaten.calories),
      protein: minus(goals.protein, eaten.protein),
      carbs: minus(goals.carbs, eaten.carbs),
      fat: minus(goals.fat, eaten.fat),
      fiber: minus(goals.fiber, eaten.fiber),
    );
  }
}
