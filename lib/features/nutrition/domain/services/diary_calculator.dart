import 'package:nush/features/nutrition/domain/entities/diary_dish.dart';
import 'package:nush/features/nutrition/domain/entities/diary_meal.dart';
import 'package:nush/features/nutrition/domain/entities/meal_dish.dart';
import 'package:nush/features/nutrition/domain/entities/meal_log.dart';
import 'package:nush/features/nutrition/domain/entities/meal_slot.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal_summary.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/recipe_ingredient.dart';
import 'package:nush/features/recipes/domain/services/nutrition_calculator.dart';

/// Works out what the logged meals add up to.
abstract final class DiaryCalculator {
  /// Puts each log together with its dish, in the day's order. A log whose
  /// recipe, own meal or food no longer exists is left out.
  static List<DiaryMeal> meals(
    List<MealLog> logs,
    List<Recipe> recipes, {
    List<OwnMealSummary> ownMeals = const [],
    List<Ingredient> foods = const [],
  }) {
    final recipesById = {for (final recipe in recipes) recipe.id: recipe};
    final ownById = {for (final own in ownMeals) own.meal.id: own};
    final foodsById = {for (final food in foods) food.id: food};

    // One slot after another, because Dart's sort may mix up the meals of
    // the same slot.
    return [
      for (final slot in MealSlot.values)
        for (final log in logs.where((log) => log.slot == slot))
          ?_mealOf(log, recipesById, ownById, foodsById),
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

  /// One gram, piece or spoon of [food], so the logged amount scales it.
  static Nutrition _perUnit(Ingredient food) {
    return NutritionCalculator.perServingOf([
      RecipeIngredient(ingredient: food, amount: 1),
    ], servings: 1);
  }

  static DiaryMeal? _mealOf(
    MealLog log,
    Map<String, Recipe> recipesById,
    Map<String, OwnMealSummary> ownById,
    Map<String, Ingredient> foodsById,
  ) {
    final (dish, perServing) = switch (log.dish) {
      RecipeDish(:final id) => switch (recipesById[id]) {
        final recipe? => (
          DiaryDish.recipe(recipe),
          NutritionCalculator.perServing(recipe),
        ),
        null => (null, null),
      },
      OwnDish(:final id) => switch (ownById[id]) {
        final own? => (DiaryDish.own(own), own.perServing),
        null => (null, null),
      },
      FoodDish(:final id) => switch (foodsById[id]) {
        final food? => (DiaryDish.food(food), _perUnit(food)),
        null => (null, null),
      },
    };
    if (dish == null || perServing == null) return null;

    return DiaryMeal(
      log: log,
      dish: dish,
      nutrition: NutritionCalculator.scaled(perServing, log.servings),
    );
  }
}
