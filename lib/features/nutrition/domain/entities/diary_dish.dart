import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal_summary.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';

part 'diary_dish.freezed.dart';

/// The dish of a diary line, found: a recipe or one of the user's meals.
@freezed
sealed class DiaryDish with _$DiaryDish {
  const factory recipe(Recipe recipe) = RecipeDiaryDish;

  const factory own(OwnMealSummary summary) = OwnDiaryDish;
}
