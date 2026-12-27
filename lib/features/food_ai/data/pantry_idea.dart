import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/food_ai_problem.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/features/food_ai/data/repositories/food_ai_repository_provider.dart';
import 'package:nush/features/food_ai/domain/entities/meal_idea.dart';
import 'package:nush/features/food_ai/domain/services/guessed_lines.dart';
import 'package:nush/features/nutrition/data/all_ingredients.dart';
import 'package:nush/features/nutrition/data/own_meals.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal_summary.dart';
import 'package:nush/features/nutrition/domain/services/own_meal_calculator.dart';
import 'package:nush/features/pantry/data/pantry_ids.dart';
import 'package:nush/features/recipes/data/food_preferences_store.dart';
import 'package:nush/features/recipes/domain/services/food_safety.dart';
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
  final atHomeIds = ref.read(pantryIdsProvider);
  final languageCode = ref.read(appLocaleProvider).languageCode;
  final preferences = ref.read(foodPreferencesStoreProvider);
  final ingredients = await ref.watch(allIngredientsProvider.future);

  final answer = await ai.idea(
    atHomeIds,
    languageCode: languageCode,
    avoidIds: FoodSafety.avoidedIds(ingredients, preferences),
  );
  final idea = switch (answer) {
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
  // A line this phone doesn't know can't be checked for allergens.
  if (meal.lines.length != idea.lines.length) {
    throw const FoodAiFailure(FoodAiProblem.busy);
  }

  return (summary: OwnMealCalculator.summarize(meal, byId), steps: idea.steps);
}
