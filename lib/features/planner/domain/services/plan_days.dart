/// Which days can be planned and which weeks the Diary can show.
abstract final class PlanDays {
  /// The plan sheet offers this many days, today first.
  static const choiceCount = 14;

  /// How many weeks back and ahead of this one the Diary goes.
  static const weeksBack = 8;
  static const weeksAhead = 4;

  /// Whether a meal can be planned on [day]: today or later.
  static bool canPlan(DateTime day, DateTime today) => !day.isBefore(today);

  /// Whether [day] is after [today], so it has a plan and nothing eaten.
  static bool isAhead(DateTime day, DateTime today) => day.isAfter(today);

  /// The days the plan sheet offers: [choiceCount] days from [today].
  static List<DateTime> choices(DateTime today) {
    return [
      for (var index = 0; index < choiceCount; index++)
        DateTime(today.year, today.month, today.day + index),
    ];
  }

  /// The days the week menu fills: a week from tomorrow, because today is
  /// partly eaten already.
  static List<DateTime> menuDays(DateTime today) {
    return [
      for (var index = 1; index <= DateTime.daysPerWeek; index++)
        DateTime(today.year, today.month, today.day + index),
    ];
  }

  /// The day the plan sheet starts on: [preferred] when it can be planned
  /// and is offered, or else today.
  static DateTime firstChoice(DateTime today, DateTime? preferred) {
    if (preferred == null) return today;

    return choices(today).contains(preferred) ? preferred : today;
  }

  /// [weekOffset] kept between [weeksBack] weeks back and [weeksAhead]
  /// weeks ahead.
  static int clampWeek(int weekOffset) {
    return weekOffset.clamp(-weeksBack, weeksAhead);
  }

  /// The Monday of the week [weekOffset] weeks from the one with [today].
  static DateTime mondayOf(DateTime today, int weekOffset) {
    final shift =
        weekOffset * DateTime.daysPerWeek - (today.weekday - DateTime.monday);

    return DateTime(today.year, today.month, today.day + shift);
  }
}
