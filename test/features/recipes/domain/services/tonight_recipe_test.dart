import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/recipes/domain/services/tonight_recipe.dart';

import '../recipe_builders.dart';

void main() {
  group('TonightRecipe.pick', () {
    final recipes = [
      testRecipe(id: 'plov'),
      testRecipe(id: 'gnocchi', kitchenId: 'it'),
      testRecipe(id: 'qutab'),
    ];

    test("picks the kitchen's first recipe", () {
      expect(TonightRecipe.pick(recipes, 'az')?.id, 'plov');
      expect(TonightRecipe.pick(recipes, 'it')?.id, 'gnocchi');
    });

    test('is null for a kitchen without recipes', () {
      expect(TonightRecipe.pick(recipes, 'jp'), isNull);
    });
  });
}
