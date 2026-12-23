import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/features/basket/data/basket_store.dart';
import 'package:nush/features/pantry/data/pantry_store.dart';
import 'package:nush/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:nush/features/recipes/domain/services/serving_scaler.dart';
import 'package:nush/features/recipes/presentation/providers/recipe_detail_controller.dart';
import 'package:nush/features/recipes/presentation/providers/recipe_detail_state.dart';

import '../../../../app/seeded_recipe_repository.dart';

void main() {
  late ProviderContainer container;

  setUp(() {
    container = ProviderContainer(
      retry: (retryCount, error) => null,
      overrides: [
        recipeRepositoryProvider.overrideWithValue(seededRecipeRepository()),
      ],
    );
    addTearDown(container.dispose);
  });

  final plov = recipeDetailControllerProvider('shah-plov');

  Future<RecipeDetailState> load() {
    // Keeps the auto-disposed provider alive for the whole test.
    container.listen(plov, (_, _) {});

    return container.read(plov.future);
  }

  RecipeDetailController controller() => container.read(plov.notifier);

  RecipeDetailState current() {
    final state = container.read(plov).value;
    if (state == null) throw StateError('Not loaded');

    return state;
  }

  group('RecipeDetailController', () {
    test(
      "loads the recipe with its kitchen and the recipe's servings",
      () async {
        final state = await load();

        expect(state.recipe.id, 'shah-plov');
        expect(state.kitchen.id, state.recipe.kitchenId);
        expect(state.servings, state.recipe.servings);
        expect(state.haveIds, isEmpty);
        expect(state.inBasket, isFalse);
        expect(state.missingCount, state.recipe.ingredients.length);
      },
    );

    test('changes servings within the limits and scales amounts', () async {
      final start = await load();
      final rice = start.recipe.ingredients.first;

      controller().addServing();
      expect(current().servings, start.servings + 1);
      expect(current().servingsRose, isTrue);

      controller().removeServing();
      expect(current().servingsRose, isFalse);

      for (var step = 0; step < 20; step++) {
        controller().removeServing();
      }
      expect(current().servings, ServingScaler.minServings);
      expect(current().canRemoveServing, isFalse);
      expect(
        current().amountOf(rice),
        ServingScaler.scaledAmount(
          rice.amount,
          rice.ingredient.unit,
          from: start.recipe.servings,
          to: 1,
        ),
      );

      for (var step = 0; step < 20; step++) {
        controller().addServing();
      }
      expect(current().servings, ServingScaler.maxServings);
      expect(current().canAddServing, isFalse);
    });

    test('ticks and unticks an ingredient as at home', () async {
      final start = await load();
      final ghee = start.recipe.ingredients[3].ingredient.id;

      controller().toggleHave(ghee);
      expect(current().haveIds, {ghee});
      expect(current().missingCount, start.missingCount - 1);

      controller().toggleHave(ghee);
      expect(current().haveIds, isEmpty);
    });

    test('marks the missing ingredients as in the basket', () async {
      await load();

      await controller().addMissingToBasket();

      expect(current().inBasket, isTrue);
    });

    test('fills the basket with what is missing, for the servings', () async {
      final start = await load();
      controller()
        ..addServing()
        ..toggleHave(start.recipe.ingredients.first.ingredient.id);

      await controller().addMissingToBasket();

      final entry = container.read(basketStoreProvider).requireValue.single;
      expect(entry.recipeId, start.recipe.id);
      expect(entry.servings, start.servings + 1);
      expect(entry.ingredientIds, [
        for (final line in start.recipe.ingredients.skip(1)) line.ingredient.id,
      ]);
    });

    test('a change after adding offers to add again', () async {
      await load();
      await controller().addMissingToBasket();

      controller().addServing();

      expect(current().inBasket, isFalse);
    });

    test('adds nothing when every ingredient is at home', () async {
      final start = await load();
      for (final line in start.recipe.ingredients) {
        controller().toggleHave(line.ingredient.id);
      }

      await controller().addMissingToBasket();

      expect(current().missingCount, 0);
      expect(current().inBasket, isFalse);
    });

    test(
      'starts with what is in the pantry, and offers to keep more',
      () async {
        container.read(pantryStoreProvider.notifier).toggle('saffron');

        await load();
        expect(current().haveIds, {'saffron'});
        expect(current().newAtHomeIds, isEmpty);

        controller()
          ..toggleHave('saffron')
          ..toggleHave('ghee');
        expect(current().newAtHomeIds, {'ghee'});
        // A tick is only for this recipe until it is kept.
        expect(container.read(pantryStoreProvider).keys, {'saffron'});

        controller().keepInPantry();
        expect(container.read(pantryStoreProvider).keys, {'saffron', 'ghee'});
        expect(current().newAtHomeIds, isEmpty);
        expect(current().haveIds, {'ghee'});
      },
    );

    test('fails with NotFoundFailure for an unknown id', () async {
      final missing = recipeDetailControllerProvider('no-such-dish');
      container.listen(missing, (_, _) {});

      await expectLater(
        container.read(missing.future),
        throwsA(isA<NotFoundFailure>()),
      );
    });
  });
}
