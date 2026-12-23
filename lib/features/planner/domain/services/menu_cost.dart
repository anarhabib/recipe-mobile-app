import 'dart:math';

import 'package:mise/features/nutrition/domain/entities/meal_slot.dart';
import 'package:mise/features/planner/domain/entities/menu_task.dart';
import 'package:mise/features/recipes/domain/entities/nutrition.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';

/// What is eaten at one meal of a day.
typedef MenuPortion = ({
  MealSlot slot,
  Nutrition nutrition,

  /// Null for an own meal.
  Recipe? recipe,
});

/// Says how far a menu is from what the user wants: 0 is perfect, and more
/// is worse. The weights are our own choice, not a source's. Calories
/// matter most, then not eating the same dish again.
class MenuCost {
  const new(this._goals);

  final Nutrition _goals;

  static const _caloriesOff = 20;
  static const _proteinMissing = 4;
  static const _fiberMissing = 2;
  static const _fatOver = 1.5;
  static const _sameKitchen = 0.4;

  static const _breakfastAgain = 2.5;
  static const _mainAgain = 7;
  static const _halfHourTooLong = 1.5;
  static const _perExtraServing = 0.6;

  /// Six more things to buy weigh less than eating the same dinner again.
  static const _toBuy = 1;

  /// Longest cooking times that cost nothing, in minutes.
  static const _workdayBreakfast = 30;
  static const _workdayMain = 60;
  static const _weekend = 120;

  /// How much of the day's goals a meal should bring. A snack has no share:
  /// a planned one makes the other meals smaller.
  static double _shareOf(MealSlot slot) => switch (slot) {
    .breakfast => 0.25,
    .lunch => 0.4,
    .dinner => 0.35,
    .snack => 0,
  };

  /// The cost of a day with [portions]. While some of its meals are still
  /// empty, only their part of the goals counts.
  double ofDay(List<MenuPortion> portions) {
    final share = portions
        .map((portion) => portion.slot)
        .toSet()
        .fold<double>(0, (sum, slot) => sum + _shareOf(slot));
    if (share == 0) return 0;

    double reached(double Function(Nutrition nutrition) amountOf) {
      final amount = portions.fold<double>(
        0,
        (sum, portion) => sum + amountOf(portion.nutrition),
      );

      return amount / (amountOf(_goals) * share);
    }

    return _caloriesOff * (reached((it) => it.calories) - 1).abs() +
        _proteinMissing * max(0, 1 - reached((it) => it.protein)) +
        _fiberMissing * max(0, 1 - reached((it) => it.fiber)) +
        _fatOver * max(0, reached((it) => it.fat) - 1) +
        _sameKitchen * _repeatedKitchens(portions);
  }

  /// The cost of eating [recipe] for [task], whatever else the day has.
  /// [timesElsewhere] is how often the rest of the menu has it already, and
  /// [missingCount] how many of its ingredients should have been at home.
  double ofDish(
    Recipe recipe,
    MenuTask task, {
    required double servings,
    required int timesElsewhere,
    int missingCount = 0,
  }) {
    final again = task.isBreakfast ? _breakfastAgain : _mainAgain;
    final minutesOver = max(0, recipe.timeMinutes - _minutesFor(task));

    return again * timesElsewhere +
        _halfHourTooLong * minutesOver / 30 +
        _perExtraServing * (servings - 1) +
        _toBuy * missingCount;
  }

  static int _minutesFor(MenuTask task) {
    if (task.cookingDay.weekday >= DateTime.saturday) return _weekend;

    return task.isBreakfast ? _workdayBreakfast : _workdayMain;
  }

  static int _repeatedKitchens(List<MenuPortion> portions) {
    final kitchens = [
      for (final portion in portions) ?portion.recipe?.kitchenId,
    ];

    return kitchens.length - kitchens.toSet().length;
  }
}
