import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:mise/features/stories/domain/entities/recipe_story.dart';
import 'package:mise/features/stories/presentation/providers/recipe_with_kitchen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'recipe_story_provider.g.dart';

/// The "Bunu sınamalısan" card of one recipe.
@riverpod
Future<RecipeStory> recipeStory(Ref ref, String recipeId) async {
  final repository = ref.watch(recipeRepositoryProvider);
  final (recipe, kitchen) = await recipeWithKitchen(repository, recipeId);

  return RecipeStory.of(recipe, kitchen: kitchen);
}
