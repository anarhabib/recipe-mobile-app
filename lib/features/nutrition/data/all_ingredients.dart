import 'package:mise/core/errors/result.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'all_ingredients.g.dart';

/// Every ingredient the server has, for own meals. They come with the
/// recipes, so this asks the server nothing more. Throws the failure when
/// they can't be read.
@Riverpod(keepAlive: true)
Future<List<Ingredient>> allIngredients(Ref ref) async {
  final repository = ref.watch(recipeRepositoryProvider);

  return switch (await repository.allIngredients()) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };
}
