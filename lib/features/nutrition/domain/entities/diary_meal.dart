import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/nutrition/domain/entities/meal_log.dart';
import 'package:mise/features/recipes/domain/entities/nutrition.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';

part 'diary_meal.freezed.dart';

/// A logged meal with its recipe and what was eaten, ready to show.
@freezed
abstract class DiaryMeal with _$DiaryMeal {
  const factory({
    required MealLog log,
    required Recipe recipe,

    /// For the servings that were eaten, not per serving.
    required Nutrition nutrition,
  }) = _DiaryMeal;
}
