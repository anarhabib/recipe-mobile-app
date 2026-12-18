import 'package:mise/features/basket/domain/entities/basket_entry.dart';
import 'package:mise/features/basket/domain/entities/shopping_item.dart';
import 'package:mise/features/basket/domain/services/purchase_planner.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/services/serving_scaler.dart';

/// Turns what the basket stores into one shopping list for all recipes.
abstract final class ShoppingListBuilder {
  /// One item per ingredient, in the order the recipes first need them.
  ///
  /// Skips entries whose recipe is gone, and things nobody buys (water).
  static List<ShoppingItem> items(
    List<BasketEntry> entries,
    List<Recipe> recipes,
  ) {
    final recipesById = {for (final recipe in recipes) recipe.id: recipe};
    final needs = <String, _Need>{};

    for (final entry in entries) {
      final recipe = recipesById[entry.recipeId];
      if (recipe != null) _addNeeds(needs, entry, recipe);
    }

    return [for (final need in needs.values) need.toItem()];
  }

  /// Adds one recipe's amounts, unrounded: rounding each recipe first would
  /// count the rounding twice.
  static void _addNeeds(
    Map<String, _Need> needs,
    BasketEntry entry,
    Recipe recipe,
  ) {
    for (final line in recipe.ingredients) {
      final ingredient = line.ingredient;
      if (!ingredient.isShoppable) continue;
      if (!entry.ingredientIds.contains(ingredient.id)) continue;

      final amount = ServingScaler.scale(
        line.amount,
        from: recipe.servings,
        to: entry.servings,
      );
      needs
          .putIfAbsent(ingredient.id, () => _Need(ingredient))
          .add(
            recipe,
            amount,
            isBought: entry.boughtIds.contains(ingredient.id),
          );
    }
  }
}

/// Collects how much of one ingredient all recipes need.
class _Need {
  new(this._ingredient);

  final Ingredient _ingredient;
  final List<Recipe> _recipes = [];
  double _total = 0;
  double _ticked = 0;

  void add(Recipe recipe, double amount, {required bool isBought}) {
    _recipes.add(recipe);
    _total += amount;
    if (isBought) _ticked += amount;
  }

  /// A recipe added after the shopping may need more of something bought.
  /// The tick stays when the bought pack is enough for both, and otherwise
  /// only the missing part is on the list.
  ShoppingItem toItem() {
    final atHome = PurchasePlanner.boughtFor(_ingredient, _ticked);
    final isBought = PurchasePlanner.isEnough(atHome, needs: _total);
    final missing = isBought ? _total : _total - atHome;

    return ShoppingItem(
      ingredient: _ingredient,
      needed: ServingScaler.rounded(missing, _ingredient.unit),
      purchase: PurchasePlanner.plan(_ingredient, missing),
      recipes: List.unmodifiable(_recipes),
      isBought: isBought,
    );
  }
}
