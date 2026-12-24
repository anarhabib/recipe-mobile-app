import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/features/recipes/data/healthy_only.dart';
import 'package:nush/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:nush/features/recipes/domain/entities/food_group.dart';
import 'package:nush/features/recipes/domain/entities/health_facts.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/kitchen.dart';
import 'package:nush/features/recipes/domain/entities/meal_category.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/recipe_ingredient.dart';
import 'package:nush/features/recipes/domain/entities/recipe_step.dart';
import 'package:nush/features/recipes/domain/repositories/recipe_repository.dart';
import 'package:nush/features/recipes/presentation/providers/discover_controller.dart';
import 'package:nush/features/recipes/presentation/providers/discover_state.dart';

import '../../domain/recipe_builders.dart';

/// Answers with fixed lists, or with [failure].
class _StubRepository implements RecipeRepository {
  new({this.kitchenList = const [], this.failure});

  final List<Kitchen> kitchenList;
  final Failure? failure;

  @override
  Future<Result<List<Kitchen>>> kitchens() async {
    final failure = this.failure;
    if (failure != null) return Err(failure);

    return Ok(kitchenList);
  }

  @override
  Future<Result<List<Ingredient>>> ingredients() async => const Ok([]);

  @override
  Future<Result<List<Ingredient>>> allIngredients() async => const Ok([]);

  @override
  Future<Result<List<Recipe>>> recipes() async {
    return Ok([
      testRecipe(id: 'plov'),
      testRecipe(id: 'poke', kitchenId: 'jp', categories: {.bowl}),
      testRecipe(id: 'gnocchi', kitchenId: 'it'),
    ]);
  }

  @override
  Future<Result<Recipe>> recipeById(String id) async {
    return Err(NotFoundFailure(id));
  }

  @override
  Future<Result<List<RecipeStep>>> recipeSteps(String id) async {
    return const Ok([]);
  }
}

ProviderContainer _containerWith(RecipeRepository repository) {
  final container = ProviderContainer(
    retry: (retryCount, error) => null,
    overrides: [recipeRepositoryProvider.overrideWithValue(repository)],
  );
  addTearDown(container.dispose);

  return container;
}

void main() {
  group('DiscoverController', () {
    test('starts on bowls, with the first kitchen picked', () async {
      final container = _containerWith(
        _StubRepository(kitchenList: [testKitchen('az'), testKitchen('it')]),
      );

      final state = await container.read(discoverControllerProvider.future);

      expect(state.category, MealCategory.bowl);
      expect(state.selectedKitchenId, 'az');
      expect(state.shown.map((recipe) => recipe.id), ['poke']);
    });

    test("selectCategory shows that category's recipes", () async {
      final container = _containerWith(
        _StubRepository(kitchenList: [testKitchen('az'), testKitchen('it')]),
      );
      await container.read(discoverControllerProvider.future);

      container
          .read(discoverControllerProvider.notifier)
          .selectCategory(MealCategory.hearty);
      final state = container.read(discoverControllerProvider).value;

      expect(state?.category, MealCategory.hearty);
      expect(state?.shown.map((recipe) => recipe.id), ['plov', 'gnocchi']);
    });

    test('healthy only goes back to bowls when the category leaves', () async {
      final container = _containerWith(
        _StubRepository(kitchenList: [testKitchen('az')]),
      );
      final watcher = container.listen(discoverControllerProvider, (_, _) {});
      await container.read(discoverControllerProvider.future);

      // No healthy sweets, so the row has no Sweets chip.
      container
          .read(discoverControllerProvider.notifier)
          .selectCategory(MealCategory.sweets);
      container.read(healthyOnlyProvider.notifier).toggle();
      await container.pump();

      final state = watcher.read().value;
      expect(state?.healthyOnly, isTrue);
      expect(state?.category, MealCategory.bowl);
    });

    test('selectKitchen shows that kitchen under kitchens', () async {
      final container = _containerWith(
        _StubRepository(kitchenList: [testKitchen('az'), testKitchen('it')]),
      );
      await container.read(discoverControllerProvider.future);
      container.read(discoverControllerProvider.notifier)
        ..selectCategory(MealCategory.kitchens)
        ..selectKitchen('it');

      final state = container.read(discoverControllerProvider).value;

      expect(state?.selectedKitchenId, 'it');
      expect(state?.shown.map((recipe) => recipe.id), ['gnocchi']);
    });

    test('each section and kitchen has a cover photo', () async {
      final container = _containerWith(
        _StubRepository(
          kitchenList: [
            testKitchen('az'),
            testKitchen('jp'),
            testKitchen('mx'),
          ],
        ),
      );

      final state = await container.read(discoverControllerProvider.future);

      expect(state.coverOf(MealCategory.bowl)?.id, 'poke');
      expect(state.coverOf(MealCategory.fit), isNull);
      expect(state.coverOf(MealCategory.kitchens), isNull);
      expect(state.coverOf(MealCategory.pantry), isNull);
      expect(state.kitchenCoverOf('jp')?.id, 'poke');
      // The Mexican kitchen has no recipe.
      expect(state.kitchenCoverOf('mx'), isNull);
      expect(state.kitchenOf(state.shown.first)?.id, 'jp');
    });

    test('fast food and sweets are offered only when there are some', () {
      final state = DiscoverState(
        kitchens: [testKitchen('us')],
        recipes: [testRecipe(id: 'plov')],
        selectedKitchenId: 'us',
      );
      final withBurger = state.copyWith(
        recipes: [
          ...state.recipes,
          testRecipe(id: 'burger', kitchenId: 'us', categories: {.fastFood}),
          testRecipe(id: 'pakhlava', categories: {.sweets}),
        ],
      );

      expect(state.offeredCategories, isNot(contains(MealCategory.fastFood)));
      expect(state.offeredCategories, isNot(contains(MealCategory.sweets)));
      expect(
        withBurger.withFriends(const []).offeredCategories,
        MealCategory.values,
      );
    });

    test('friends are offered only while the community is on', () {
      final state = DiscoverState(
        kitchens: [testKitchen('az')],
        recipes: [testRecipe(id: 'plov')],
        selectedKitchenId: 'az',
        category: MealCategory.friends,
      );
      final shared = [testRecipe(id: 'by:leyla-id:qutab')];

      expect(state.withFriends(shared).shown, shared);
      expect(state.withFriends(null).category, MealCategory.bowl);
      expect(
        state.withFriends(null).offeredCategories,
        isNot(contains(MealCategory.friends)),
      );
    });

    test('healthy only leaves out other dishes and empty kitchens', () {
      final salad = testIngredient(
        health: const HealthFacts(
          group: FoodGroup.vegetable,
          saturates: 0,
          sugars: 1,
          salt: 0,
        ),
      );
      final state = DiscoverState(
        kitchens: [testKitchen('az'), testKitchen('jp')],
        recipes: [
          testRecipe(id: 'plov'),
          testRecipe(
            id: 'salad',
            kitchenId: 'jp',
            ingredients: [RecipeIngredient(ingredient: salad, amount: 300)],
          ),
        ],
        selectedKitchenId: 'az',
        category: .kitchens,
        healthyOnly: true,
      );

      expect(state.offered.map((recipe) => recipe.id), ['salad']);
      expect(state.offeredKitchens.map((kitchen) => kitchen.id), ['jp']);
      // Azerbaijani was picked, but it has nothing to show now.
      expect(state.openKitchenId, 'jp');
      expect(state.shown.map((recipe) => recipe.id), ['salad']);
    });

    test('a fit bowl is the cover of bowls only', () {
      // One serving of 200 g: 200 kcal and 20 g of protein.
      final fit = [RecipeIngredient(ingredient: testIngredient(), amount: 200)];
      final bowl = testRecipe(
        id: 'first',
        categories: {.bowl},
        ingredients: fit,
      );
      final kebab = testRecipe(id: 'second', ingredients: fit);
      final state = DiscoverState(
        kitchens: [testKitchen('az')],
        recipes: [bowl, kebab],
        selectedKitchenId: 'az',
      );

      expect(state.coverOf(MealCategory.bowl)?.id, 'first');
      expect(state.coverOf(MealCategory.fit)?.id, 'second');
      // No other hearty dish is left, so this one is shown again.
      expect(state.coverOf(MealCategory.hearty)?.id, 'second');
    });

    test('a failed load becomes an error state with the failure', () async {
      final container = _containerWith(
        _StubRepository(failure: const DataFailure()),
      );
      final subscription = container.listen(
        discoverControllerProvider,
        (previous, next) {},
      );
      addTearDown(subscription.close);

      await expectLater(
        container.read(discoverControllerProvider.future),
        throwsA(isA<DataFailure>()),
      );
    });

    test('no kitchens is a data failure', () async {
      final container = _containerWith(_StubRepository());
      final subscription = container.listen(
        discoverControllerProvider,
        (previous, next) {},
      );
      addTearDown(subscription.close);

      await expectLater(
        container.read(discoverControllerProvider.future),
        throwsA(isA<DataFailure>()),
      );
    });
  });
}
