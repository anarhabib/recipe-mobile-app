import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/utils/clock.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:mise/features/stories/domain/entities/cooked_story.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'cooked_story_provider.g.dart';

/// The "Bişirdim" card of the recipe just cooked, dated today.
@riverpod
Future<CookedStory> cookedStory(Ref ref, String recipeId) async {
  final repository = ref.watch(recipeRepositoryProvider);
  final recipe = _valueOf(await repository.recipeById(recipeId));
  // How to make loaded them already, so this comes from the phone.
  final steps = _valueOf(await repository.recipeSteps(recipeId));
  final kitchens = _valueOf(await repository.kitchens());

  final kitchen = kitchens
      .where((kitchen) => kitchen.id == recipe.kitchenId)
      .firstOrNull;
  if (kitchen == null) {
    throw DataFailure(StateError('No kitchen ${recipe.kitchenId}'));
  }

  return CookedStory.of(
    recipe.copyWith(steps: steps),
    kitchen: kitchen,
    day: ref.read(clockProvider)(),
  );
}

// A failure becomes Riverpod's error state, which the page shows.
T _valueOf<T>(Result<T> result) {
  return switch (result) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };
}
