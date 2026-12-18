import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/profile/data/repositories/photo_credit_repository_provider.dart';
import 'package:mise/features/profile/presentation/providers/dish_credits.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/repositories/recipe_repository.dart';

import '../../../../app/seeded_recipe_repository.dart';
import '../../photo_credit_fakes.dart';

class _FailingRecipes extends Fake implements RecipeRepository {
  @override
  Future<Result<List<Recipe>>> recipes() async => const Err(DataFailure());
}

void main() {
  const plov = 'assets/images/recipes/shah-plov.jpg';

  ProviderContainer container(
    FakePhotoCredits credits, {
    RecipeRepository? recipes,
  }) {
    return ProviderContainer.test(
      retry: (_, _) => null,
      overrides: [
        photoCreditRepositoryProvider.overrideWithValue(credits),
        recipeRepositoryProvider.overrideWithValue(
          recipes ?? seededRecipeRepository(),
        ),
      ],
    );
  }

  test('a photo gets the name of its dish', () async {
    final credits = FakePhotoCredits([creditFor(plov)]);

    final dishes = await container(credits).read(dishCreditsProvider.future);

    expect(dishes.single.nameIn('en'), 'Shah plov');
  });

  test('a photo no recipe uses is still credited', () async {
    final credits = FakePhotoCredits([creditFor('old.jpg')]);

    final dishes = await container(credits).read(dishCreditsProvider.future);

    expect(dishes.single.nameIn('en'), 'Original.jpg');
  });

  test('credits show even when the recipes fail', () async {
    final app = container(
      FakePhotoCredits([creditFor(plov)]),
      recipes: _FailingRecipes(),
    );

    final dishes = await app.read(dishCreditsProvider.future);

    expect(dishes.single.credit.author, 'Tubus');
    expect(dishes.single.dishName, isNull);
  });

  test('fails when the credits fail', () async {
    final app = container(FakePhotoCredits());

    await expectLater(
      app.read(dishCreditsProvider.future),
      throwsA(isA<DataFailure>()),
    );
  });
}
