import 'package:nush/features/recipes/domain/entities/nutrition.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/recipe_ingredient.dart';

/// Adds up a recipe's nutrition from its ingredients.
abstract final class NutritionCalculator {
  /// Energy and nutrients in one serving of [recipe].
  ///
  /// Each ingredient's amount is turned into grams with its `gramsPerUnit`,
  /// then its per-100 g values are scaled to those grams. The total is
  /// shared between the recipe's servings.
  static Nutrition perServing(Recipe recipe) {
    return perServingOf(recipe.ingredients, servings: recipe.servings);
  }

  /// Energy and nutrients in one of [servings] made from [lines]. Own meals
  /// are added up the same way as recipes.
  static Nutrition perServingOf(
    Iterable<RecipeIngredient> lines, {
    required int servings,
  }) {
    var calories = 0.0;
    var protein = 0.0;
    var carbs = 0.0;
    var fat = 0.0;
    var fiber = 0.0;

    for (final line in lines) {
      final ingredient = line.ingredient;
      final share = line.amount * ingredient.gramsPerUnit / 100;
      final per100g = ingredient.nutritionPer100g;

      calories += per100g.calories * share;
      protein += per100g.protein * share;
      carbs += per100g.carbs * share;
      fat += per100g.fat * share;
      fiber += per100g.fiber * share;
    }

    return Nutrition(
      calories: calories / servings,
      protein: protein / servings,
      carbs: carbs / servings,
      fat: fat / servings,
      fiber: fiber / servings,
    );
  }

  /// [nutrition] times [factor]: the servings eaten, for example.
  static Nutrition scaled(Nutrition nutrition, double factor) {
    return Nutrition(
      calories: nutrition.calories * factor,
      protein: nutrition.protein * factor,
      carbs: nutrition.carbs * factor,
      fat: nutrition.fat * factor,
      fiber: nutrition.fiber * factor,
    );
  }
}
