import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/nutrition/domain/entities/diary_dish.dart';
import 'package:nush/features/nutrition/domain/entities/meal_log.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';

part 'diary_meal.freezed.dart';

/// A logged meal with its dish and what was eaten, ready to show.
@freezed
abstract class DiaryMeal with _$DiaryMeal {
  const factory({
    required MealLog log,
    required DiaryDish dish,

    /// For the servings that were eaten, not per serving.
    required Nutrition nutrition,
  }) = _DiaryMeal;

  const new _();

  /// The recipe, or null for an own meal or a food.
  Recipe? get recipe => switch (dish) {
    RecipeDiaryDish(:final recipe) => recipe,
    OwnDiaryDish() || FoodDiaryDish() => null,
  };

  /// The dish's name as the user reads it. An own meal has only the name
  /// the user typed.
  String nameIn(String languageCode) => switch (dish) {
    RecipeDiaryDish(:final recipe) => recipe.title.resolve(languageCode),
    OwnDiaryDish(:final summary) => summary.meal.name,
    FoodDiaryDish(:final ingredient) => ingredient.name.resolve(languageCode),
  };

  /// True when the numbers are made from a similar food's, shown with ≈.
  bool get isApproximate => switch (dish) {
    RecipeDiaryDish(:final recipe) => recipe.isApproximate,
    OwnDiaryDish(:final summary) => summary.isApproximate,
    FoodDiaryDish(:final ingredient) => ingredient.isApproximate,
  };
}
