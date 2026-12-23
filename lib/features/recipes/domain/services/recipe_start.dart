import 'package:nush/features/basket/domain/entities/basket_entry.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';

/// How Recipe detail opens: for how many people, what is ticked as at home,
/// and whether the rest is in the basket.
typedef RecipeStartState = ({int servings, Set<String> haveIds, bool inBasket});

/// Works out how a recipe opens from what the app has saved.
abstract final class RecipeStart {
  /// A recipe that is in [basket] opens as it was added. Any other starts
  /// with its [pantryIds] ticked, also one whose shopping is finished: the
  /// next time it has to be bought again.
  static RecipeStartState of(
    Recipe recipe, {
    required Set<String> pantryIds,
    required List<BasketEntry> basket,
  }) {
    final ids = {for (final line in recipe.ingredients) line.ingredient.id};
    final entry = basket
        .where((entry) => entry.recipeId == recipe.id)
        .firstOrNull;

    if (entry == null || entry.isFinished) {
      return (
        servings: recipe.servings,
        haveIds: ids.intersection(pantryIds),
        inBasket: false,
      );
    }

    // Water is never in the basket, which doesn't mean it was ticked.
    final shoppable = {
      for (final line in recipe.ingredients)
        if (line.ingredient.isShoppable) line.ingredient.id,
    };

    return (
      servings: entry.servings,
      haveIds: {
        ...shoppable.difference(entry.ingredientIds.toSet()),
        ...ids.difference(shoppable).intersection(pantryIds),
      },
      inBasket: true,
    );
  }
}
