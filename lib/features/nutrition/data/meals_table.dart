import 'package:flutter_riverpod/flutter_riverpod.dart'
    show ProviderListenableSelect;
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/core/sync/sync_row.dart';
import 'package:mise/core/sync/synced_table.dart';
import 'package:mise/features/nutrition/data/meal_log_store.dart';
import 'package:mise/features/nutrition/data/meal_rows.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

/// The diary in the account.
class MealsTable implements SyncedTable {
  const new(this._ref);

  final Ref _ref;

  @override
  String get name => 'meal_logs';

  @override
  String get keyColumn => 'id';

  @override
  StoreKey get listKey => StoreKey.mealLogs;

  @override
  StoreKey get copyKey => StoreKey.syncedMeals;

  @override
  ProviderListenable<Object?> get changes {
    return mealLogStoreProvider.select((meals) => meals.value);
  }

  @override
  Future<void> ready() => _ref.read(mealLogStoreProvider.future);

  @override
  List<SyncRow> get rows {
    return MealRows.of(_ref.read(mealLogStoreProvider).value ?? const []);
  }

  @override
  void replace(List<SyncRow> rows) {
    final meals = MealRows.mealsIn(rows);

    _ref.read(mealLogStoreProvider.notifier).replaceAll(meals);
  }

  @override
  SyncRow? clean(SyncRow row) => MealRows.clean(row);
}
