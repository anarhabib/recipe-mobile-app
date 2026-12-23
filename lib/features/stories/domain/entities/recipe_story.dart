import 'package:nush/core/l10n/localized_text.dart';
import 'package:nush/features/recipes/domain/entities/difficulty.dart';
import 'package:nush/features/recipes/domain/entities/kitchen.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/services/nutrition_calculator.dart';

/// What the "Bunu sınamalısan" card shows: the dish, its kitchen, time and
/// difficulty, the numbers of one serving and its first ingredients.
class RecipeStory {
  const new({
    required this.recipe,
    required this.kitchen,
    required this.calories,
    required this.protein,
    required this.ingredients,
    required this.moreIngredients,
  });

  factory of(Recipe recipe, {required Kitchen kitchen}) {
    final serving = NutritionCalculator.perServing(recipe);
    final names = [for (final line in recipe.ingredients) line.ingredient.name];
    final shown = names.take(mostIngredients).toList();

    return RecipeStory(
      recipe: recipe,
      kitchen: kitchen.name,
      calories: serving.calories.round(),
      protein: serving.protein.round(),
      ingredients: shown,
      moreIngredients: names.length - shown.length,
    );
  }

  static const mostIngredients = 3;

  final Recipe recipe;
  final LocalizedText kitchen;

  /// Per serving, rounded.
  final int calories;
  final int protein;

  /// The first ingredients of the recipe, by name.
  final List<LocalizedText> ingredients;

  /// How many more the recipe has, for "+6".
  final int moreIngredients;

  LocalizedText get dish => recipe.title;

  int get minutes => recipe.timeMinutes;

  Difficulty get difficulty => recipe.difficulty;
}
