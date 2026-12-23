import 'package:mise/features/nutrition/domain/entities/own_meal_line.dart';
import 'package:mise/features/nutrition/domain/services/own_meal_edits.dart';
import 'package:mise/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:mise/features/own_recipes/domain/entities/own_step.dart';
import 'package:mise/features/own_recipes/domain/entities/remix_source.dart';
import 'package:mise/features/own_recipes/domain/services/own_recipe_edits.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/entities/recipe_step.dart';

/// Turns somebody else's recipe into an own one that the user can change.
abstract final class RemixMaker {
  /// Fills the empty recipe [blank] with [recipe] and its [steps], in the
  /// user's language. [handle] is the author's name, or null for one of the
  /// app's recipes.
  ///
  /// The photo isn't taken over: it is the author's, and shows their dish.
  /// Nobody else sees the remix until the user says so.
  static OwnRecipe remixOf(
    Recipe recipe, {
    required OwnRecipe blank,
    required List<RecipeStep> steps,
    required String languageCode,
    required String? handle,
  }) {
    final name = recipe.title.resolve(languageCode);

    return blank.copyWith(
      name: _cut(name, OwnMealEdits.maxNameLength),
      kitchenId: recipe.kitchenId,
      category: recipe.categories.firstOrNull,
      difficulty: recipe.difficulty,
      timeMinutes: recipe.timeMinutes.clamp(
        OwnRecipeEdits.minMinutes,
        OwnRecipeEdits.maxMinutes,
      ),
      servings: recipe.servings.clamp(
        OwnMealEdits.minServings,
        OwnMealEdits.maxServings,
      ),
      lines: [
        for (final line in recipe.ingredients)
          OwnMealLine(ingredientId: line.ingredient.id, amount: line.amount),
      ],
      steps: [
        for (final step in steps.take(OwnRecipeEdits.maxSteps))
          _stepOf(step, languageCode),
      ],
      remixOf: RemixSource(recipeId: recipe.id, handle: handle),
    );
  }

  /// Only the text: a step of an own recipe has no title. A timer is in whole
  /// minutes there, so 90 seconds become 2.
  static OwnStep _stepOf(RecipeStep step, String languageCode) {
    final timer = step.timer;
    final minutes = timer == null
        ? null
        : (timer.inSeconds / Duration.secondsPerMinute).ceil();

    return OwnStep(
      text: _cut(step.text.resolve(languageCode), OwnRecipeEdits.maxStepLength),
      timerMinutes: minutes?.clamp(1, OwnRecipeEdits.maxTimer),
    );
  }

  static String _cut(String text, int length) {
    return text.length <= length ? text : text.substring(0, length);
  }
}
