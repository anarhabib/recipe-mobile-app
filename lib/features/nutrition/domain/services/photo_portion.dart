import 'package:nush/features/nutrition/domain/entities/own_meal_line.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';

/// The amounts behind a meal judged from a photo.
abstract final class PhotoPortion {
  /// One serving of [recipe], as lines of an own meal.
  static List<OwnMealLine> ofRecipe(Recipe recipe) {
    return [
      for (final line in recipe.ingredients)
        OwnMealLine(
          ingredientId: line.ingredient.id,
          amount: line.amount / recipe.servings,
        ),
    ];
  }

  /// What [lines] weigh together, in grams.
  static double grams(
    List<OwnMealLine> lines,
    Map<String, Ingredient> ingredientsById,
  ) {
    var total = 0.0;
    for (final line in lines) {
      final ingredient = ingredientsById[line.ingredientId];
      total += line.amount * (ingredient?.gramsPerUnit ?? 0);
    }

    return total;
  }
}
