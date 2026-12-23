import 'package:nush/features/nutrition/domain/entities/day_result.dart';

/// How a day stands against the calorie goal, and when the user hears about
/// it. Amounts are in kcal.
abstract final class GoalDay {
  /// Late enough for dinner, early enough not to wake anyone.
  static const _hour = 20;
  static const _minute = 30;

  /// The goal is an estimate, so the last tenth doesn't count as missing.
  static const _enough = 0.9;

  /// For the same reason, a tenth over the goal is still a good day.
  static const _stillFine = 1.1;

  static bool isShort({required double eaten, required int goal}) {
    return eaten < goal * _enough;
  }

  /// Whether a meal has just taken the day over the goal. The next meals
  /// don't say it again.
  static bool hasJustPassed({
    required double before,
    required double now,
    required int goal,
  }) {
    return before <= goal && now > goal;
  }

  /// Null for an empty day, and for a day under the goal that [isOver] is
  /// false for: there is still time to eat.
  static DayResult? resultOf({
    required double eaten,
    required int goal,
    required bool isOver,
  }) {
    if (eaten <= 0) return null;
    if (eaten > goal * _stillFine) return .missed;
    if (!isShort(eaten: eaten, goal: goal)) return .reached;

    return isOver ? .missed : null;
  }

  static DateTime eveningOf(DateTime day) {
    return DateTime(day.year, day.month, day.day, _hour, _minute);
  }
}
