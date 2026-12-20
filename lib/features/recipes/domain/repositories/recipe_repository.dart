import 'package:mise/core/errors/result.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/entities/recipe_step.dart';

/// What the app can ask about recipes, without saying where they come from.
///
/// `SupabaseRecipeRepository` is the real one.
abstract interface class RecipeRepository {
  /// Every kitchen, in the order the Discover selector shows them.
  Future<Result<List<Kitchen>>> kitchens();

  /// Every ingredient the recipes use, in the order of the data.
  Future<Result<List<Ingredient>>> ingredients();

  /// Every ingredient the server has, also the ones no recipe uses, for the
  /// users' own meals.
  Future<Result<List<Ingredient>>> allIngredients();

  /// Every recipe without its steps, in the order of the data.
  Future<Result<List<Recipe>>> recipes();

  /// The recipe with [id], or a `NotFoundFailure`.
  Future<Result<Recipe>> recipeById(String id);

  /// How to cook the recipe with [id], step by step. Once loaded, also
  /// without internet.
  Future<Result<List<RecipeStep>>> recipeSteps(String id);
}
