import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/features/basket/data/own_items.dart';
import 'package:mise/features/basket/domain/entities/own_item.dart';

void main() {
  const bread = OwnItem(name: 'Çörək');
  const napkins = OwnItem(name: 'Salfet');

  ProviderContainer startApp([MemoryLocalStore? phone]) {
    return ProviderContainer.test(
      overrides: [
        localStoreProvider.overrideWithValue(phone ?? MemoryLocalStore()),
      ],
    );
  }

  test('a new item comes first, without spaces around it', () {
    final app = startApp();
    app.read(ownItemsProvider.notifier)
      ..add('Çörək')
      ..add('  Salfet ')
      ..add('   ');

    expect(app.read(ownItemsProvider), [napkins, bread]);
  });

  test('the same thing is not listed twice, and is to buy again', () {
    final app = startApp();
    app.read(ownItemsProvider.notifier)
      ..add('çörək')
      ..toggle(const OwnItem(name: 'çörək'))
      ..add('Salfet')
      ..add('Çörək');

    expect(app.read(ownItemsProvider), [bread, napkins]);
  });

  test('can be ticked, unticked and removed', () {
    final app = startApp();
    final items = app.read(ownItemsProvider.notifier)
      ..add('Çörək')
      ..toggle(bread);
    final bought = bread.copyWith(isBought: true);
    expect(app.read(ownItemsProvider), [bought]);

    items.toggle(bought);
    expect(app.read(ownItemsProvider), [bread]);

    items.remove(bread);
    expect(app.read(ownItemsProvider), isEmpty);
  });

  test('are remembered with their ticks', () {
    final phone = MemoryLocalStore();
    startApp(phone).read(ownItemsProvider.notifier)
      ..add('Çörək')
      ..toggle(bread)
      ..add('Salfet');

    expect(startApp(phone).read(ownItemsProvider), [
      napkins,
      bread.copyWith(isBought: true),
    ]);
  });

  for (final broken in ['no json', '{}', '[{"name": 5}]']) {
    test('$broken on the phone starts an empty list', () {
      final phone = MemoryLocalStore({StoreKey.ownItems: broken});

      expect(startApp(phone).read(ownItemsProvider), isEmpty);
    });
  }
}
