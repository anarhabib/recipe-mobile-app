import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/features/recipes/data/repositories/supabase_recipe_repository.dart';
import 'package:nush/features/recipes/data/sources/recipe_remote_source.dart';
import 'package:nush/features/recipes/domain/repositories/recipe_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

part 'recipe_repository_provider.g.dart';

/// Where the app gets recipes. Kept alive, so they are loaded only once.
@Riverpod(keepAlive: true)
RecipeRepository recipeRepository(Ref ref) {
  return SupabaseRecipeRepository(
    source: RecipeRemoteSource(Supabase.instance.client),
    store: ref.watch(localStoreProvider),
  );
}
