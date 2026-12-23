import 'dart:async';

import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/kitchen.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/recipe_step.dart';
import 'package:nush/features/recipes/domain/repositories/recipe_repository.dart';

import '../../../../app/seeded_recipe_repository.dart';

/// Fails until [failing] is set to false, then reads the real seed.
class FlakyRepository implements RecipeRepository {
  new({this.failure = const DataFailure()});

  final Failure failure;
  bool failing = true;
  final RecipeRepository _seed = seededRecipeRepository();

  @override
  Future<Result<List<Kitchen>>> kitchens() {
    if (failing) return Future.syncValue(Err(failure));

    return _seed.kitchens();
  }

  @override
  Future<Result<List<Ingredient>>> ingredients() {
    if (failing) return Future.syncValue(Err(failure));

    return _seed.ingredients();
  }

  @override
  Future<Result<List<Ingredient>>> allIngredients() => _seed.allIngredients();

  @override
  Future<Result<List<Recipe>>> recipes() => _seed.recipes();

  @override
  Future<Result<Recipe>> recipeById(String id) => _seed.recipeById(id);

  @override
  Future<Result<List<RecipeStep>>> recipeSteps(String id) =>
      _seed.recipeSteps(id);
}

/// Never answers, so the screen stays on its loading state.
class SlowRepository implements RecipeRepository {
  final _never = Completer<Never>();

  @override
  Future<Result<List<Kitchen>>> kitchens() => _never.future;

  @override
  Future<Result<List<Ingredient>>> ingredients() => _never.future;

  @override
  Future<Result<List<Ingredient>>> allIngredients() => _never.future;

  @override
  Future<Result<List<Recipe>>> recipes() => _never.future;

  @override
  Future<Result<Recipe>> recipeById(String id) => _never.future;

  @override
  Future<Result<List<RecipeStep>>> recipeSteps(String id) => _never.future;
}
