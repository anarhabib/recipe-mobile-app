import 'package:mise/features/recipes/domain/entities/recipe.dart';

/// Chooses the recipe Discover suggests for tonight.
abstract final class TonightRecipe {
  /// The first recipe of the kitchen with [kitchenId], in the order of
  /// [recipes], or null when the kitchen has none.
  static Recipe? pick(List<Recipe> recipes, String kitchenId) {
    for (final recipe in recipes) {
      if (recipe.kitchenId == kitchenId) return recipe;
    }

    return null;
  }
}
