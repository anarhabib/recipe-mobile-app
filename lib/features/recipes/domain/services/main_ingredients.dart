import 'package:nush/features/recipes/domain/entities/ingredient_icon.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/recipe_ingredient.dart';

/// Finds what a dish is mostly made of.
abstract final class MainIngredients {
  /// The icons of [recipe]'s heaviest ingredients, each icon once and at most
  /// [count] of them. Tap water says nothing about a dish, so it is left out.
  static List<IngredientIcon> iconsOf(Recipe recipe, {int count = 3}) {
    return iconsOfLines(recipe.ingredients, count: count);
  }

  /// The same for any ingredient [lines], such as an own meal's.
  static List<IngredientIcon> iconsOfLines(
    Iterable<RecipeIngredient> lines, {
    int count = 3,
  }) {
    final weighed = [
      for (final line in lines)
        if (line.ingredient.isShoppable)
          (
            icon: line.ingredient.icon,
            grams: line.amount * line.ingredient.gramsPerUnit,
          ),
    ]..sort((one, other) => other.grams.compareTo(one.grams));

    return {for (final line in weighed) line.icon}.take(count).toList();
  }
}
