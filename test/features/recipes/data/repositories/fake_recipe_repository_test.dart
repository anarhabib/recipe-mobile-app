import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/recipes/data/repositories/fake_recipe_repository.dart';
import 'package:mise/features/recipes/data/sources/recipe_local_source.dart';
import 'package:mise/features/recipes/domain/entities/diet.dart';
import 'package:mise/features/recipes/domain/entities/ingredient_unit.dart';

import '../seed_fixture.dart';

/// The value inside an [Ok], or a failed test.
T valueOf<T>(Result<T> result) {
  return switch (result) {
    Ok(:final value) => value,
    Err(:final failure) => fail('Expected Ok, got $failure'),
  };
}

/// A repository that reads [json] instead of the real seed file.
FakeRecipeRepository repositoryWith(Object? json) {
  final source = RecipeLocalSource(bundle: FakeSeedBundle.json(json));

  return FakeRecipeRepository(source: source);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('with the real seed file', () {
    final repository = FakeRecipeRepository();

    test('kitchens come in the order of the file', () async {
      final kitchens = valueOf(await repository.kitchens());

      expect(kitchens.map((kitchen) => kitchen.id), [
        'az',
        'it',
        'jp',
        'mx',
        'tr',
      ]);
    });

    test('all 50 recipes load, a fit bowl first', () async {
      final recipes = valueOf(await repository.recipes());

      expect(recipes, hasLength(50));
      expect(recipes.first.id, 'chicken-burrito-bowl');
      expect(recipes.last.id, 'menemen');
    });

    test('Shah plov has its 9 ingredients and 6 timed steps', () async {
      final plov = valueOf(await repository.recipeById('shah-plov'));
      final firstStep = plov.steps.first;
      final lavash = plov.ingredients.last;

      expect(plov.ingredients, hasLength(9));
      expect(plov.steps.map((step) => step.timer?.inSeconds), [
        1800,
        420,
        180,
        900,
        300,
        2400,
      ]);
      expect(firstStep.ingredientIds, ['basmati-rice', 'saffron']);
      expect(lavash.ingredient.unit, IngredientUnit.sheet);
      expect(lavash.amount, 7);
    });

    test('gluten_free becomes Diet.glutenFree', () async {
      final kuku = valueOf(await repository.recipeById('kuku-herbs'));

      expect(kuku.diets, {Diet.halal, Diet.vegetarian, Diet.glutenFree});
    });

    test('an unknown id gives a NotFoundFailure', () async {
      final result = await repository.recipeById('nope');

      expect(result, isA<Err<Object?>>());
      expect((result as Err).failure, isA<NotFoundFailure>());
    });
  });

  group('with a broken seed file', () {
    test('broken JSON gives a DataFailure, not an exception', () async {
      final source = RecipeLocalSource(bundle: FakeSeedBundle('{oops'));
      final result = await FakeRecipeRepository(source: source).kitchens();

      expect((result as Err).failure, isA<DataFailure>());
    });

    test('a wrong shape gives a DataFailure', () async {
      final repository = repositoryWith({...seedJson(), 'recipes': 'none'});

      expect((await repository.recipes() as Err).failure, isA<DataFailure>());
    });

    test('an unknown unit code gives a DataFailure', () async {
      final ingredient = ingredientJson(unit: 'cup');
      final repository = repositoryWith(seedJson(ingredient: ingredient));

      expect((await repository.recipes() as Err).failure, isA<DataFailure>());
    });
  });

  group('caching', () {
    test('the file is read once for many requests', () async {
      final bundle = FakeSeedBundle.json(seedJson());
      final repository = FakeRecipeRepository(
        source: RecipeLocalSource(bundle: bundle),
      );

      await repository.kitchens();
      await repository.recipes();
      await repository.recipeById('test-wrap');

      expect(bundle.loads, 1);
    });

    test('after a failure, the next request reads the file again', () async {
      final bundle = FakeSeedBundle('{oops');
      final repository = FakeRecipeRepository(
        source: RecipeLocalSource(bundle: bundle),
      );

      await repository.kitchens();
      await repository.kitchens();

      expect(bundle.loads, 2);
    });
  });
}
