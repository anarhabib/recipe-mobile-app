import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/photos/own_photo_files.dart';
import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/features/own_recipes/data/own_recipes.dart';
import 'package:nush/features/recipes/data/favorite_recipes.dart';

import '../example_own_recipe.dart';

void main() {
  final photo = Uint8List.fromList([1, 2, 3]);

  ProviderContainer startApp([MemoryLocalStore? phone]) {
    return ProviderContainer.test(
      overrides: [
        localStoreProvider.overrideWithValue(phone ?? MemoryLocalStore()),
      ],
    );
  }

  test('a new recipe comes first, a changed one keeps its place', () async {
    final app = startApp();
    final recipes = app.read(ownRecipesProvider.notifier);
    await recipes.save(ownPorridge);
    await recipes.save(ownDraft);
    await recipes.save(ownPorridge.copyWith(servings: 3));

    expect(app.read(ownRecipesProvider), [
      ownDraft,
      ownPorridge.copyWith(servings: 3),
    ]);
  });

  test('the recipes are read back after a restart', () async {
    final phone = MemoryLocalStore();
    await startApp(phone).read(ownRecipesProvider.notifier).save(ownPorridge);

    expect(startApp(phone).read(ownRecipesProvider), [ownPorridge]);
  });

  test('unreadable saved recipes give an empty list', () {
    for (final text in ['not json', '{}', '[{"id": 1}]']) {
      final phone = MemoryLocalStore({StoreKey.ownRecipes: text});

      expect(startApp(phone).read(ownRecipesProvider), isEmpty, reason: text);
    }
  });

  test('a new photo takes the place of the one before', () async {
    final app = startApp();
    final recipes = app.read(ownRecipesProvider.notifier);
    final files = app.read(ownPhotoFilesProvider);
    await recipes.save(ownPorridge, newPhoto: photo);
    final first = app.read(ownRecipesProvider).single;
    expect(await files.read(first.photo!), photo);

    await Future<void>.delayed(const Duration(milliseconds: 2));
    await recipes.save(first, newPhoto: photo);
    await pumpEventQueue();
    final second = app.read(ownRecipesProvider).single;

    expect(second.photo, isNot(first.photo));
    expect(await files.read(first.photo!), isNull);
    expect(await files.read(second.photo!), photo);
  });

  test('a deleted recipe stays hidden for the diary, without its photo and '
      'heart', () async {
    final app = startApp();
    final recipes = app.read(ownRecipesProvider.notifier);
    await recipes.save(ownPorridge, newPhoto: photo);
    app.read(favoriteRecipesProvider.notifier).toggle(ownPorridge.recipeId);
    recipes.delete(ownPorridge.id);

    expect(app.read(ownRecipesProvider), [
      ownPorridge.copyWith(isHidden: true),
    ]);
    expect(app.read(favoriteRecipesProvider), isEmpty);
  });

  test('a deleted draft is gone', () async {
    final app = startApp();
    final recipes = app.read(ownRecipesProvider.notifier);
    await recipes.save(ownDraft);
    recipes.delete(ownDraft.id);

    expect(app.read(ownRecipesProvider), isEmpty);
  });
}
