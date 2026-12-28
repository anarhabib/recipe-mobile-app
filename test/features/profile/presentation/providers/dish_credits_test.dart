import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/features/profile/data/repositories/photo_credit_repository_provider.dart';
import 'package:nush/features/profile/presentation/providers/dish_credits.dart';
import 'package:nush/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/recipe_credit.dart';
import 'package:nush/features/recipes/domain/repositories/recipe_repository.dart';

import '../../../../app/seeded_recipe_repository.dart';
import '../../../recipes/domain/recipe_builders.dart';
import '../../photo_credit_fakes.dart';

class _FailingRecipes extends Fake implements RecipeRepository {
  @override
  Future<Result<List<Recipe>>> recipes() async => const Err(DataFailure());
}

class _VersionedRecipes extends Fake implements RecipeRepository {
  @override
  Future<Result<List<Recipe>>> recipes() async {
    return Ok([testRecipe(id: 'plov').copyWith(image: 'shah-plov.jpg?v=2')]);
  }
}

class _PublishedRecipes extends Fake implements RecipeRepository {
  @override
  Future<Result<List<Recipe>>> recipes() async {
    final credit = RecipeCredit(
      title: 'Borscht',
      source: Uri.parse('https://example.org/photo'),
      author: 'Ann',
      license: 'CC BY 2.0',
      licenseLink: Uri.parse('https://example.org/license'),
    );
    final borscht = testRecipe(id: 'borscht');

    return Ok([borscht.copyWith(image: 'borscht.jpg?v=1', credit: credit)]);
  }
}

void main() {
  const plov = 'shah-plov.jpg';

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

  test('a published recipe brings the credit of its photo', () async {
    final app = container(
      FakePhotoCredits([creditFor(plov)]),
      recipes: _PublishedRecipes(),
    );

    final dishes = await app.read(dishCreditsProvider.future);

    expect(dishes.map((dish) => dish.credit.author), ['Tubus', 'Ann']);
    expect(dishes.last.image, 'borscht.jpg?v=1');
    expect(dishes.last.nameIn('en'), testRecipe(id: 'borscht').title.en);
  });

  test('the photo is shown in its newest version', () async {
    final app = container(
      FakePhotoCredits([creditFor(plov)]),
      recipes: _VersionedRecipes(),
    );

    final dishes = await app.read(dishCreditsProvider.future);

    expect(dishes.single.image, '$plov?v=2');
    expect(dishes.single.nameIn('en'), 'plov');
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
