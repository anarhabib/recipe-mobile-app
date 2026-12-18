/// The calendar week, which starts on Monday in all our languages.
abstract final class WeekDays {
  /// Monday to Sunday of the week that has [date], each at midnight.
  static List<DateTime> containing(DateTime date) {
    final monday = date.day - (date.weekday - DateTime.monday);

    // DateTime rolls days below 1 or past the month's end into the next
    // month. Adding 24-hour durations would break when clocks change.
    return [
      for (var day = 0; day < DateTime.daysPerWeek; day++)
        DateTime(date.year, date.month, monday + day),
    ];
  }
}
