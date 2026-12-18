import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/storage/local_store.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/features/basket/data/repositories/local_basket_repository.dart';
import 'package:mise/features/basket/domain/entities/basket_entry.dart';

/// A phone with a full disk.
class _FullStore implements LocalStore {
  @override
  String? read(StoreKey key) => null;

  @override
  Future<void> write(StoreKey key, String value) async {
    throw HiveError('Disk full');
  }
}

void main() {
  Future<List<BasketEntry>> load(Map<StoreKey, String> saved) async {
    final repository = LocalBasketRepository(MemoryLocalStore(saved));

    return (await repository.entries() as Ok<List<BasketEntry>>).value;
  }

  test('the first start has an empty basket', () async {
    expect(await load({}), isEmpty);
  });

  for (final broken in ['not json', '{}', '[1]', '[{"recipe_id": 5}]']) {
    test('a basket saved as $broken starts empty', () async {
      expect(await load({StoreKey.basket: broken}), isEmpty);
    });
  }

  test('a failed save is a DataFailure, not an exception', () async {
    final result = await LocalBasketRepository(_FullStore()).save([]);

    expect((result as Err<void>).failure, isA<DataFailure>());
  });
}
