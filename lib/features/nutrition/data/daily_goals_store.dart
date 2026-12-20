import 'dart:async';
import 'dart:convert';

import 'package:logging/logging.dart';
import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/features/nutrition/data/dtos/goal_rows.dart';
import 'package:mise/features/nutrition/domain/entities/daily_goals.dart';
import 'package:mise/features/nutrition/domain/entities/nutrient.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'daily_goals_store.g.dart';

/// The user's goals for a day. Saved on the phone.
///
/// It is in `data/`, not `presentation/`, so Recipe detail and Profile may
/// use it too.
@Riverpod(keepAlive: true)
class DailyGoalsStore extends _$DailyGoalsStore {
  @override
  DailyGoals build() {
    final saved = ref.watch(localStoreProvider).read(StoreKey.dailyGoals);
    if (saved == null) return const DailyGoals();

    try {
      final rows = jsonDecode(saved);

      return rows is List<Object?> ? GoalRows.read(rows) : const DailyGoals();
    } on FormatException catch (error) {
      Logger('DailyGoalsStore').warning('Could not read the goals', error);

      return const DailyGoals();
    }
  }

  void raise(Nutrient nutrient) => replace(state.raised(nutrient));

  void lower(Nutrient nutrient) => replace(state.lowered(nutrient));

  /// Goes back to the standard goals.
  void reset() => replace(const DailyGoals());

  /// Takes over goals from the calculator or the account.
  void replace(DailyGoals goals) {
    state = goals;
    unawaited(
      ref
          .read(localStoreProvider)
          .write(StoreKey.dailyGoals, jsonEncode(GoalRows.of(goals))),
    );
  }
}
