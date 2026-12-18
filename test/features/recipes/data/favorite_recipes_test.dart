import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/features/recipes/data/favorite_recipes.dart';

void main() {
  late MemoryLocalStore phone;

  setUp(() => phone = MemoryLocalStore());

  // One container is one run of the app; the store is the phone.
  ProviderContainer startApp() {
    return ProviderContainer.test(
      overrides: [localStoreProvider.overrideWithValue(phone)],
    );
  }

  test('favorites are remembered, newest first', () {
    startApp().read(favoriteRecipesProvider.notifier)
      ..add('plov')
      ..add('menemen')
      ..add('plov');

    expect(startApp().read(favoriteRecipesProvider), ['menemen', 'plov']);
  });

  test('toggle adds and removes', () {
    final app = startApp();
    final favorites = app.read(favoriteRecipesProvider.notifier)
      ..toggle('plov');
    expect(app.read(favoriteRecipesProvider), ['plov']);

    favorites.toggle('plov');
    expect(app.read(favoriteRecipesProvider), isEmpty);
    expect(startApp().read(favoriteRecipesProvider), isEmpty);
  });

  test('unreadable favorites start empty', () async {
    for (final broken in ['not json', '{"a": 1}']) {
      await phone.write(StoreKey.favorites, broken);

      expect(startApp().read(favoriteRecipesProvider), isEmpty);
    }
  });
}
