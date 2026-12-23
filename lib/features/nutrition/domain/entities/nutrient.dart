import 'package:nush/features/recipes/domain/services/daily_values.dart';

/// What a day's goal can be set for. Calories are in kcal, the others in
/// grams.
enum Nutrient {
  calories(DailyValues.calories, step: 50, min: 1200, max: 5000),
  protein(DailyValues.protein, step: 5, min: 20, max: 300),
  carbs(DailyValues.carbs, step: 5, min: 50, max: 800),
  fat(DailyValues.fat, step: 5, min: 20, max: 250),
  fiber(DailyValues.fiber, step: 1, min: 10, max: 80);

  new(
    this.dailyValue, {
    required this.step,
    required this.min,
    required this.max,
  });

  /// What an adult needs in a day of 2 000 kcal.
  final double dailyValue;

  /// How much one tap on + or − changes the goal.
  final int step;
  final int min;
  final int max;

  bool allows(int amount) => amount >= min && amount <= max;
}
