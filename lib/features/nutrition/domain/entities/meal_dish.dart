import 'package:freezed_annotation/freezed_annotation.dart';

part 'meal_dish.freezed.dart';

/// What a diary line points to: one of the app's recipes, or a meal the
/// user put together.
@freezed
sealed class MealDish with _$MealDish {
  /// A recipe of the catalog, by its id.
  const factory recipe(String id) = RecipeDish;

  /// One of the user's own meals, by its id (`OwnMeal.id`).
  const factory own(String id) = OwnDish;
}
