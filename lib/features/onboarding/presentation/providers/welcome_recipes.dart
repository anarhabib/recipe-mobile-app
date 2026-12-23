import 'package:nush/core/errors/result.dart';
import 'package:nush/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'welcome_recipes.g.dart';

/// The dishes behind the pages of Welcome, in their order. Their photos and
/// names, which screen readers read, come from the seed.
const welcomeRecipeIds = [
  'salmon-poke-bowl',
  'shrimp-edamame-bowl',
  'menemen',
  'lula-kebab',
];

/// Loads the Welcome dishes. One that can't be loaded is null, and its page
/// then shows the dark background without a photo.
@riverpod
Future<List<Recipe?>> welcomeRecipes(Ref ref) async {
  final repository = ref.watch(recipeRepositoryProvider);
  final results = await Future.wait(
    welcomeRecipeIds.map(repository.recipeById),
  );

  return [
    for (final result in results)
      switch (result) {
        Ok(:final value) => value,
        Err() => null,
      },
  ];
}
