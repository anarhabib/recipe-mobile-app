import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/repositories/recipe_repository.dart';
import 'package:mise/features/recipes/presentation/providers/discover_controller.dart';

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
  Future<Result<List<Recipe>>> recipes() async {
    return Ok([
      testRecipe(id: 'plov'),
      testRecipe(id: 'gnocchi', kitchenId: 'it'),
    ]);
  }

  @override
  Future<Result<Recipe>> recipeById(String id) async {
    return Err(NotFoundFailure(id));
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
    test('starts on the first kitchen and its first recipe', () async {
      final container = _containerWith(
        _StubRepository(kitchenList: [testKitchen('az'), testKitchen('it')]),
      );

      final state = await container.read(discoverControllerProvider.future);

      expect(state.selectedKitchenId, 'az');
      expect(state.selectedIndex, 0);
      expect(state.tonight?.id, 'plov');
    });

    test('selectKitchen shows that kitchen and its recipe', () async {
      final container = _containerWith(
        _StubRepository(kitchenList: [testKitchen('az'), testKitchen('it')]),
      );
      await container.read(discoverControllerProvider.future);

      container.read(discoverControllerProvider.notifier).selectKitchen('it');
      final state = container.read(discoverControllerProvider).value;

      expect(state?.selectedIndex, 1);
      expect(state?.tonight?.id, 'gnocchi');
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
