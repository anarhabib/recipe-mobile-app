import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/nutrition/domain/entities/meal_dish.dart';
import 'package:nush/features/nutrition/domain/entities/meal_slot.dart';

part 'meal_log.freezed.dart';

/// One line of the diary as it is stored: which dish was eaten, when and
/// how much. Its calories are not stored; they come from the dish.
@freezed
abstract class MealLog with _$MealLog {
  const factory({
    /// The day, at midnight.
    required DateTime date,
    required MealSlot slot,
    required MealDish dish,

    /// For a food ([FoodDish]) it is the amount eaten, in the ingredient's
    /// own unit: 30 g of walnuts, 2 apricots.
    @Default(1) double servings,
  }) = _MealLog;
}
