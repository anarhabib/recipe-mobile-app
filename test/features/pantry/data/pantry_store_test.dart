import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/features/pantry/data/pantry_store.dart';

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

    expect(app.read(pantryStoreProvider), {'salt', 'ghee'});
    expect(startApp().read(pantryStoreProvider), {'salt', 'ghee'});
  });

  test('an unreadable pantry starts empty', () async {
    for (final broken in ['not json', '{"a": 1}']) {
      await phone.write(StoreKey.pantry, broken);

      expect(startApp().read(pantryStoreProvider), isEmpty);
    }
  });
}
