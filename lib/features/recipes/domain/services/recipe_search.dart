import 'package:nush/core/l10n/localized_text.dart';
import 'package:nush/core/l10n/search_key.dart';
import 'package:nush/features/recipes/domain/entities/kitchen.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/search_criteria.dart';
import 'package:nush/features/recipes/domain/services/category_filter.dart';
import 'package:nush/features/recipes/domain/services/nutrition_calculator.dart';

/// Finds recipes by dish, ingredient or kitchen, narrowed by filters.
abstract final class RecipeSearch {
  /// The texts of each recipe as search compares them. Making them is by far
  /// the slowest part, so it is done once and not at every typed letter.
  static final _nameKeys = Expando<String>();
  static final _contentKeys = Expando<String>();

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
    // The space in front lets a word match only from its start.
    final words = [
      for (final word in searchKey(criteria.query).split(' ')) ' $word',
    ];
    final kitchenById = {for (final kitchen in kitchens) kitchen.id: kitchen};
    final byName = <Recipe>[];
    final byContent = <Recipe>[];

    for (final recipe in _filtered(recipes, criteria)) {
      final name = _nameKeys[recipe] ??= _keyOf([recipe.title]);

      if (words.every(name.contains)) {
        byName.add(recipe);
        continue;
      }

      final kitchen = _kitchenKeyOf(kitchenById[recipe.kitchenId]);
      final content = _contentKeys[recipe] ??= _contentKeyOf(recipe);
      final all = '$name$kitchen$content';
      if (words.every(all.contains)) byContent.add(recipe);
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

  /// The ingredients. Nobody looks for a dish with water, and `su` is also
  /// how sumac starts.
  static String _contentKeyOf(Recipe recipe) {
    return _keyOf([
      for (final line in recipe.ingredients)
        if (line.ingredient.isShoppable) line.ingredient.name,
    ]);
  }

  static String _kitchenKeyOf(Kitchen? kitchen) {
    if (kitchen == null) return '';

    return _contentKeys[kitchen] ??= _keyOf([kitchen.name, kitchen.shortName]);
  }

  /// All languages in one text, each word with a space in front.
  static String _keyOf(List<LocalizedText> texts) {
    return [
      for (final text in texts)
        for (final value in [text.az, ?text.ru, ?text.en])
          ' ${searchKey(value)}',
    ].join();
  }
}
