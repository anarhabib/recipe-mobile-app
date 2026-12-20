import 'package:freezed_annotation/freezed_annotation.dart';

part 'own_meal_line.freezed.dart';

/// One ingredient of an own meal and how much of it.
///
/// Only the id is kept, so the numbers always come from the newest values
/// of the ingredient.
@freezed
abstract class OwnMealLine with _$OwnMealLine {
  const factory({
    required String ingredientId,

    /// In the ingredient's unit, for all the meal's servings.
    required double amount,
  }) = _OwnMealLine;
}
