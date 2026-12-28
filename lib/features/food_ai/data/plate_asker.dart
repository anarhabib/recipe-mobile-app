import 'dart:typed_data';

import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/food_ai_problem.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/features/food_ai/data/repositories/food_ai_repository_provider.dart';
import 'package:nush/features/food_ai/domain/entities/guessed_line.dart';
import 'package:nush/features/food_ai/domain/entities/plate_answer.dart';
import 'package:nush/features/food_ai/domain/entities/plate_guess.dart';
import 'package:nush/features/food_ai/domain/repositories/food_ai_repository.dart';
import 'package:nush/features/food_ai/domain/services/guessed_lines.dart';
import 'package:nush/features/nutrition/data/own_meals.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal_line.dart';
import 'package:nush/features/nutrition/domain/entities/photo_draft.dart';
import 'package:nush/features/nutrition/domain/services/photo_portion.dart';
import 'package:nush/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/repositories/recipe_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'plate_asker.g.dart';

/// Asks the AI what is on a plate, and finds our recipe and ingredients for
/// its answer.
class PlateAsker {
  const new({required this._ai, required this._recipes, required this._newId});

  final FoodAiRepository _ai;
  final RecipeRepository _recipes;

  /// Gives an id for a new own meal.
  final String Function() _newId;

  Future<Result<PlateAnswer>> ask(
    Uint8List photo, {
    required String languageCode,
  }) {
    return _asked(
      languageCode,
      (_) => _ai.plate(photo, languageCode: languageCode),
    );
  }

  /// Asks again with what the user wrote about the meal that has [lines].
  Future<Result<PlateAnswer>> fix(
    Uint8List photo, {
    required String note,
    required List<OwnMealLine> lines,
    required String languageCode,
  }) {
    return _asked(
      languageCode,
      (ingredientsById) => _ai.fixPlate(
        photo,
        note: note,
        lines: [
          for (final line in lines)
            GuessedLine(
              ingredientId: line.ingredientId,
              grams: PhotoPortion.grams([line], ingredientsById),
            ),
        ],
        languageCode: languageCode,
      ),
    );
  }

  /// What the meal page needs to show [answer] with its [photo].
  static PhotoDraft draftOf(PlateAnswer answer, Uint8List photo) {
    final recipe = answer.recipe;

    return PhotoDraft(
      meal: answer.meal,
      photo: photo,
      recipeId: recipe?.id,
      ourLines: recipe == null ? const [] : PhotoPortion.ofRecipe(recipe),
    );
  }

  Future<Result<PlateAnswer>> _asked(
    String languageCode,
    Future<Result<PlateGuess>> Function(Map<String, Ingredient>) askAi,
  ) async {
    // First what can fail without using up one of the user's turns.
    final recipes = await _recipes.recipes();
    if (recipes case Err(:final failure)) return Err(failure);
    final ingredients = await _recipes.allIngredients();
    if (ingredients case Err(:final failure)) return Err(failure);
    if ((recipes, ingredients) case (
      Ok(value: final all),
      Ok(value: final known),
    )) {
      final byId = {for (final one in known) one.id: one};

      return switch (await askAi(byId)) {
        Ok(value: final plate) => _answerFor(plate, all, byId, languageCode),
        Err(:final failure) => Err(failure),
      };
    }

    return const Err(DataFailure());
  }

  Result<PlateAnswer> _answerFor(
    PlateGuess guess,
    List<Recipe> recipes,
    Map<String, Ingredient> ingredientsById,
    String languageCode,
  ) {
    final matches = recipes.where((recipe) => recipe.id == guess.recipeId);
    final lines = GuessedLines.toOwnMeal(guess.lines, ingredientsById);
    if (matches.isEmpty && lines.isEmpty && guess.missing.isEmpty) {
      return const Err(FoodAiFailure(FoodAiProblem.notFound));
    }

    final recipe = matches.firstOrNull;

    return Ok(
      PlateAnswer(
        recipe: recipe,
        missing: guess.missing,
        // Hidden: one day's plate would only fill up "My meals".
        meal: OwnMeal(
          id: _newId(),
          name: recipe?.title.resolve(languageCode) ?? guess.name,
          lines: lines.isEmpty && recipe != null
              ? PhotoPortion.ofRecipe(recipe)
              : lines,
          isHidden: true,
          isEstimate: true,
        ),
      ),
    );
  }
}

@riverpod
PlateAsker plateAsker(Ref ref) {
  return PlateAsker(
    ai: ref.watch(foodAiRepositoryProvider),
    recipes: ref.watch(recipeRepositoryProvider),
    newId: ref.watch(ownMealsProvider.notifier).newId,
  );
}
