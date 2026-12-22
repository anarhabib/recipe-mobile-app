import 'package:mise/core/errors/result.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/features/food_ai/data/repositories/food_ai_repository_provider.dart';
import 'package:mise/features/food_ai/domain/entities/meal_idea.dart';
import 'package:mise/features/food_ai/domain/services/guessed_lines.dart';
import 'package:mise/features/nutrition/data/all_ingredients.dart';
import 'package:mise/features/nutrition/data/own_meals.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal_summary.dart';
import 'package:mise/features/nutrition/domain/services/own_meal_calculator.dart';
import 'package:mise/features/pantry/data/pantry_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pantry_idea.g.dart';

/// An idea as an own meal with its numbers, and how to cook it.
typedef IdeaMeal = ({OwnMealSummary summary, List<String> steps});

/// A meal from what is at home. It asks the AI once, when the page opens;
/// invalidating it asks for another idea. Throws the failure.
@riverpod
Future<IdeaMeal> pantryIdea(Ref ref) async {
  final ai = ref.watch(foodAiRepositoryProvider);
  final newId = ref.watch(ownMealsProvider.notifier).newId;
  // Read, not watched: a change must not use up another turn.
  final atHomeIds = ref.read(pantryStoreProvider);
  final languageCode = ref.read(appLocaleProvider).languageCode;
  final ingredients = await ref.watch(allIngredientsProvider.future);

  final idea = switch (await ai.idea(atHomeIds, languageCode: languageCode)) {
    Ok<MealIdea>(:final value) => value,
    Err<MealIdea>(:final failure) => throw failure,
  };
  final byId = {
    for (final ingredient in ingredients) ingredient.id: ingredient,
  };
  final meal = OwnMeal(
    id: newId(),
    name: idea.name,
    servings: idea.servings,
    lines: GuessedLines.toOwnMeal(idea.lines, byId),
  );

  return (summary: OwnMealCalculator.summarize(meal, byId), steps: idea.steps);
}
