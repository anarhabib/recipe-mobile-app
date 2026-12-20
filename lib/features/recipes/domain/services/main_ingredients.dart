import 'package:mise/features/recipes/domain/entities/ingredient_icon.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';

/// Finds what a dish is mostly made of.
abstract final class MainIngredients {
  /// The icons of [recipe]'s heaviest ingredients, each icon once and at most
  /// [count] of them. Tap water says nothing about a dish, so it is left out.
  static List<IngredientIcon> iconsOf(Recipe recipe, {int count = 3}) {
    final lines = [
      for (final line in recipe.ingredients)
        if (line.ingredient.isShoppable)
          (
            icon: line.ingredient.icon,
            grams: line.amount * line.ingredient.gramsPerUnit,
          ),
    ]..sort((one, other) => other.grams.compareTo(one.grams));

    return {for (final line in lines) line.icon}.take(count).toList();
  }
}
