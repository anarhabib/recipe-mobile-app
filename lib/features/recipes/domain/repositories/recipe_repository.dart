import 'package:mise/core/errors/result.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';

/// What the app can ask about recipes, without saying where they come from.
///
/// `FakeRecipeRepository` reads the seed file now; a Supabase version
/// replaces it in Phase 4, and screens never notice.
abstract interface class RecipeRepository {
  /// Every kitchen, in the order the Discover selector shows them.
  Future<Result<List<Kitchen>>> kitchens();

  /// Every ingredient the recipes use, in the order of the data.
  Future<Result<List<Ingredient>>> ingredients();

  /// Every recipe, in the order of the data.
  Future<Result<List<Recipe>>> recipes();

  /// The recipe with [id], or a `NotFoundFailure`.
  Future<Result<Recipe>> recipeById(String id);
}
