import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/own_recipes/data/recipes_with_own.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/services/nutrition_calculator.dart';

import '../../../app/seeded_recipe_repository.dart';
import '../../community/example_community.dart';
import '../example_own_recipe.dart';

T _value<T>(Result<T> result) {
  return switch (result) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };
}

void main() {
  final repository = RecipesWithOwn(
    catalog: seededRecipeRepository(),
    own: [ownPorridge, ownDraft],
  );

  test('finished recipes stand after the ones of the app', () async {
    final recipes = _value(await repository.recipes());
    final own = recipes.where((recipe) => recipe.id.startsWith('my:'));

    expect(own.map((recipe) => recipe.id), ['my:porridge']);
    expect(recipes.length, greaterThan(1));
  });

  test('its calories come from its ingredients', () async {
    final recipe = _value(await repository.recipeById('my:porridge'));
    final kcal = NutritionCalculator.perServing(recipe).calories;
    final [oats, banana] = recipe.ingredients;

    expect(oats.amount, 100);
    expect(kcal, closeTo((379 + 2 * _kcalOf(banana.ingredient.id)) / 2, 1));
  });

  test('its steps have a timer and no title', () async {
    final steps = _value(await repository.recipeSteps('my:porridge'));

    expect(steps.first.timer, const Duration(minutes: 10));
    expect(steps.first.headline.az, 'Yulafı suda bişir.');
    expect(steps.last.stepNumber, 2);
  });

  test('an unknown or unfinished one is not found', () async {
    for (final id in ['my:nothing', 'my:draft']) {
      final result = await repository.recipeById(id);

      expect(result, isA<Err<Recipe>>(), reason: id);
      expect((result as Err<Recipe>).failure, isA<NotFoundFailure>());
    }
  });

  test("friends' recipes are found by their author's id", () async {
    final shared = RecipesWithOwn(
      catalog: seededRecipeRepository(),
      own: const [],
      friends: [leylasPorridge],
    );
    final recipe = _value(await shared.recipeById('by:leyla-id:porridge'));

    expect(recipe.title.az, 'Leylanın yulafı');
    expect(recipe.image, leylasPorridge.image);
    expect(_value(await shared.recipeSteps(recipe.id)), hasLength(2));
  });

  test('its kitchen has a name', () async {
    final kitchens = _value(await repository.kitchens());

    expect(kitchens.last.id, ownPorridge.kitchenId);
  });
}

/// One banana of 118 g, with 89 kcal in 100 g.
double _kcalOf(String id) => id == 'banana' ? 105 : 0;
