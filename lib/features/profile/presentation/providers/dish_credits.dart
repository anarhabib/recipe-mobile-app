import 'package:nush/core/errors/result.dart';
import 'package:nush/features/profile/data/repositories/photo_credit_repository_provider.dart';
import 'package:nush/features/profile/domain/entities/dish_credit.dart';
import 'package:nush/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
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
  final recipesByPhoto = {
    for (final recipe in recipes) recipe.photoFile: recipe,
  };

  return [
    for (final credit in credits)
      DishCredit(
        credit: credit,
        dishName: recipesByPhoto[credit.image]?.title,
        image: recipesByPhoto[credit.image]?.image ?? credit.image,
      ),
  ];
}
