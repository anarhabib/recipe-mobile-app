import 'package:nush/features/food_ai/domain/entities/fridge_scan.dart';
import 'package:nush/features/food_ai/domain/entities/guessed_line.dart';
import 'package:nush/features/food_ai/domain/entities/meal_idea.dart';
import 'package:nush/features/food_ai/domain/entities/plate_guess.dart';

/// Reads the answers of the Edge Function `food-ai`. Each gives null when
/// the answer isn't in the shape that this app version knows.
abstract final class FoodAnswers {
  static PlateGuess? plate(Object? json) {
    if (json case {
      'recipe_id': final String? recipeId,
      'portion': final num portion,
      'name': final String name,
      'lines': final List<Object?> lines,
    }) {
      return PlateGuess(
        recipeId: recipeId,
        portion: portion.toDouble(),
        name: name,
        lines: _linesOf(lines),
      );
    }

    return null;
  }

  static FridgeScan? fridge(Object? json) {
    if (json case {'ingredient_ids': final List<Object?> ids}) {
      return FridgeScan(
        seenIds: ids.whereType<String>().toSet(),
        // An older function sends none.
        unsureIds: switch (json['unsure_ids']) {
          final List<Object?> unsure => unsure.whereType<String>().toSet(),
          _ => const {},
        },
      );
    }

    return null;
  }

  static MealIdea? idea(Object? json) {
    if (json case {
      'name': final String name,
      'servings': final int servings,
      'lines': final List<Object?> lines,
      'steps': final List<Object?> steps,
    }) {
      return MealIdea(
        name: name,
        servings: servings,
        lines: _linesOf(lines),
        steps: steps.whereType<String>().toList(),
      );
    }

    return null;
  }

  static List<GuessedLine> _linesOf(List<Object?> lines) {
    return [
      for (final line in lines)
        if (line case {
          'ingredient_id': final String ingredientId,
          'grams': final num grams,
        })
          GuessedLine(ingredientId: ingredientId, grams: grams.toDouble()),
    ];
  }
}
