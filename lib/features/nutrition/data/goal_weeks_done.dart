import 'dart:async';
import 'dart:convert';

import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/core/utils/today.dart';
import 'package:nush/features/nutrition/data/goal_days.dart';
import 'package:nush/features/nutrition/domain/entities/day_result.dart';
import 'package:nush/features/nutrition/domain/services/goal_weeks.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'goal_weeks_done.g.dart';

/// The last days of the weeks in which the goal was reached every day.
///
/// They are saved on the phone, so a badge stays after the goal changes or
/// an old meal is deleted. Today counts only when it is over: one more meal
/// could still take the badge away.
@Riverpod(keepAlive: true)
class GoalWeeksDone extends _$GoalWeeksDone {
  @override
  List<DateTime> build() {
    final store = ref.watch(localStoreProvider);
    final today = ref.watch(todayProvider);
    final days = ref.watch(goalDaysProvider).value ?? const {};

    final saved = _read(store.read(StoreKey.goalWeeks));
    final added = GoalWeeks.endsOf([
      for (final MapEntry(key: day, value: result) in days.entries)
        if (result == DayResult.reached && day.isBefore(today)) day,
    ], after: saved.lastOrNull);
    if (added.isEmpty) return saved;

    final all = [...saved, ...added];
    final texts = [for (final day in all) day.toIso8601String()];
    unawaited(store.write(StoreKey.goalWeeks, jsonEncode(texts)));

    return all;
  }

  /// What can't be read is left out.
  static List<DateTime> _read(String? saved) {
    if (saved == null) return const [];

    try {
      final texts = jsonDecode(saved);
      if (texts is! List<Object?>) return const [];

      return [for (final text in texts) ?DateTime.tryParse('$text')];
    } on FormatException {
      return const [];
    }
  }
}
