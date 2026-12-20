import 'package:mise/core/storage/store_key.dart';
import 'package:mise/core/sync/sync_row.dart';
import 'package:mise/core/sync/synced_table.dart';
import 'package:mise/features/nutrition/data/daily_goals_store.dart';
import 'package:mise/features/nutrition/data/dtos/goal_rows.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

/// The daily goals in the account.
class DailyGoalsTable implements SyncedTable {
  const new(this._ref);

  final Ref _ref;

  @override
  String get name => 'daily_goals';

  @override
  String get keyColumn => GoalRows.nutrientKey;

  @override
  StoreKey get listKey => StoreKey.dailyGoals;

  @override
  StoreKey get copyKey => StoreKey.syncedGoals;

  @override
  ProviderListenable<Object?> get changes => dailyGoalsStoreProvider;

  @override
  Future<void> ready() async {}

  @override
  List<SyncRow> get rows => GoalRows.of(_ref.read(dailyGoalsStoreProvider));

  @override
  void replace(List<SyncRow> rows) {
    _ref.read(dailyGoalsStoreProvider.notifier).replace(GoalRows.read(rows));
  }

  @override
  SyncRow? clean(SyncRow row) => GoalRows.of(GoalRows.read([row])).firstOrNull;
}
