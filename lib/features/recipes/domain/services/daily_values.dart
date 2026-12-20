/// How much of a nutrient an adult needs in a day: the goals until the user
/// has their own (`DailyGoals`).
///
/// These are the reference values on US food labels (FDA, 2020), for a
/// 2 000 kcal diet.
abstract final class DailyValues {
  static const calories = 2000.0;

  /// In grams.
  static const carbs = 275.0;
  static const protein = 50.0;
  static const fat = 78.0;
  static const fiber = 28.0;
}
