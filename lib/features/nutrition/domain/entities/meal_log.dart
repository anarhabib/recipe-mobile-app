import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/nutrition/domain/entities/meal_slot.dart';

part 'meal_log.freezed.dart';

/// One line of the diary as it is stored: which recipe was eaten, when and
/// how much. Its calories are not stored; they come from the recipe.
@freezed
abstract class MealLog with _$MealLog {
  const factory({
    /// The day, at midnight.
    required DateTime date,
    required MealSlot slot,
    required String recipeId,
    @Default(1) double servings,
  }) = _MealLog;
}
