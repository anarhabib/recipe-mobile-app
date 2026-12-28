import 'package:nush/features/nutrition/domain/entities/own_meal_line.dart';

/// Ingredients close enough that a photo can take one for another, so both in
/// one meal may count the same food twice. Oils are not here: ours replaces
/// the photo's one. The groups were agreed with Anar (2026-12-28).
abstract final class SimilarIngredients {
  static const groups = <List<String>>[
    ..._meats,
    ..._starches,
    ..._dairyAndFish,
    ..._rawAndCooked,
  ];

  static const _meats = [
    [
      'minced-beef',
      'fatty-minced-beef',
      'minced-lamb',
      'minced-chicken',
      'minced-turkey',
    ],
    [
      'veal',
      'lean-beef',
      'beef-steak',
      'beef-ribs',
      'lean-lamb',
      'lamb-shoulder',
      'lamb-ribs',
      'pork',
    ],
    [
      'chicken-breast',
      'cooked-chicken-breast',
      'chicken-thigh',
      'chicken-drumstick',
      'chicken-wings',
      'chicken-with-skin',
      'turkey-breast',
      'turkey-thigh',
    ],
  ];

  static const _starches = [
    [
      'basmati-rice',
      'long-grain-rice',
      'medium-grain-rice',
      'sushi-rice',
      'brown-rice',
      'cooked-rice',
      'cooked-brown-rice',
    ],
    [
      'flour',
      'whole-wheat-flour',
      'corn-flour',
      'rice-flour',
      'rye-flour',
      'chickpea-flour',
    ],
    [
      'pasta',
      'whole-wheat-pasta',
      'cooked-pasta',
      'egg-noodles',
      'rice-noodles',
      'soba-noodles',
      'somen-noodles',
    ],
  ];

  static const _dairyAndFish = [
    [
      'feta',
      'motal',
      'suluguni',
      'mozzarella',
      'parmesan',
      'pecorino',
      'cheddar',
      'gouda',
      'edam',
      'swiss-cheese',
      'processed-cheese',
      'cream-cheese',
      'goat-cheese',
      'blue-cheese',
      'brie',
      'camembert',
      'ricotta',
      'queso-fresco',
    ],
    ['yogurt', 'strained-yogurt', 'low-fat-yogurt', 'fruit-yogurt'],
    ['sour-cream', 'heavy-cream', 'light-cream', 'kaymak'],
    [
      'carp',
      'catfish',
      'cod',
      'flounder',
      'grey-mullet',
      'halibut',
      'herring',
      'pickled-herring',
      'kutum',
      'mackerel',
      'pike',
      'pollock',
      'salmon',
      'smoked-salmon',
      'sea-bass',
      'sturgeon',
      'tilapia',
      'trout',
      'tuna',
      'canned-tuna',
      'tuna-in-oil',
      'canned-sardines',
      'anchovies',
      'kilka',
    ],
  ];

  static const _rawAndCooked = [
    ['buckwheat', 'cooked-buckwheat'],
    ['bulgur', 'cooked-bulgur'],
    ['couscous', 'cooked-couscous'],
    ['green-lentils', 'red-lentils', 'cooked-lentils'],
    ['dry-chickpeas', 'chickpeas'],
    ['dry-kidney-beans', 'kidney-beans'],
    ['dry-white-beans', 'white-beans'],
    ['oats', 'cooked-oats'],
    ['quinoa', 'cooked-quinoa'],
    ['millet', 'cooked-millet'],
    ['pearl-barley', 'cooked-pearl-barley'],
    ['split-peas', 'cooked-split-peas'],
    ['mung-beans', 'cooked-mung-beans'],
    ['eggs', 'boiled-egg'],
    ['potato', 'boiled-potato'],
  ];

  /// The lines of [lines] to point out, each with the one it is like: a food
  /// that only the photo saw, beside a similar one from our recipe.
  static Map<String, String> between(
    List<OwnMealLine> lines, {
    required List<OwnMealLine> photo,
    required List<OwnMealLine> ours,
  }) {
    final seen = {for (final line in photo) line.ingredientId};
    final ourIds = {for (final line in ours) line.ingredientId};
    final ids = [for (final line in lines) line.ingredientId];
    final marks = <String, String>{};

    for (final id in ids) {
      if (!seen.contains(id) || ourIds.contains(id)) continue;

      final other = ids
          .where((other) => ourIds.contains(other) && _isLike(id, other))
          .firstOrNull;
      if (other == null) continue;

      marks[id] = other;
      marks.putIfAbsent(other, () => id);
    }

    return marks;
  }

  static bool _isLike(String id, String other) {
    return groups.any((group) => group.contains(id) && group.contains(other));
  }
}
