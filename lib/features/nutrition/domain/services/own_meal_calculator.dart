import 'package:mise/features/nutrition/domain/entities/own_meal.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal_summary.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';
import 'package:mise/features/recipes/domain/entities/recipe_ingredient.dart';
import 'package:mise/features/recipes/domain/services/main_ingredients.dart';
import 'package:mise/features/recipes/domain/services/nutrition_calculator.dart';

/// Works out an own meal's numbers from its ingredients.
abstract final class OwnMealCalculator {
  /// At most this many colors stand in for the photo.
  static const _colorCount = 3;

  /// [meal] with its ingredients looked up in [ingredientsById]. A line
  /// whose ingredient the server no longer has is left out of the numbers,
  /// but stays in the meal.
  static OwnMealSummary summarize(
    OwnMeal meal,
    Map<String, Ingredient> ingredientsById,
  ) {
    final lines = [
      for (final line in meal.lines)
        if (ingredientsById[line.ingredientId] case final ingredient?)
          RecipeIngredient(ingredient: ingredient, amount: line.amount),
    ];
    final perServing = NutritionCalculator.perServingOf(
      lines,
      servings: meal.servings,
    );
    final icons = MainIngredients.iconsOfLines(lines, count: 1);

    return OwnMealSummary(
      meal: meal,
      lines: lines,
      perServing: perServing,
      total: NutritionCalculator.scaled(perServing, meal.servings.toDouble()),
      isApproximate:
          meal.isEstimate || lines.any((line) => line.ingredient.isApproximate),
      colors: _colorsOf(lines),
      icon: icons.isEmpty ? null : icons.first,
    );
  }

  /// The tints of the heaviest ingredients, each once.
  static List<int> _colorsOf(List<RecipeIngredient> lines) {
    final heaviestFirst = [...lines]
      ..sort((one, other) => _gramsOf(other).compareTo(_gramsOf(one)));

    return {for (final line in heaviestFirst) line.ingredient.color}
        .take(_colorCount)
        .toList();
  }

  static double _gramsOf(RecipeIngredient line) {
    return line.amount * line.ingredient.gramsPerUnit;
  }
}
