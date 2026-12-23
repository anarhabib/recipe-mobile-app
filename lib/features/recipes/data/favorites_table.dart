import 'package:nush/core/storage/store_key.dart';
import 'package:nush/core/sync/sync_row.dart';
import 'package:nush/core/sync/synced_table.dart';
import 'package:nush/features/recipes/data/favorite_recipes.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

/// The favorite recipes in the account.
class FavoritesTable implements SyncedTable {
  const new(this._ref);

  final Ref _ref;

  @override
  String get name => 'favorites';

  @override
  String get keyColumn => 'recipe_id';

  @override
  StoreKey get listKey => StoreKey.favorites;

  @override
  StoreKey get copyKey => StoreKey.syncedFavorites;

  @override
  ProviderListenable<Object?> get changes => favoriteRecipesProvider;

  @override
  Future<void> ready() async {}

  /// The list has the newest first, rows have it last.
  @override
  List<SyncRow> get rows {
    final ids = _ref.read(favoriteRecipesProvider);

    return [for (final id in ids.reversed) _rowOf(id)];
  }

  @override
  void replace(List<SyncRow> rows) {
    final ids = [for (final row in rows.reversed) ?_idOf(row)];

    _ref.read(favoriteRecipesProvider.notifier).replaceAll(ids);
  }

  @override
  SyncRow? clean(SyncRow row) {
    final id = _idOf(row);

    return id == null ? null : _rowOf(id);
  }

  static SyncRow _rowOf(String id) => {'recipe_id': id};

  static String? _idOf(SyncRow row) {
    return switch (row) {
      {'recipe_id': final String id} => id,
      _ => null,
    };
  }
}
