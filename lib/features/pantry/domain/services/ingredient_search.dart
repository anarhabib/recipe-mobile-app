import 'package:mise/core/l10n/alphabet_order.dart';
import 'package:mise/core/l10n/search_key.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';

/// Finds ingredients by name for the pantry.
abstract final class IngredientSearch {
  /// The [ingredients] whose name has a word that starts with [query], in
  /// alphabetical order. An empty query gives all of them.
  ///
  /// Every language is searched, because people mix them: `соль` finds Duz.
  /// The order is by the names the user sees, in [languageCode].
  static List<Ingredient> find(
    List<Ingredient> ingredients, {
    required String query,
    required String languageCode,
  }) {
    return [
      for (final ingredient in ingredients)
        if (_matches(ingredient, query)) ingredient,
    ]..sort(
      (first, second) => compareInAlphabet(
        first.name.resolve(languageCode),
        second.name.resolve(languageCode),
        languageCode,
      ),
    );
  }

  static bool _matches(Ingredient ingredient, String query) {
    final name = ingredient.name;

    return [
      name.az,
      ?name.ru,
      ?name.en,
    ].any((text) => matchesSearch(text, query));
  }
}
