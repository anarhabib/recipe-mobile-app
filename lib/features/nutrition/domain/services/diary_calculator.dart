import 'package:mise/features/nutrition/domain/entities/diary_meal.dart';
import 'package:mise/features/nutrition/domain/entities/meal_log.dart';
import 'package:mise/features/nutrition/domain/entities/meal_slot.dart';
import 'package:mise/features/recipes/domain/entities/nutrition.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/services/nutrition_calculator.dart';

/// Works out what the logged meals add up to.
abstract final class DiaryCalculator {
  /// Puts each log together with its recipe, in the day's order. A log
  /// whose recipe no longer exists is left out.
  static List<DiaryMeal> meals(List<MealLog> logs, List<Recipe> recipes) {
    final recipesById = {for (final recipe in recipes) recipe.id: recipe};

    // One slot after another, because Dart's sort may mix up the meals of
    // the same slot.
    return [
      for (final slot in MealSlot.values)
        for (final log in logs.where((log) => log.slot == slot))
          if (recipesById[log.recipeId] case final recipe?)
            DiaryMeal(
              log: log,
              recipe: recipe,
              nutrition: _eaten(recipe, log.servings),
            ),
    ];
  }

  /// Everything eaten in [meals] together.
  static Nutrition total(Iterable<DiaryMeal> meals) {
    var sum = const Nutrition(
      calories: 0,
      protein: 0,
      carbs: 0,
      fat: 0,
      fiber: 0,
    );

    for (final meal in meals) {
      final eaten = meal.nutrition;
      sum = Nutrition(
        calories: sum.calories + eaten.calories,
        protein: sum.protein + eaten.protein,
        carbs: sum.carbs + eaten.carbs,
        fat: sum.fat + eaten.fat,
        fiber: sum.fiber + eaten.fiber,
      );
    }

    return sum;
  }

  static Nutrition _eaten(Recipe recipe, double servings) {
    final perServing = NutritionCalculator.perServing(recipe);

    return Nutrition(
      calories: perServing.calories * servings,
      protein: perServing.protein * servings,
      carbs: perServing.carbs * servings,
      fat: perServing.fat * servings,
      fiber: perServing.fiber * servings,
    );
  }
}
