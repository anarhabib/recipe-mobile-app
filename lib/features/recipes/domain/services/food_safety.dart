import 'package:nush/features/recipes/domain/entities/food_check.dart';
import 'package:nush/features/recipes/domain/entities/food_preferences.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/user_recipe_id.dart';

/// Decides from the ingredients alone whether a dish suits the user. The
/// diet tags written by hand are never trusted for it.
abstract final class FoodSafety {
  static FoodCheck check(Recipe recipe, FoodPreferences preferences) {
    return checkIngredients(
      [for (final line in recipe.ingredients) line.ingredient],
      preferences,
      isUnchecked: UserRecipeId.isUsers(recipe.id),
    );
  }

  /// [isUnchecked] is for dishes that a person or the AI wrote.
  static FoodCheck checkIngredients(
    Iterable<Ingredient> ingredients,
    FoodPreferences preferences, {
    bool isUnchecked = false,
  }) {
    if (preferences.isEmpty) return const FoodCheck();

    final picked = preferences.allergens;
    final contains = {
      for (final it in ingredients) ...picked.intersection(it.allergens ?? {}),
    };
    final mayContain = {
      for (final it in ingredients) ...picked.intersection(it.mayContain),
    };

    return FoodCheck(
      contains: contains,
      mayContain: mayContain.difference(contains),
      unwantedIds: {
        for (final it in ingredients)
          if (preferences.ingredientIds.contains(it.id)) it.id,
      },
      // A dislike needs no allergen data, an allergy does.
      isUnknown:
          picked.isNotEmpty && ingredients.any((it) => it.allergens == null),
      isUnchecked: picked.isNotEmpty && isUnchecked,
    );
  }

  /// Whether the dish may be offered to the user.
  static bool isOffered(Recipe recipe, FoodPreferences preferences) {
    final result = check(recipe, preferences);
    if (result.isExcluded) return false;

    return !preferences.hidesUncertain || !result.isUncertain;
  }

  static List<Recipe> offered(
    List<Recipe> recipes,
    FoodPreferences preferences,
  ) {
    if (preferences.isEmpty) return recipes;

    return [
      for (final recipe in recipes)
        if (isOffered(recipe, preferences)) recipe,
    ];
  }
}
