import 'package:nush/core/errors/result.dart';
import 'package:nush/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pantry_ingredients.g.dart';

/// Every ingredient the user can put into the pantry.
@riverpod
Future<List<Ingredient>> pantryIngredients(Ref ref) async {
  final result = await ref.watch(recipeRepositoryProvider).ingredients();

  return switch (result) {
    Ok(:final value) => value,
    // It becomes Riverpod's error state, which the screen shows.
    Err(:final failure) => throw failure,
  };
}
