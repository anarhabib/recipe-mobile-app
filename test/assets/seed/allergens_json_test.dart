import 'package:flutter_test/flutter_test.dart';

import 'seed_json.dart';

/// The 14 allergens that EU food labels have to name.
const _allergens = {
  'gluten',
  'crustaceans',
  'eggs',
  'fish',
  'peanuts',
  'soy',
  'milk',
  'tree_nuts',
  'celery',
  'mustard',
  'sesame',
  'sulphites',
  'lupin',
  'molluscs',
};

void main() {
  test('every ingredient says which allergens it has', () async {
    final ingredients = [
      ...listOf(await loadSeed(), 'ingredients'),
      ...await loadMoreIngredients(),
    ];

    for (final ingredient in ingredients) {
      final id = ingredient['id'];

      expect(ingredient, contains('allergens'), reason: '$id');

      final sure = stringsOf(ingredient, 'allergens').toSet();
      final maybe = ingredient.containsKey('may_contain')
          ? stringsOf(ingredient, 'may_contain').toSet()
          : <String>{};

      expect(
        _allergens.containsAll({...sure, ...maybe}),
        isTrue,
        reason: '$id has an unknown allergen',
      );
      expect(sure.intersection(maybe), isEmpty, reason: '$id');
    }
  });
}
