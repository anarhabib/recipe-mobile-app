import 'package:nush/features/nutrition/domain/entities/meal_slot.dart';

/// Guesses which meal of the day is eaten at a certain time.
abstract final class MealSlotPicker {
  static const _breakfastFrom = 5;
  static const _lunchFrom = 11;
  static const _snackFrom = 16;
  static const _dinnerFrom = 17;
  static const _dinnerUntil = 23;

  /// Breakfast from 5:00, lunch from 11:00, dinner from 17:00 to 23:00, and
  /// a snack at any other hour.
  static MealSlot at(DateTime time) {
    return switch (time.hour) {
      >= _breakfastFrom && < _lunchFrom => MealSlot.breakfast,
      >= _lunchFrom && < _snackFrom => MealSlot.lunch,
      >= _dinnerFrom && < _dinnerUntil => MealSlot.dinner,
      _ => MealSlot.snack,
    };
  }
}
