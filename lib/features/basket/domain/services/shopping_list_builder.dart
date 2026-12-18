import 'package:mise/features/basket/domain/entities/basket_entry.dart';
import 'package:mise/features/basket/domain/entities/basket_group.dart';
import 'package:mise/features/basket/domain/entities/basket_item.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/services/serving_scaler.dart';

/// Turns what the basket stores into a shopping list with real amounts.
abstract final class ShoppingListBuilder {
  /// One group per entry, in the same order. Entries whose recipe is gone,
  /// or that have nothing left to buy, are skipped.
  static List<BasketGroup> groups(
    List<BasketEntry> entries,
    List<Recipe> recipes,
  ) {
    final recipesById = {for (final recipe in recipes) recipe.id: recipe};
    final groups = <BasketGroup>[];

    for (final entry in entries) {
      final recipe = recipesById[entry.recipeId];
      if (recipe == null) continue;

      final items = _itemsOf(entry, recipe);
      if (items.isEmpty) continue;

      groups.add(
        BasketGroup(recipe: recipe, servings: entry.servings, items: items),
      );
    }

    return groups;
  }

  /// In the recipe's own order, scaled to the entry's servings.
  static List<BasketItem> _itemsOf(BasketEntry entry, Recipe recipe) {
    return [
      for (final line in recipe.ingredients)
        if (entry.ingredientIds.contains(line.ingredient.id))
          BasketItem(
            recipeId: recipe.id,
            ingredient: line.ingredient,
            amount: ServingScaler.scaledAmount(
              line.amount,
              line.ingredient.unit,
              from: recipe.servings,
              to: entry.servings,
            ),
            isBought: entry.boughtIds.contains(line.ingredient.id),
          ),
    ];
  }
}
