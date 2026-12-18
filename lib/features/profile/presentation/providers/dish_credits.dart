import 'package:mise/core/errors/result.dart';
import 'package:mise/features/profile/data/repositories/photo_credit_repository_provider.dart';
import 'package:mise/features/profile/domain/entities/dish_credit.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dish_credits.g.dart';

/// Every photo's credit, with the dish's name from its recipe.
@riverpod
Future<List<DishCredit>> dishCredits(Ref ref) async {
  // Both are read before the first await: after one, the provider may be
  // gone, and then ref can't be used.
  final creditRepository = ref.watch(photoCreditRepositoryProvider);
  final recipeRepository = ref.watch(recipeRepositoryProvider);

  final credits = switch (await creditRepository.credits()) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };
  final recipes = switch (await recipeRepository.recipes()) {
    Ok(:final value) => value,
    Err() => const <Recipe>[],
  };
  final namesByImage = {
    for (final recipe in recipes) recipe.image: recipe.title,
  };

  return [
    for (final credit in credits)
      DishCredit(credit: credit, dishName: namesByImage[credit.image]),
  ];
}
