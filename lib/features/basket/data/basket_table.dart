import 'package:flutter_riverpod/flutter_riverpod.dart'
    show ProviderListenableSelect;
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/core/sync/sync_row.dart';
import 'package:mise/core/sync/synced_table.dart';
import 'package:mise/features/basket/data/basket_store.dart';
import 'package:mise/features/basket/domain/entities/basket_entry.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

/// The recipes of the basket in the account.
class BasketTable implements SyncedTable {
  const new(this._ref);

  final Ref _ref;

  @override
  String get name => 'basket_recipes';

  @override
  String get keyColumn => 'recipe_id';

  @override
  StoreKey get listKey => StoreKey.basket;

  @override
  StoreKey get copyKey => StoreKey.syncedBasket;

  @override
  ProviderListenable<Object?> get changes {
    return basketStoreProvider.select((basket) => basket.value);
  }

  @override
  Future<void> ready() => _ref.read(basketStoreProvider.future);

  @override
  List<SyncRow> get rows {
    final entries = _ref.read(basketStoreProvider).value ?? const [];

    return [for (final entry in entries) _rowOf(entry)];
  }

  @override
  void replace(List<SyncRow> rows) {
    _ref.read(basketStoreProvider.notifier).replaceAll([
      for (final row in rows) ?_entryOf(row),
    ]);
  }

  @override
  SyncRow? clean(SyncRow row) {
    final entry = _entryOf(row);

    return entry == null ? null : _rowOf(entry);
  }

  static SyncRow _rowOf(BasketEntry entry) {
    return {
      'recipe_id': entry.recipeId,
      'servings': entry.servings,
      'ingredient_ids': entry.ingredientIds,
      'bought_ids': entry.boughtIds.toList(),
    };
  }

  static BasketEntry? _entryOf(SyncRow row) {
    if (row case {
      'recipe_id': final String recipeId,
      'servings': final int servings,
      'ingredient_ids': final List<Object?> ingredientIds,
      'bought_ids': final List<Object?> boughtIds,
    }) {
      return BasketEntry(
        recipeId: recipeId,
        servings: servings,
        ingredientIds: ingredientIds.whereType<String>().toList(),
        boughtIds: boughtIds.whereType<String>().toSet(),
      );
    }

    return null;
  }
}
