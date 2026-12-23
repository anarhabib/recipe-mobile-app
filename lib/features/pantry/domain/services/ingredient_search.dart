import 'package:mise/core/l10n/alphabet_order.dart';
import 'package:mise/core/l10n/search_key.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';

/// Finds ingredients by name.
abstract final class IngredientSearch {
  /// The [ingredients] whose name has a word that starts with [query], in
  /// alphabetical order. An empty query gives all of them.
  /// Those with an id in [first] lead, in that order.
  ///
  /// Every language is searched, because people mix them: `соль` finds Duz.
  /// The order is by the names the user sees, in [languageCode].
  static List<Ingredient> find(
    List<Ingredient> ingredients, {
    required String query,
    required String languageCode,
    List<String> first = const [],
  }) {
    int rank(Ingredient ingredient) {
      final index = first.indexOf(ingredient.id);

      return index < 0 ? first.length : index;
    }

    return [
      for (final ingredient in ingredients)
        if (_matches(ingredient, query)) ingredient,
    ]..sort((one, other) {
      final byRank = rank(one).compareTo(rank(other));
      if (byRank != 0) return byRank;

      return compareInAlphabet(
        one.name.resolve(languageCode),
        other.name.resolve(languageCode),
        languageCode,
      );
    });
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
