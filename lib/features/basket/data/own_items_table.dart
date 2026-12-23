import 'package:nush/core/storage/store_key.dart';
import 'package:nush/core/sync/sync_row.dart';
import 'package:nush/core/sync/synced_table.dart';
import 'package:nush/features/basket/data/own_items.dart';
import 'package:nush/features/basket/domain/entities/own_amount.dart';
import 'package:nush/features/basket/domain/entities/own_item.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

/// What the user typed into the basket, in the account.
class OwnItemsTable implements SyncedTable {
  const new(this._ref);

  final Ref _ref;

  @override
  String get name => 'basket_own_items';

  @override
  String get keyColumn => 'name';

  @override
  StoreKey get listKey => StoreKey.ownItems;

  @override
  StoreKey get copyKey => StoreKey.syncedOwnItems;

  @override
  ProviderListenable<Object?> get changes => ownItemsProvider;

  @override
  Future<void> ready() async {}

  /// The list has the newest first, rows have it last.
  @override
  List<SyncRow> get rows {
    final items = _ref.read(ownItemsProvider);

    return [for (final item in items.reversed) _rowOf(item)];
  }

  @override
  void replace(List<SyncRow> rows) {
    _ref.read(ownItemsProvider.notifier).replaceAll([
      for (final row in rows.reversed) ?_itemOf(row),
    ]);
  }

  @override
  SyncRow? clean(SyncRow row) {
    final item = _itemOf(row);

    return item == null ? null : _rowOf(item);
  }

  static SyncRow _rowOf(OwnItem item) {
    return {
      'name': item.name,
      'amount': item.amount?.value,
      'unit': item.amount?.unit.name,
      'is_bought': item.isBought,
    };
  }

  static OwnItem? _itemOf(SyncRow row) {
    if (row case {
      'name': final String name,
      'amount': final num? value,
      'unit': final String? unitName,
      'is_bought': final bool isBought,
    }) {
      final unit = OwnUnit.values.asNameMap()[unitName];
      // A unit from a newer app.
      if (unitName != null && unit == null) return null;

      return OwnItem(
        name: name,
        amount: value == null || unit == null
            ? null
            : OwnAmount(value.toDouble(), unit),
        isBought: isBought,
      );
    }

    return null;
  }
}
