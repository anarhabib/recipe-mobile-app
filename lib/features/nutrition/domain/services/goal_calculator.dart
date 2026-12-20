import 'dart:math';

import 'package:mise/features/nutrition/domain/entities/body_profile.dart';
import 'package:mise/features/nutrition/domain/entities/body_sex.dart';
import 'package:mise/features/nutrition/domain/entities/daily_goals.dart';
import 'package:mise/features/nutrition/domain/entities/nutrient.dart';
import 'package:mise/features/nutrition/domain/entities/weight_aim.dart';

/// Works out a day's goals from the user's body. The sources of all numbers
/// are in `docs/NUTRITION_GOALS.md`.
abstract final class GoalCalculator {
  /// Calories a day less to lose weight, or more to gain it.
  static const deficit = 500;
  static const surplus = 300;

  /// Losing weight never asks for less than this without a doctor.
  static const _leastForWomen = 1200.0;
  static const _leastForMen = 1500.0;

  static const _underweightBmi = 18.5;
  static const _overweightBmi = 25.0;

  // Grams of protein per kg of body weight.
  static const _proteinToKeep = 0.8;
  static const _proteinToChange = 1.6;

  // Shares of the day's calories. With at most 25% protein and 30% fat, at
  // least 45% is left for carbs.
  static const _leastProtein = 0.1;
  static const _mostProtein = 0.25;
  static const _fat = 0.3;

  static const _kcalPerProteinGram = 4;
  static const _kcalPerCarbGram = 4;
  static const _kcalPerFatGram = 9;
  static const double _fiberPerKcal = 14 / 1000;

  /// What the body burns in a day of complete rest (Mifflin-St Jeor, 1990).
  static double restingCalories(BodyProfile body) {
    final shared = 10 * body.weightKg + 6.25 * body.heightCm - 5 * body.age;

    return switch (body.sex) {
      .male => shared + 5,
      .female => shared - 161,
    };
  }

  /// What keeps the weight as it is.
  static double maintenanceCalories(BodyProfile body) {
    return restingCalories(body) * body.activity.factor;
  }

  /// The aim the goals are for. Someone who is underweight isn't helped to
  /// lose more.
  static WeightAim aimFor(BodyProfile body) {
    final isUnderweight = body.weightKg < _weightAt(_underweightBmi, body);

    return isUnderweight && body.aim == .lose ? .keep : body.aim;
  }

  static DailyGoals goalsFor(BodyProfile body) {
    final calories = _rounded(Nutrient.calories, _caloriesFor(body));
    final protein = _rounded(Nutrient.protein, _proteinFor(body, calories));
    final fat = _rounded(Nutrient.fat, calories * _fat / _kcalPerFatGram);
    final carbCalories =
        calories - protein * _kcalPerProteinGram - fat * _kcalPerFatGram;

    return DailyGoals(
      picked: {
        .calories: calories,
        .protein: protein,
        .carbs: _rounded(Nutrient.carbs, carbCalories / _kcalPerCarbGram),
        .fat: fat,
        .fiber: _rounded(Nutrient.fiber, calories * _fiberPerKcal),
      },
    );
  }

  static double _caloriesFor(BodyProfile body) {
    final maintenance = maintenanceCalories(body);

    return switch (aimFor(body)) {
      .keep => maintenance,
      .gain => maintenance + surplus,
      // A small person may need less than the limit to keep their weight.
      .lose => min(maintenance, max(maintenance - deficit, _leastFor(body))),
    };
  }

  static double _leastFor(BodyProfile body) {
    return body.sex == BodySex.male ? _leastForMen : _leastForWomen;
  }

  static double _proteinFor(BodyProfile body, int calories) {
    // Fat tissue needs little protein, so extra weight isn't counted.
    final weight = min(body.weightKg, _weightAt(_overweightBmi, body));
    final perKg = aimFor(body) == WeightAim.keep
        ? _proteinToKeep
        : _proteinToChange;

    return (weight * perKg).clamp(
      calories * _leastProtein / _kcalPerProteinGram,
      calories * _mostProtein / _kcalPerProteinGram,
    );
  }

  /// The weight that gives this person a body mass index of [bmi].
  static double _weightAt(double bmi, BodyProfile body) {
    final meters = body.heightCm / 100;

    return bmi * meters * meters;
  }

  static int _rounded(Nutrient nutrient, double amount) {
    final steps = (amount / nutrient.step).round();

    return (steps * nutrient.step).clamp(nutrient.min, nutrient.max);
  }
}
