import 'package:mise/features/recipes/domain/entities/meal_category.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/entities/recipe_category.dart';
import 'package:mise/features/recipes/domain/services/nutrition_calculator.dart';

/// Chooses the recipes Discover shows for a [MealCategory].
abstract final class CategoryFilter {
  /// A fit serving has at most this many kilocalories...
  static const fitMaxCalories = 500.0;

  /// ...and at least this many grams of protein.
  static const fitMinProtein = 15.0;

  /// The recipes of [category], in the order of [recipes].
  ///
  /// For [MealCategory.kitchens] they are the recipes of the kitchen with
  /// [kitchenId], or none when no kitchen is picked.
  static List<Recipe> recipesFor(
    List<Recipe> recipes,
    MealCategory category, {
    String? kitchenId,
  }) {
    bool matches(Recipe recipe) => switch (category) {
      MealCategory.bowl => recipe.categories.contains(RecipeCategory.bowl),
      MealCategory.fit => isFit(recipe),
      MealCategory.breakfast => recipe.categories.contains(
        RecipeCategory.breakfast,
      ),
      MealCategory.hearty => recipe.categories.contains(RecipeCategory.hearty),
      MealCategory.kitchens => recipe.kitchenId == kitchenId,
    };

    return [
      for (final recipe in recipes)
        if (matches(recipe)) recipe,
    ];
  }

  /// Whether one serving of [recipe] is light and high in protein. Both
  /// limits count as fit.
  static bool isFit(Recipe recipe) {
    final serving = NutritionCalculator.perServing(recipe);

    return serving.calories <= fitMaxCalories &&
        serving.protein >= fitMinProtein;
  }
}
