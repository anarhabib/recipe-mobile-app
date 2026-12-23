import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/pantry_gap.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';

/// Finds what can be cooked with the ingredients at home. The pantry knows
/// no amounts, so neither does this.
abstract final class PantryMatch {
  /// A recipe is almost ready when at most this many ingredients are missing.
  static const maxMissing = 2;

  /// Nearly every kitchen has these, so a recipe is shown without them too
  /// (Anar, 2026-12-22). Tap water is one as well: it is never bought.
  /// Butter, ghee and sesame oil are not: they give a dish its taste.
  static const basicIds = {
    'salt',
    'sugar',
    'black-pepper',
    'sunflower-oil',
    'olive-oil',
    'corn-oil',
    'rapeseed-oil',
  };

  /// How many of [recipe]'s ingredients are not in [pantryIds], without the
  /// basics and tap water.
  static int missingCount(Recipe recipe, Set<String> pantryIds) {
    return _idsOf(recipe).difference(pantryIds).length;
  }

  /// The basics of [recipe] that are not in [pantryIds].
  static List<Ingredient> missingBasics(Recipe recipe, Set<String> pantryIds) {
    return {
      for (final line in recipe.ingredients)
        if (basicIds.contains(line.ingredient.id) &&
            !pantryIds.contains(line.ingredient.id))
          line.ingredient,
    }.toList();
  }

  static PantryGap gapOf(Recipe recipe, Set<String> pantryIds) => (
    count: missingCount(recipe, pantryIds),
    basics: missingBasics(recipe, pantryIds),
  );

  /// The [recipes] that can be cooked now: nothing but basics is missing.
  static List<Recipe> ready(List<Recipe> recipes, Set<String> pantryIds) {
    return _missing(0, recipes, pantryIds);
  }

  /// The [recipes] that miss only one or two ingredients, the fewest first.
  /// Recipes with the same number keep the order of [recipes].
  static List<Recipe> almostReady(List<Recipe> recipes, Set<String> pantryIds) {
    // Collected number by number, because Dart's sort may mix up equals.
    return [
      for (var count = 1; count <= maxMissing; count++)
        ..._missing(count, recipes, pantryIds),
    ];
  }

  static List<Recipe> _missing(
    int count,
    List<Recipe> recipes,
    Set<String> pantryIds,
  ) {
    return [
      for (final recipe in recipes)
        if (_hasAny(recipe, pantryIds) &&
            missingCount(recipe, pantryIds) == count)
          recipe,
    ];
  }

  /// A short recipe with nothing at home is no suggestion.
  static bool _hasAny(Recipe recipe, Set<String> pantryIds) {
    return _idsOf(recipe).any(pantryIds.contains);
  }

  static Set<String> _idsOf(Recipe recipe) {
    return {
      for (final line in recipe.ingredients)
        if (line.ingredient.isShoppable &&
            !basicIds.contains(line.ingredient.id))
          line.ingredient.id,
    };
  }
}
