import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/nutrition/domain/entities/day_result.dart';
import 'package:mise/features/nutrition/domain/services/goal_day.dart';
import 'package:mise/features/nutrition/domain/services/goal_weeks.dart';

/// [count] days in a row from [from].
List<DateTime> _days(DateTime from, int count) {
  return [
    for (var day = 0; day < count; day++)
      DateTime(from.year, from.month, from.day + day),
  ];
}

void main() {
  group('a day', () {
    DayResult? resultOf(double eaten, {bool isOver = true}) {
      return GoalDay.resultOf(eaten: eaten, goal: 2000, isOver: isOver);
    }

    test('is good within a tenth of the goal', () {
      expect(resultOf(1799), DayResult.missed);
      expect(resultOf(1800), DayResult.reached);
      expect(resultOf(2200), DayResult.reached);
      expect(resultOf(2201), DayResult.missed);
    });

    test('under the goal is judged only when it is over', () {
      expect(resultOf(900, isOver: false), isNull);
      expect(resultOf(1900, isOver: false), DayResult.reached);
      expect(resultOf(2500, isOver: false), DayResult.missed);
    });

    test('without meals is never judged', () {
      expect(resultOf(0), isNull);
    });
  });

  group('a week', () {
    // Over the end of a year, and from a Monday to a Sunday.
    final monday = DateTime(2026, 12, 28);

    test('needs seven days in a row, in any order', () {
      expect(GoalWeeks.endsOf(_days(monday, 6)), isEmpty);
      expect(GoalWeeks.endsOf(_days(monday, 7).reversed), [
        DateTime(2027, 1, 3),
      ]);
    });

    test('a gap starts the count again', () {
      final days = [..._days(monday, 6), ..._days(DateTime(2027, 1, 4), 6)];

      expect(GoalWeeks.endsOf(days), isEmpty);
    });

    test('a day counts for one week only', () {
      expect(GoalWeeks.endsOf(_days(monday, 13)), hasLength(1));
      expect(GoalWeeks.endsOf(_days(monday, 14)), hasLength(2));
      expect(GoalWeeks.endsOf(_days(monday, 14), after: DateTime(2027, 1, 3)), [
        DateTime(2027, 1, 10),
      ]);
    });
  });
}
