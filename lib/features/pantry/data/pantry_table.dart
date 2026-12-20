import 'package:mise/core/storage/store_key.dart';
import 'package:mise/core/sync/sync_row.dart';
import 'package:mise/core/sync/synced_table.dart';
import 'package:mise/features/pantry/data/pantry_store.dart';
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
    return [for (final id in _ref.read(pantryStoreProvider)) _rowOf(id)];
  }

  @override
  void replace(List<SyncRow> rows) {
    _ref.read(pantryStoreProvider.notifier).replaceAll({
      for (final row in rows) ?_idOf(row),
    });
  }

  @override
  SyncRow? clean(SyncRow row) {
    final id = _idOf(row);

    return id == null ? null : _rowOf(id);
  }

  static SyncRow _rowOf(String id) => {'ingredient_id': id};

  static String? _idOf(SyncRow row) {
    return switch (row) {
      {'ingredient_id': final String id} => id,
      _ => null,
    };
  }
}
