import 'package:mise/core/utils/clock.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:mise/features/stories/domain/entities/cooked_story.dart';
import 'package:mise/features/stories/presentation/providers/recipe_with_kitchen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'cooked_story_provider.g.dart';

/// The "Bişirdim" card of the recipe just cooked, dated today.
@riverpod
Future<CookedStory> cookedStory(Ref ref, String recipeId) async {
  final repository = ref.watch(recipeRepositoryProvider);
  final (recipe, kitchen) = await recipeWithKitchen(repository, recipeId);
  // How to make loaded them already, so this comes from the phone.
  final steps = valueOf(await repository.recipeSteps(recipeId));

  return CookedStory.of(
    recipe.copyWith(steps: steps),
    kitchen: kitchen,
    day: ref.read(clockProvider)(),
  );
}
