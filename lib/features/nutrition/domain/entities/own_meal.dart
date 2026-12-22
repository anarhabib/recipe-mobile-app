import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal_line.dart';

part 'own_meal.freezed.dart';

/// A meal the user put together from ingredients, such as their morning
/// oats. Its calories are never typed in: they come from the ingredients.
@freezed
abstract class OwnMeal with _$OwnMeal {
  const factory({
    /// Made on the phone when the meal is first saved.
    required String id,

    /// As the user typed it, in their own language.
    required String name,

    /// How many servings [lines] make.
    @Default(1) int servings,
    @Default(<OwnMealLine>[]) List<OwnMealLine> lines,

    /// Taken off the user's list of meals. It stays, so the days it was
    /// eaten keep their numbers.
    @Default(false) bool isHidden,

    /// The amounts were judged from a photo, so its numbers are shown with
    /// ≈.
    @Default(false) bool isEstimate,
  }) = _OwnMeal;
}
