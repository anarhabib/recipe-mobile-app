import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/basket/data/basket_store.dart';
import 'package:mise/features/basket/domain/entities/basket_entry.dart';

void main() {
  late ProviderContainer container;

  setUp(() => container = ProviderContainer.test());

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

  test('starts empty and counts everything that is added', () async {
    expect(count(), 0);

    await store().add(plov);
    await store().add(soup);

    expect(count(), 4);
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
        ..toggleBought(recipeId: 'plov', ingredientId: 'onion')
        ..toggleBought(recipeId: 'plov', ingredientId: 'ghee');
    });

    test('keeps what is bought and still on the list', () async {
      final again = plov.copyWith(ingredientIds: ['rice', 'onion']);

      expect(await boughtAfter(again), {'onion'});
    });

    test('for more people starts the shopping again', () async {
      expect(await boughtAfter(plov.copyWith(servings: 8)), isEmpty);
    });

    test('after everything was bought starts the shopping again', () async {
      store().toggleBought(recipeId: 'plov', ingredientId: 'rice');

      expect(await boughtAfter(plov), isEmpty);
    });
  });

  test('bought things are not counted', () async {
    await store().add(plov);
    await store().add(soup);

    store().toggleBought(recipeId: 'plov', ingredientId: 'onion');
    expect(count(), 3);

    store().toggleBought(recipeId: 'plov', ingredientId: 'onion');
    expect(count(), 4);
  });
}
