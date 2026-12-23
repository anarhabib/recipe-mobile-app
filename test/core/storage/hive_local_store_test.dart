import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/storage/hive_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/features/basket/data/repositories/local_basket_repository.dart';
import 'package:nush/features/basket/domain/entities/basket_entry.dart';

void main() {
  late Directory folder;

  setUp(() async {
    folder = await Directory.systemTemp.createTemp('nush_hive_test');
    Hive.init(folder.path);
  });

  tearDown(() async {
    await Hive.close();
    await folder.delete(recursive: true);
  });

  /// Closes the file and reads it again, as a new start of the app does.
  Future<HiveLocalStore> restart() async {
    await Hive.close();

    return await HiveLocalStore.open();
  }

  test('a value that was never saved is null', () async {
    final store = await HiveLocalStore.open();

    expect(store.read(StoreKey.language), isNull);
  });

  test('a value survives a restart', () async {
    final store = await HiveLocalStore.open();
    await store.write(StoreKey.language, 'ru');

    expect((await restart()).read(StoreKey.language), 'ru');
  });

  test('the basket survives a restart with its ticks', () async {
    const entry = BasketEntry(
      recipeId: 'plov',
      servings: 6,
      ingredientIds: ['rice', 'onion'],
      boughtIds: {'onion'},
    );
    final store = await HiveLocalStore.open();
    await LocalBasketRepository(store).save([entry]);

    final result = await LocalBasketRepository(await restart()).entries();

    expect((result as Ok<List<BasketEntry>>).value, [entry]);
  });
}
