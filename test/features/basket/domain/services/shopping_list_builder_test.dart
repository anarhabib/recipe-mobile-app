import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/basket/domain/entities/basket_entry.dart';
import 'package:nush/features/basket/domain/entities/purchase.dart';
import 'package:nush/features/basket/domain/entities/shopping_item.dart';
import 'package:nush/features/basket/domain/services/shopping_list_builder.dart';
import 'package:nush/features/recipes/domain/entities/pack_kind.dart';
import 'package:nush/features/recipes/domain/entities/recipe_ingredient.dart';
import 'package:nush/features/recipes/domain/entities/sold_as.dart';

import '../../../recipes/domain/recipe_builders.dart';

void main() {
  final rice = testIngredient(
    sold: const SoldAs.inPacks(kind: PackKind.pack, sizes: [500, 900]),
  );
  final ghee = testIngredient(id: 'ghee');
  final water = testIngredient(id: 'water', sold: const SoldAs.never());

  final plov = testRecipe(
    id: 'plov',
    servings: 4,
    ingredients: [
      RecipeIngredient(ingredient: rice, amount: 400),
      RecipeIngredient(ingredient: ghee, amount: 150),
      RecipeIngredient(ingredient: water, amount: 1000),
    ],
  );
  final dolma = testRecipe(
    id: 'dolma',
    servings: 4,
    ingredients: [RecipeIngredient(ingredient: rice, amount: 80)],
  );

  BasketEntry entry(
    String recipeId,
    List<String> ids, {
    int servings = 4,
    Set<String> bought = const {},
  }) {
    return BasketEntry(
      recipeId: recipeId,
      servings: servings,
      ingredientIds: ids,
      boughtIds: bought,
    );
  }

  List<ShoppingItem> itemsOf(List<BasketEntry> entries) {
    return ShoppingListBuilder.items(entries, [plov, dolma]);
  }

  (int, double) packsOf(ShoppingItem item) {
    final packs = item.purchase as PurchasePacks;

    return (packs.count, packs.size);
  }

  test('adds up one ingredient over all recipes, then picks one pack', () {
    final item = itemsOf([
      entry('plov', ['rice']),
      entry('dolma', ['rice']),
    ]).single;

    expect(item.needed, 480);
    expect(packsOf(item), (1, 500));
    expect(item.recipes, [plov, dolma]);
    expect(item.isBought, isFalse);
  });

  test('rounds once, after adding', () {
    // 80 g for 4 is 20 g for 1, and 400 g for 4 is 100 g for 1.
    final items = itemsOf([
      entry('plov', ['ghee'], servings: 1),
      entry('dolma', ['rice'], servings: 5),
    ]);

    // 37.5 g and 100 g.
    expect(items.map((item) => item.needed), [38, 100]);
  });

  test('lists only the chosen ingredients, and never water', () {
    final items = itemsOf([
      entry('plov', ['water', 'ghee']),
    ]);

    expect(items.map((item) => item.ingredient.id), ['ghee']);
  });

  test('skips recipes and ingredients that are gone', () {
    final items = itemsOf([
      entry('gone', ['rice']),
      entry('plov', ['unknown']),
    ]);

    expect(items, isEmpty);
  });

  group('a recipe added after the shopping', () {
    test('keeps the tick when the bought pack is enough for both', () {
      final item = itemsOf([
        entry('plov', ['rice'], bought: {'rice'}),
        entry('dolma', ['rice']),
      ]).single;

      expect(item.isBought, isTrue);
      expect(item.needed, 480);
      expect(packsOf(item), (1, 500));
    });

    test('lists only the missing part when it is not', () {
      final item = itemsOf([
        entry('plov', ['rice'], bought: {'rice'}),
        entry('dolma', ['rice'], servings: 12),
      ]).single;

      // 400 g + 240 g, and a 500 g pack is at home.
      expect(item.isBought, isFalse);
      expect(item.needed, 140);
      expect(packsOf(item), (1, 500));
    });
  });

  test('everything bought stays ticked with its whole amount', () {
    final item = itemsOf([
      entry('plov', ['rice'], bought: {'rice'}),
      entry('dolma', ['rice'], servings: 12, bought: {'rice'}),
    ]).single;

    expect(item.isBought, isTrue);
    expect(item.needed, 640);
    expect(packsOf(item), (1, 900));
  });
}
