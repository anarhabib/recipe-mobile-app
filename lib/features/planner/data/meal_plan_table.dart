import 'package:mise/core/storage/store_key.dart';
import 'package:mise/core/sync/sync_row.dart';
import 'package:mise/core/sync/synced_table.dart';
import 'package:mise/features/nutrition/data/meal_rows.dart';
import 'package:mise/features/planner/data/meal_plan_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

/// The meal plan in the account.
class MealPlanTable implements SyncedTable {
  const new(this._ref);

  final Ref _ref;

  @override
  String get name => 'meal_plans';

  @override
  String get keyColumn => 'id';

  @override
  StoreKey get listKey => StoreKey.mealPlan;

  @override
  StoreKey get copyKey => StoreKey.syncedMealPlan;

  @override
  ProviderListenable<Object?> get changes => mealPlanStoreProvider;

  /// The plan is read from the phone at once.
  @override
  Future<void> ready() => Future.value();

  @override
  List<SyncRow> get rows => MealRows.of(_ref.read(mealPlanStoreProvider));

  @override
  void replace(List<SyncRow> rows) {
    final meals = MealRows.mealsIn(rows);

    _ref.read(mealPlanStoreProvider.notifier).replaceAll(meals);
  }

  @override
  SyncRow? clean(SyncRow row) => MealRows.clean(row);
}
