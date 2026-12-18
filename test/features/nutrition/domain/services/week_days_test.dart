import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/nutrition/domain/services/week_days.dart';

void main() {
  final monday = DateTime(2026, 12, 14);
  final sunday = DateTime(2026, 12, 20);

  test('goes from Monday to Sunday', () {
    final week = WeekDays.containing(DateTime(2026, 12, 18));

    expect(week, hasLength(7));
    expect(week.first, monday);
    expect(week.last, sunday);
  });

  test('Monday and Sunday belong to the same week', () {
    expect(WeekDays.containing(monday), WeekDays.containing(sunday));
  });

  test('crosses the end of a year', () {
    final week = WeekDays.containing(DateTime(2027));

    expect(week.first, DateTime(2026, 12, 28));
    expect(week.last, DateTime(2027, 1, 3));
  });
}
