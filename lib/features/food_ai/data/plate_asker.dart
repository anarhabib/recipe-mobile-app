import 'dart:typed_data';

import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/food_ai_problem.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/features/food_ai/data/repositories/food_ai_repository_provider.dart';
import 'package:nush/features/food_ai/domain/entities/plate_answer.dart';
import 'package:nush/features/food_ai/domain/entities/plate_guess.dart';
import 'package:nush/features/food_ai/domain/repositories/food_ai_repository.dart';
import 'package:nush/features/food_ai/domain/services/guessed_lines.dart';
import 'package:nush/features/nutrition/data/own_meals.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal.dart';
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
  }) async {
    // First what can fail without using up one of the user's turns.
    final recipes = await _recipes.recipes();
    if (recipes case Err(:final failure)) return Err(failure);
    final ingredients = await _recipes.allIngredients();
    if (ingredients case Err(:final failure)) return Err(failure);

    final guess = await _ai.plate(photo, languageCode: languageCode);

    return switch ((guess, recipes, ingredients)) {
      (Ok(value: final plate), Ok(value: final all), Ok(value: final known)) =>
        _answerFor(plate, all, known),
      (Err(:final failure), _, _) => Err(failure),
      _ => const Err(DataFailure()),
    };
  }

  Result<PlateAnswer> _answerFor(
    PlateGuess guess,
    List<Recipe> recipes,
    List<Ingredient> ingredients,
  ) {
    final matches = recipes.where((recipe) => recipe.id == guess.recipeId);
    final lines = GuessedLines.toOwnMeal(guess.lines, {
      for (final ingredient in ingredients) ingredient.id: ingredient,
    });
    if (matches.isEmpty && lines.isEmpty && guess.missing.isEmpty) {
      return const Err(FoodAiFailure(FoodAiProblem.notFound));
    }

    return Ok(
      PlateAnswer(
        recipe: matches.firstOrNull,
        portion: guess.portion,
        missing: guess.missing,
        // Hidden: one day's plate would only fill up "My meals".
        meal: OwnMeal(
          id: _newId(),
          name: guess.name,
          lines: lines,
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
