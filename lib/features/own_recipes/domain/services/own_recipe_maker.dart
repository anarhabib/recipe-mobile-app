import 'package:mise/core/l10n/localized_text.dart';
import 'package:mise/core/photos/own_photo_name.dart';
import 'package:mise/features/nutrition/domain/services/own_meal_calculator.dart';
import 'package:mise/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:mise/features/own_recipes/domain/entities/own_step.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/entities/recipe_step.dart';

/// Turns an own recipe into a [Recipe], so every screen that shows, cooks or
/// counts recipes works for it unchanged.
abstract final class OwnRecipeMaker {
  /// [own] with its ingredients looked up in [ingredientsById]. The user's
  /// words stand for every language: they wrote them in only one.
  static Recipe recipeOf(
    OwnRecipe own,
    Map<String, Ingredient> ingredientsById,
  ) {
    final summary = OwnMealCalculator.summarize(own.asMeal, ingredientsById);
    final photo = own.photo;

    return Recipe(
      id: own.recipeId,
      kitchenId: own.kitchenId,
      categories: {?own.category},
      title: LocalizedText(az: own.name),
      timeMinutes: own.timeMinutes,
      difficulty: own.difficulty,
      servings: own.servings,
      // Nobody has checked them, so nothing is promised.
      diets: const {},
      plateColors: summary.colors,
      ingredients: summary.lines,
      steps: [
        for (final (index, step) in own.steps.indexed) _stepOf(index, step),
      ],
      image: photo == null ? null : OwnPhotoName.imageOf(photo),
    );
  }

  static RecipeStep _stepOf(int index, OwnStep step) {
    final minutes = step.timerMinutes;

    return RecipeStep(
      stepNumber: index + 1,
      tag: const LocalizedText(az: ''),
      title: const LocalizedText(az: ''),
      text: LocalizedText(az: step.text),
      timer: minutes == null ? null : Duration(minutes: minutes),
    );
  }
}
