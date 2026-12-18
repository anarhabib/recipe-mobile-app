import 'package:mise/features/recipes/domain/entities/recipe.dart';

/// Finds what can be cooked with the ingredients at home. The pantry knows
/// no amounts, so neither does this.
abstract final class PantryMatch {
  /// A recipe is suggested when at most this many ingredients are missing.
  static const maxMissing = 3;

  /// How many of [recipe]'s ingredients are not in [pantryIds]. Tap water is
  /// never missing.
  static int missingCount(Recipe recipe, Set<String> pantryIds) {
    return _idsOf(recipe).difference(pantryIds).length;
  }

  /// The [recipes] that are close enough to cook: the ones with nothing
  /// missing first, then the ones with the fewest missing. Recipes with the
  /// same number keep the order of [recipes].
  static List<Recipe> closestFirst(
    List<Recipe> recipes,
    Set<String> pantryIds,
  ) {
    // Collected number by number, because Dart's sort may mix up equals.
    return [
      for (var missing = 0; missing <= maxMissing; missing++)
        for (final recipe in recipes)
          if (_hasAny(recipe, pantryIds) &&
              missingCount(recipe, pantryIds) == missing)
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
        if (line.ingredient.isShoppable) line.ingredient.id,
    };
  }
}
