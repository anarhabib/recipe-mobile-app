import 'package:mise/features/recipes/data/repositories/fake_recipe_repository.dart';
import 'package:mise/features/recipes/domain/repositories/recipe_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'recipe_repository_provider.g.dart';

/// Where the app gets recipes. Phase 4 swaps this one line for the
/// Supabase repository. Kept alive, so the seed file is read only once.
@Riverpod(keepAlive: true)
RecipeRepository recipeRepository(Ref ref) => FakeRecipeRepository();
