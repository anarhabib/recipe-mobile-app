import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/features/pantry/data/pantry_store.dart';
import 'package:nush/features/pantry/domain/entities/pantry_item.dart';

void main() {
  late MemoryLocalStore phone;

  setUp(() => phone = MemoryLocalStore());

  // One container is one run of the app; the store is the phone.
  ProviderContainer startApp() {
    return ProviderContainer.test(
      overrides: [localStoreProvider.overrideWithValue(phone)],
    );
  }

  test('what is at home is remembered', () {
    final app = startApp();
    app.read(pantryStoreProvider.notifier)
      ..toggle('salt')
      ..addAll({'salt', 'onion', 'ghee'})
      ..toggle('onion');

    expect(app.read(pantryStoreProvider).keys, {'salt', 'ghee'});
    expect(startApp().read(pantryStoreProvider).keys, {'salt', 'ghee'});
  });

  test('running low is kept, and buying it again fills it up', () async {
    await phone.write(StoreKey.pantry, '["milk"]');
    final app = startApp();
    final store = app.read(pantryStoreProvider.notifier)
      ..setLow('milk', isLow: true)
      ..setPlace('milk', PantryPlace.freezer);

    expect(startApp().read(pantryStoreProvider)['milk']?.isLow, isTrue);

    store.addAll({'milk'});
    final milk = app.read(pantryStoreProvider)['milk']!;

    expect(milk.isLow, isFalse);
    expect(milk.addedAt, isNotNull);
    expect(milk.place, PantryPlace.freezer);
  });

  test('an unreadable pantry starts empty', () async {
    for (final broken in ['not json', '{"a": 1}']) {
      await phone.write(StoreKey.pantry, broken);

      expect(startApp().read(pantryStoreProvider), isEmpty);
    }
  });
}
