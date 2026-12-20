import 'package:mise/features/nutrition/domain/entities/daily_goals.dart';
import 'package:mise/features/nutrition/domain/entities/nutrient.dart';

/// Goals as JSON, one row per nutrient that isn't standard. The phone and
/// the account keep the same rows.
abstract final class GoalRows {
  static const nutrientKey = 'nutrient';
  static const _amountKey = 'amount';

  /// Always in the same order, whichever goal was picked first.
  static List<Map<String, Object?>> of(DailyGoals goals) {
    return [
      for (final nutrient in Nutrient.values)
        if (goals.picked[nutrient] case final amount?)
          {nutrientKey: nutrient.name, _amountKey: amount},
    ];
  }

  /// Skips rows that this app can't read.
  static DailyGoals read(Iterable<Object?> rows) {
    final picked = <Nutrient, int>{};

    for (final row in rows) {
      if (row case {
        nutrientKey: final String name,
        _amountKey: final int amount,
      }) {
        final nutrient = Nutrient.values.asNameMap()[name];
        if (nutrient == null || !nutrient.allows(amount)) continue;

        picked[nutrient] = amount;
      }
    }

    return DailyGoals(picked: picked);
  }
}
