import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/basket/domain/entities/basket_entry.dart';
import 'package:mise/features/basket/domain/services/shopping_list_builder.dart';
import 'package:mise/features/recipes/domain/entities/ingredient_unit.dart';
import 'package:mise/features/recipes/domain/entities/recipe_ingredient.dart';

import '../../../recipes/domain/recipe_builders.dart';

void main() {
  final plov = testRecipe(
    id: 'plov',
    servings: 4,
    ingredients: [
      RecipeIngredient(ingredient: testIngredient(), amount: 400),
      RecipeIngredient(
        ingredient: testIngredient(id: 'onion', unit: IngredientUnit.piece),
        amount: 1,
      ),
      RecipeIngredient(ingredient: testIngredient(id: 'ghee'), amount: 150),
    ],
  );
  final soup = testRecipe(
    id: 'soup',
    ingredients: [
      RecipeIngredient(
        ingredient: testIngredient(id: 'onion', unit: IngredientUnit.piece),
        amount: 1,
      ),
    ],
  );

  BasketEntry entry(String recipeId, List<String> ids, {int servings = 4}) {
    return BasketEntry(
      recipeId: recipeId,
      servings: servings,
      ingredientIds: ids,
    );
  }

  test('lists only the chosen ingredients, in the order of the recipe', () {
    final groups = ShoppingListBuilder.groups(
      [
        entry('plov', ['ghee', 'rice']),
      ],
      [soup, plov],
    );

    expect(groups.single.recipe, plov);
    expect(groups.single.items.map((item) => item.ingredient.id), [
      'rice',
      'ghee',
    ]);
  });

  test('scales amounts to the servings in the basket', () {
    final groups = ShoppingListBuilder.groups(
      [
        entry('plov', ['rice', 'onion'], servings: 6),
      ],
      [plov],
    );

    expect(groups.single.servings, 6);
    expect(groups.single.items.map((item) => item.amount), [600, 1.5]);
  });

  test('the same ingredient in two recipes is two items, ticked apart', () {
    final groups = ShoppingListBuilder.groups(
      [
        entry('plov', ['onion']).withToggled('onion'),
        entry('soup', ['onion'], servings: 1),
      ],
      [plov, soup],
    );

    final items = groups.expand((group) => group.items);
    expect(items.map((item) => item.recipeId), ['plov', 'soup']);
    expect(items.map((item) => item.isBought), [true, false]);
  });

  test('skips unknown recipes and recipes with nothing to buy', () {
    final groups = ShoppingListBuilder.groups(
      [
        entry('gone', ['rice']),
        entry('plov', ['unknown']),
      ],
      [plov],
    );

    expect(groups, isEmpty);
  });
}
