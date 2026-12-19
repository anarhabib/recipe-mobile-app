import 'package:mise/core/l10n/localized_text.dart';
import 'package:mise/core/l10n/search_key.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/entities/search_criteria.dart';
import 'package:mise/features/recipes/domain/services/category_filter.dart';
import 'package:mise/features/recipes/domain/services/nutrition_calculator.dart';

/// Finds recipes by dish, ingredient or kitchen, narrowed by filters.
abstract final class RecipeSearch {
  static final _spaces = RegExp(r'\s+');

  /// The [recipes] that fit [criteria]: first the ones whose name has every
  /// typed word, then the ones found by an ingredient or a kitchen. Inside
  /// both groups they keep the order of [recipes].
  ///
  /// Every language is searched, because people mix them.
  static List<Recipe> find(
    List<Recipe> recipes,
    SearchCriteria criteria, {
    List<Kitchen> kitchens = const [],
  }) {
    final words = criteria.query.trim().split(_spaces);
    final kitchenById = {for (final kitchen in kitchens) kitchen.id: kitchen};
    final byName = <Recipe>[];
    final byContent = <Recipe>[];

    for (final recipe in _filtered(recipes, criteria)) {
      final name = _textsOf([recipe.title]);
      final content = [
        ...name,
        ..._contentOf(recipe, kitchenById[recipe.kitchenId]),
      ];

      if (_hasAll(name, words)) {
        byName.add(recipe);
      } else if (_hasAll(content, words)) {
        byContent.add(recipe);
      }
    }

    return [...byName, ...byContent];
  }

  static Iterable<Recipe> _filtered(
    List<Recipe> recipes,
    SearchCriteria criteria,
  ) {
    final SearchCriteria(:category, :kitchenId, :maxCalories, :diets) =
        criteria;
    final inCategory = category == null
        ? recipes
        : CategoryFilter.recipesFor(recipes, category);

    return inCategory.where(
      (recipe) =>
          (kitchenId == null || recipe.kitchenId == kitchenId) &&
          (maxCalories == null || _caloriesOf(recipe) <= maxCalories) &&
          recipe.diets.containsAll(diets),
    );
  }

  /// Rounded like on the cards, so a card that says 500 is under 500.
  static int _caloriesOf(Recipe recipe) {
    return NutritionCalculator.perServing(recipe).calories.round();
  }

  /// Everything but the name. Nobody looks for a dish with water, and `su`
  /// is also how sumac starts.
  static List<String> _contentOf(Recipe recipe, Kitchen? kitchen) {
    return _textsOf([
      ?kitchen?.name,
      ?kitchen?.shortName,
      for (final line in recipe.ingredients)
        if (line.ingredient.isShoppable) line.ingredient.name,
    ]);
  }

  static List<String> _textsOf(List<LocalizedText> texts) {
    return [
      for (final text in texts) ...[text.az, ?text.ru, ?text.en],
    ];
  }

  static bool _hasAll(List<String> texts, List<String> words) {
    return words.every(
      (word) => texts.any((text) => matchesSearch(text, word)),
    );
  }
}
