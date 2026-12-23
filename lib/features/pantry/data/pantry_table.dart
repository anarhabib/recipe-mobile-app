import 'package:nush/core/storage/store_key.dart';
import 'package:nush/core/sync/sync_row.dart';
import 'package:nush/core/sync/synced_table.dart';
import 'package:nush/features/pantry/data/pantry_item_json.dart';
import 'package:nush/features/pantry/data/pantry_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

/// The ingredients at home in the account.
class PantryTable implements SyncedTable {
  const new(this._ref);

  final Ref _ref;

  @override
  String get name => 'pantry_items';

  @override
  String get keyColumn => 'ingredient_id';

  @override
  StoreKey get listKey => StoreKey.pantry;

  @override
  StoreKey get copyKey => StoreKey.syncedPantry;

  @override
  ProviderListenable<Object?> get changes => pantryStoreProvider;

  @override
  Future<void> ready() async {}

  @override
  List<SyncRow> get rows {
    return [
      for (final item in _ref.read(pantryStoreProvider).values)
        PantryItemJson.write(item),
    ];
  }

  @override
  void replace(List<SyncRow> rows) {
    _ref.read(pantryStoreProvider.notifier).replaceAll({
      for (final item in rows.map(PantryItemJson.read).nonNulls) item.id: item,
    });
  }

  @override
  SyncRow? clean(SyncRow row) {
    final item = PantryItemJson.read(row);

    return item == null ? null : PantryItemJson.write(item);
  }
}
