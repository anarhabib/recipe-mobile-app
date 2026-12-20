/// Finds the weeks in which the goal was reached every day.
abstract final class GoalWeeks {
  /// The last day of each run of seven [reachedDays]. Any weekday can start
  /// one. A day counts once, so 14 days in a row are two weeks, and only
  /// days later than [after] count.
  static List<DateTime> endsOf(
    Iterable<DateTime> reachedDays, {
    DateTime? after,
  }) {
    final days = [
      for (final day in reachedDays)
        if (after == null || day.isAfter(after)) day,
    ]..sort();
    final ends = <DateTime>[];
    var inARow = 0;
    DateTime? expected;

    for (final day in days) {
      inARow = day == expected ? inARow + 1 : 1;
      if (inARow == DateTime.daysPerWeek) {
        ends.add(day);
        inARow = 0;
      }
      expected = DateTime(day.year, day.month, day.day + 1);
    }

    return ends;
  }
}
