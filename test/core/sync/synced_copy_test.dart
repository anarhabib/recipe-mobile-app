import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/core/sync/synced_copy.dart';

void main() {
  const key = StoreKey.syncedFavorites;

  test('a saved copy is read back', () {
    final phone = MemoryLocalStore();
    const SyncedCopy(
      userId: 'anna-id',
      rows: [
        {'recipe_id': 'shah-plov'},
      ],
    ).save(phone, key);

    final copy = SyncedCopy.read(phone, key);

    expect(copy.userId, 'anna-id');
    expect(copy.rows, [
      {'recipe_id': 'shah-plov'},
    ]);
  });

  test('a missing, empty or damaged copy counts as none', () {
    for (final text in [null, '', '{not json', '{"rows": []}']) {
      final phone = MemoryLocalStore({key: ?text});

      expect(SyncedCopy.read(phone, key), same(SyncedCopy.none), reason: text);
    }
  });

  test('forgetting all copies empties every one', () {
    final phone = MemoryLocalStore();
    const SyncedCopy(userId: 'anna-id', rows: []).save(phone, key);
    const SyncedCopy(
      userId: 'anna-id',
      rows: [],
    ).save(phone, StoreKey.syncedOwnMeals);

    SyncedCopy.forgetAll(phone);

    expect(SyncedCopy.read(phone, key), same(SyncedCopy.none));
    expect(phone.read(StoreKey.syncedOwnMeals), '');
  });
}
