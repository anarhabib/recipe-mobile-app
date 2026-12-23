import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/nutrition/domain/entities/nutrient.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';

part 'daily_goals.freezed.dart';

/// How much the user wants to eat in a day.
///
/// Only what was [picked] is kept: worked out from the user's body
/// (`GoalCalculator`) or changed by hand. Without that the calories are the
/// reference value, and the other nutrients follow the calories.
@freezed
abstract class DailyGoals with _$DailyGoals {
  const factory({@Default(<Nutrient, int>{}) Map<Nutrient, int> picked}) =
      _DailyGoals;

  const new _();

  bool get isStandard => picked.isEmpty;

  /// All the goals together, to compare with what was eaten.
  Nutrition get asNutrition => Nutrition(
    calories: of(Nutrient.calories).toDouble(),
    protein: of(Nutrient.protein).toDouble(),
    carbs: of(Nutrient.carbs).toDouble(),
    fat: of(Nutrient.fat).toDouble(),
    fiber: of(Nutrient.fiber).toDouble(),
  );

  int of(Nutrient nutrient) => picked[nutrient] ?? _standardOf(nutrient);

  /// [amount] as a share of the goal, from 0 to 1. More than the goal shows
  /// as full.
  double share(Nutrient nutrient, double amount) {
    return (amount / of(nutrient)).clamp(0, 1).toDouble();
  }

  bool canRaise(Nutrient nutrient) => of(nutrient) < nutrient.max;

  bool canLower(Nutrient nutrient) => of(nutrient) > nutrient.min;

  /// One step up, to the next round number: 78 g becomes 80 g, not 83 g.
  DailyGoals raised(Nutrient nutrient) {
    final step = nutrient.step;

    return _with(nutrient, (of(nutrient) ~/ step + 1) * step);
  }

  /// One step down, to the next round number.
  DailyGoals lowered(Nutrient nutrient) {
    final step = nutrient.step;

    return _with(nutrient, ((of(nutrient) / step).ceil() - 1) * step);
  }

  DailyGoals _with(Nutrient nutrient, int amount) {
    return DailyGoals(
      picked: {...picked, nutrient: amount.clamp(nutrient.min, nutrient.max)},
    );
  }

  int _standardOf(Nutrient nutrient) {
    const calories = Nutrient.calories;
    if (nutrient == calories) return calories.dailyValue.round();

    final share = of(calories) / calories.dailyValue;

    return (nutrient.dailyValue * share).round();
  }
}
