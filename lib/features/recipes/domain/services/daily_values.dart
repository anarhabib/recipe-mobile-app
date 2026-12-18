/// How much of a nutrient an adult needs in a day, so a serving can be shown
/// as a share of it.
///
/// These are the reference values on US food labels (FDA, 2020), for a
/// 2 000 kcal diet. Phase 5 replaces them with the user's own goal.
abstract final class DailyValues {
  static const calories = 2000.0;

  /// In grams.
  static const carbs = 275.0;
  static const protein = 50.0;
  static const fat = 78.0;
  static const fiber = 28.0;

  /// [amount] as a share of [dailyValue], from 0 to 1. A serving with more
  /// than a whole day's worth shows as full.
  static double share(double amount, double dailyValue) {
    return (amount / dailyValue).clamp(0, 1).toDouble();
  }
}
