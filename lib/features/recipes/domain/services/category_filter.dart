import 'package:nush/features/recipes/domain/entities/meal_category.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/recipe_category.dart';
import 'package:nush/features/recipes/domain/services/goal_fit.dart';
import 'package:nush/features/recipes/domain/services/nutrition_calculator.dart';
import 'package:nush/features/recipes/domain/services/pantry_match.dart';

/// Chooses the recipes Discover shows for a [MealCategory].
abstract final class CategoryFilter {
  /// A fit serving has at most this many kilocalories...
  static const fitMaxCalories = 500.0;

  /// ...and at least this many grams of protein.
  static const fitMinProtein = 15.0;

  /// The recipes of [category], in the order of [recipes].
  ///
  /// For [MealCategory.pantry] they are the ones that need nothing but
  /// [pantryIds]. For [MealCategory.goals] they fit [left], what is left
  /// of today's goals, the best first. [MealCategory.friends] has none here:
  /// its recipes aren't the app's. For [MealCategory.kitchens] they are
  /// the recipes of the kitchen with [kitchenId], or none when no kitchen is
  /// picked.
  static List<Recipe> recipesFor(
    List<Recipe> recipes,
    MealCategory category, {
    String? kitchenId,
    Set<String> pantryIds = const {},
    Nutrition? left,
  }) {
    List<Recipe> tagged(RecipeCategory tag) {
      return recipes
          .where((recipe) => recipe.categories.contains(tag))
          .toList();
    }

    return switch (category) {
      .pantry => PantryMatch.ready(recipes, pantryIds),
      .friends => const [],
      .goals => GoalFit.suggest(recipes, left),
      .bowl => tagged(.bowl),
      .fit => recipes.where(isFit).toList(),
      .breakfast => tagged(.breakfast),
      .hearty => tagged(.hearty),
      .fastFood => tagged(.fastFood),
      .sweets => tagged(.sweets),
      .kitchens =>
        recipes.where((recipe) => recipe.kitchenId == kitchenId).toList(),
    };
  }

  /// Whether one serving of [recipe] is light and high in protein. Both
  /// limits count as fit.
  static bool isFit(Recipe recipe) {
    final serving = NutritionCalculator.perServing(recipe);

    return serving.calories <= fitMaxCalories &&
        serving.protein >= fitMinProtein;
  }
}
