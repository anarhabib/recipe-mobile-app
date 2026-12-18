import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/basket/data/basket_store.dart';
import 'package:mise/features/basket/data/repositories/basket_repository_provider.dart';
import 'package:mise/features/basket/domain/entities/basket_entry.dart';
import 'package:mise/features/basket/presentation/providers/basket_controller.dart';
import 'package:mise/features/basket/presentation/providers/basket_state.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';

import '../../../../app/seeded_recipe_repository.dart';
import '../../example_basket.dart';

void main() {
  late ProviderContainer container;

  setUp(() async {
    container = ProviderContainer.test(
      overrides: [
        basketRepositoryProvider.overrideWithValue(const ExampleBasket()),
        recipeRepositoryProvider.overrideWithValue(seededRecipeRepository()),
      ],
    )..listen(basketControllerProvider, (_, _) {});
    await container.read(basketControllerProvider.future);
  });

  BasketState state() => container.read(basketControllerProvider).requireValue;
  BasketController controller() {
    return container.read(basketControllerProvider.notifier);
  }

  test('every example ingredient exists in the seed', () {
    expect(state().groups.map((group) => group.recipe.id), [
      'shah-plov',
      'red-lentil-soup',
    ]);
    expect(state().groups.map((group) => group.items.length), [6, 4]);
    expect(state().leftCount, 10);
  });

  test('ticking lowers the count and unticking raises it', () {
    final rice = state().groups.first.items.first;

    controller().toggleBought(rice);
    expect(state().leftCount, 9);
    expect(state().leftRose, isFalse);

    controller().toggleBought(rice);
    expect(state().leftCount, 10);
    expect(state().leftRose, isTrue);
  });

  test('a recipe added later appears, and the switch stays on', () async {
    controller().toggleNotifyMe();
    await container
        .read(basketStoreProvider.notifier)
        .add(
          const BasketEntry(
            recipeId: 'menemen',
            servings: 2,
            ingredientIds: ['eggs'],
          ),
        );

    expect(state().groups.last.recipe.id, 'menemen');
    expect(state().leftRose, isTrue);
    expect(state().notifyMe, isTrue);
  });

  test('the Wolt switch turns on and off', () {
    controller().toggleNotifyMe();
    expect(state().notifyMe, isTrue);

    controller().toggleNotifyMe();
    expect(state().notifyMe, isFalse);
  });
}
