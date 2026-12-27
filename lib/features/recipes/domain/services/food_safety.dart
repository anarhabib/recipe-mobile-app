import 'package:nush/features/recipes/domain/entities/food_check.dart';
import 'package:nush/features/recipes/domain/entities/food_preferences.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/user_recipe_id.dart';
import 'package:nush/features/recipes/domain/services/optional_ingredients.dart';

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

  /// Whether an AI idea with [check] is held back. Every idea is unchecked,
  /// so here only a "may contain" counts as doubt.
  static bool holdsBack(FoodCheck check, FoodPreferences preferences) {
    if (check.isExcluded) return true;

    return preferences.hidesUncertain && check.mayContain.isNotEmpty;
  }

  /// The ids of the [ingredients] that no AI idea may use.
  static Set<String> avoidedIds(
    Iterable<Ingredient> ingredients,
    FoodPreferences preferences,
  ) {
    return {
      for (final it in ingredients)
        if (holdsBack(checkIngredients([it], preferences), preferences)) it.id,
    };
  }

  /// The ingredient to cook without, when that alone takes away everything
  /// sure that the user doesn't want. Null when nothing needs leaving out or
  /// it wouldn't be enough.
  static Ingredient? leaveOut(Recipe recipe, FoodPreferences preferences) {
    final id = optionalIngredients[recipe.id];
    if (id == null || !check(recipe, preferences).isExcluded) return null;

    Ingredient? optional;
    final others = <Ingredient>[];
    for (final line in recipe.ingredients) {
      if (line.ingredient.id == id) {
        optional = line.ingredient;
      } else {
        others.add(line.ingredient);
      }
    }
    if (checkIngredients(others, preferences).isExcluded) return null;

    return optional;
  }

  /// Whether the dish may be offered to the user. With [canLeaveOut], also
  /// one that suits them without an optional ingredient: only where the
  /// screen says so.
  static bool isOffered(
    Recipe recipe,
    FoodPreferences preferences, {
    bool canLeaveOut = true,
  }) {
    var result = check(recipe, preferences);
    final left = canLeaveOut ? leaveOut(recipe, preferences) : null;
    if (left != null) {
      result = checkIngredients([
        for (final line in recipe.ingredients)
          if (line.ingredient != left) line.ingredient,
      ], preferences);
    }
    if (result.isExcluded) return false;

    return !preferences.hidesUncertain || !result.isUncertain;
  }

  static List<Recipe> offered(
    List<Recipe> recipes,
    FoodPreferences preferences, {
    bool canLeaveOut = true,
  }) {
    if (preferences.isEmpty) return recipes;

    return [
      for (final recipe in recipes)
        if (isOffered(recipe, preferences, canLeaveOut: canLeaveOut)) recipe,
    ];
  }
}
