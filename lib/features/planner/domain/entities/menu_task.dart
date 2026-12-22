import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/nutrition/domain/entities/meal_slot.dart';

part 'menu_task.freezed.dart';

/// One meal of one day. The day is at midnight.
typedef MenuMeal = ({DateTime date, MealSlot slot});

/// One dish the week menu has to choose, and the meals it is eaten at. A
/// dinner that is also tomorrow's lunch is one task with two meals.
@freezed
abstract class MenuTask with _$MenuTask {
  /// [meals] has at least one meal, the day it is cooked first.
  const factory({required List<MenuMeal> meals}) = _MenuTask;

  const new _();

  bool get isBreakfast => meals.first.slot == MealSlot.breakfast;

  /// The day the dish is cooked.
  DateTime get cookingDay => meals.first.date;
}
