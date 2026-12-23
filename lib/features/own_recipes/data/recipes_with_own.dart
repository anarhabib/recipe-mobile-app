import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/community/data/friend_recipes.dart';
import 'package:mise/features/community/domain/entities/friend_recipe.dart';
import 'package:mise/features/own_recipes/data/own_recipes.dart';
import 'package:mise/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:mise/features/own_recipes/domain/services/own_recipe_maker.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';
import 'package:mise/features/recipes/domain/entities/other_kitchen.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/entities/recipe_step.dart';
import 'package:mise/features/recipes/domain/entities/user_recipe_id.dart';
import 'package:mise/features/recipes/domain/repositories/recipe_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'recipes_with_own.g.dart';

/// The app's recipes, the user's finished ones and the friends' together.
class RecipesWithOwn implements RecipeRepository {
  new({
    required this._catalog,
    required Iterable<OwnRecipe> own,
    this._friends = const [],
  }) : _own = [
         for (final recipe in own)
           if (recipe.isComplete) recipe,
       ];

  final RecipeRepository _catalog;
  final List<OwnRecipe> _own;
  final List<FriendRecipe> _friends;

  @override
  Future<Result<List<Kitchen>>> kitchens() async {
    return switch (await _catalog.kitchens()) {
      Ok(:final value) => Ok([...value, OtherKitchen.kitchen]),
      Err(:final failure) => Err(failure),
    };
  }

  @override
  Future<Result<List<Ingredient>>> ingredients() => _catalog.ingredients();

  @override
  Future<Result<List<Ingredient>>> allIngredients() {
    return _catalog.allIngredients();
  }

  @override
  Future<Result<List<Recipe>>> recipes() async {
    final catalog = await _catalog.recipes();
    if (_own.isEmpty && _friends.isEmpty) return catalog;

    return switch ((catalog, await _usersRecipes())) {
      (Ok(value: final recipes), Ok(value: final own)) => Ok([
        ...recipes,
        ...own,
      ]),
      (Err(:final failure), _) || (_, Err(:final failure)) => Err(failure),
    };
  }

  @override
  Future<Result<Recipe>> recipeById(String id) async {
    if (!UserRecipeId.isUsers(id)) return await _catalog.recipeById(id);

    return switch (await _usersRecipes()) {
      Ok(:final value) => switch (value
          .where((own) => own.id == id)
          .firstOrNull) {
        final own? => Ok(own),
        null => Err(NotFoundFailure(id)),
      },
      Err(:final failure) => Err(failure),
    };
  }

  @override
  Future<Result<List<RecipeStep>>> recipeSteps(String id) async {
    if (!UserRecipeId.isUsers(id)) return await _catalog.recipeSteps(id);

    return switch (await recipeById(id)) {
      Ok(:final value) => Ok(value.steps),
      Err(:final failure) => Err(failure),
    };
  }

  Future<Result<List<Recipe>>> _usersRecipes() async {
    return switch (await _catalog.allIngredients()) {
      Ok(:final value) => Ok(
        _made({for (final ingredient in value) ingredient.id: ingredient}),
      ),
      Err(:final failure) => Err(failure),
    };
  }

  List<Recipe> _made(Map<String, Ingredient> ingredientsById) {
    return [
      for (final own in _own) OwnRecipeMaker.recipeOf(own, ingredientsById),
      for (final post in _friends)
        OwnRecipeMaker.recipeOf(
          post.recipe,
          ingredientsById,
        ).copyWith(id: post.recipeId, image: post.image),
    ];
  }
}

/// Recipes for screens that open, cook or count a dish, whoever wrote it.
/// Screens that suggest dishes use `recipeRepositoryProvider`, which has
/// only the app's own.
@Riverpod(keepAlive: true)
RecipeRepository recipesWithOwn(Ref ref) {
  return RecipesWithOwn(
    catalog: ref.watch(recipeRepositoryProvider),
    own: ref.watch(ownRecipesProvider),
    friends: ref.watch(friendRecipesProvider),
  );
}

/// The app's kitchens, for the form and the cards of own recipes. Without
/// "other", which has its own words there. Throws the failure when they
/// can't be read.
@Riverpod(keepAlive: true)
Future<List<Kitchen>> kitchens(Ref ref) async {
  return switch (await ref.watch(recipeRepositoryProvider).kitchens()) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };
}
