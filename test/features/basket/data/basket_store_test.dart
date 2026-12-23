import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/basket/data/basket_store.dart';
import 'package:nush/features/basket/data/shopping_list.dart';
import 'package:nush/features/basket/domain/entities/basket_entry.dart';
import 'package:nush/features/recipes/domain/entities/recipe_ingredient.dart';

import '../../recipes/domain/recipe_builders.dart';

void main() {
  late ProviderContainer container;

  // All in grams and without a known pack size.
  final plovRecipe = testRecipe(
    id: 'plov',
    ingredients: [
      for (final id in ['rice', 'onion', 'ghee'])
        RecipeIngredient(ingredient: testIngredient(id: id), amount: 10),
    ],
  );
  final soupRecipe = testRecipe(
    id: 'soup',
    ingredients: [
      RecipeIngredient(ingredient: testIngredient(id: 'onion'), amount: 10),
    ],
  );

  setUp(() {
    container = ProviderContainer.test(
      overrides: [
        basketRecipesProvider.overrideWithValue(
          AsyncData([plovRecipe, soupRecipe]),
        ),
      ],
    );
  });

  BasketStore store() => container.read(basketStoreProvider.notifier);
  int count() => container.read(basketCountProvider);

  const plov = BasketEntry(
    recipeId: 'plov',
    servings: 4,
    ingredientIds: ['rice', 'onion', 'ghee'],
  );
  const soup = BasketEntry(
    recipeId: 'soup',
    servings: 2,
    ingredientIds: ['onion'],
  );

  test('starts empty and counts every ingredient once', () async {
    expect(count(), 0);

    await store().add(plov);
    await store().add(soup);

    expect(count(), 3);
  });

  test('adding a recipe again replaces it in its place', () async {
    await store().add(plov);
    await store().add(soup);
    final more = plov.copyWith(servings: 8, ingredientIds: ['rice']);
    await store().add(more);

    expect(container.read(basketStoreProvider).value, [more, soup]);
    expect(count(), 2);
  });

  group('adding a recipe again', () {
    Future<Set<String>> boughtAfter(BasketEntry again) async {
      await store().add(again);

      return container.read(basketStoreProvider).requireValue.single.boughtIds;
    }

    setUp(() async {
      await store().add(plov);
      store()
        ..setBought('onion', isBought: true)
        ..setBought('ghee', isBought: true);
    });

    test('keeps what is bought and still on the list', () async {
      final again = plov.copyWith(ingredientIds: ['rice', 'onion']);

      expect(await boughtAfter(again), {'onion'});
    });

    test('for more people starts the shopping again', () async {
      expect(await boughtAfter(plov.copyWith(servings: 8)), isEmpty);
    });

    test('after everything was bought starts the shopping again', () async {
      store().setBought('rice', isBought: true);

      expect(await boughtAfter(plov), isEmpty);
    });
  });

  test('a tick counts in every recipe that needs the ingredient', () async {
    await store().add(plov);
    await store().add(soup);

    store().setBought('onion', isBought: true);
    expect(count(), 2);

    store().setBought('onion', isBought: false);
    expect(count(), 3);
  });
}
