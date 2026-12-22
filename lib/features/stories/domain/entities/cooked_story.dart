import 'package:mise/core/l10n/localized_text.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/services/nutrition_calculator.dart';

/// What the "Bişirdim" card shows: the dish, its kitchen, its time and the
/// real calories and protein of one serving, on the day it was cooked.
class CookedStory {
  const new({
    required this.recipeId,
    required this.dish,
    required this.kitchen,
    required this.minutes,
    required this.calories,
    required this.protein,
    required this.day,
    required this.photo,
    required this.plateColors,
    required this.stepCount,
  });

  /// Numbers come from the seed's ingredients (`NutritionCalculator`), so
  /// the card never shows a number the recipe can't give.
  factory of(Recipe recipe, {required Kitchen kitchen, required DateTime day}) {
    final serving = NutritionCalculator.perServing(recipe);

    return CookedStory(
      recipeId: recipe.id,
      dish: recipe.title,
      kitchen: kitchen.name,
      minutes: recipe.timeMinutes,
      calories: serving.calories.round(),
      protein: serving.protein.round(),
      day: DateTime(day.year, day.month, day.day),
      photo: recipe.image,
      plateColors: recipe.plateColors,
      stepCount: recipe.steps.length,
    );
  }

  final String recipeId;
  final LocalizedText dish;
  final LocalizedText kitchen;
  final int minutes;

  /// Per serving, rounded.
  final int calories;
  final int protein;
  final DateTime day;

  /// The photo on our server, such as `shah-plov.jpg?v=2`. Null when the
  /// recipe has none: the card shows the dish's colors instead.
  final String? photo;
  final List<int> plateColors;

  /// How many steps How to make had, for "Done · 6 steps".
  final int stepCount;
}
