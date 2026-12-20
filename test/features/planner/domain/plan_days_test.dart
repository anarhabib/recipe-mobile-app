import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/planner/domain/services/plan_days.dart';

void main() {
  // A Friday.
  final today = DateTime(2026, 12, 18);

  test('today and later can be planned, yesterday not', () {
    expect(PlanDays.canPlan(today, today), isTrue);
    expect(PlanDays.canPlan(DateTime(2026, 12, 25), today), isTrue);
    expect(PlanDays.canPlan(DateTime(2026, 12, 17), today), isFalse);
    expect(PlanDays.isAhead(today, today), isFalse);
  });

  test('offers 14 days from today, across the new year', () {
    final days = PlanDays.choices(today);

    expect(days, hasLength(14));
    expect(days.first, today);
    expect(days.last, DateTime(2026, 12, 31));
    expect(PlanDays.choices(DateTime(2026, 12, 25)).last, DateTime(2027, 1, 7));
  });

  test('starts on the picked day only when it is offered', () {
    final saturday = DateTime(2026, 12, 19);

    expect(PlanDays.firstChoice(today, saturday), saturday);
    expect(PlanDays.firstChoice(today, DateTime(2026, 12, 17)), today);
    expect(PlanDays.firstChoice(today, DateTime(2027, 2, 3)), today);
    expect(PlanDays.firstChoice(today, null), today);
  });

  test('finds the Monday of a week, within the limits', () {
    expect(PlanDays.mondayOf(today, 0), DateTime(2026, 12, 14));
    expect(PlanDays.mondayOf(today, 1), DateTime(2026, 12, 21));
    expect(PlanDays.mondayOf(today, -1), DateTime(2026, 12, 7));
    expect(PlanDays.clampWeek(9), 4);
    expect(PlanDays.clampWeek(-20), -8);
  });
}
