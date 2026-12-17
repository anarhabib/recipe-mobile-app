import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/recipes/data/repositories/fake_recipe_repository.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';

void main() {
  test('the app reads recipes from the fake repository for now', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(
      container.read(recipeRepositoryProvider),
      isA<FakeRecipeRepository>(),
    );
  });

  test('every read gets the same repository, so the cache is kept', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final first = container.read(recipeRepositoryProvider);

    expect(container.read(recipeRepositoryProvider), same(first));
  });
}
