import 'package:nush/core/l10n/localized_text.dart';
import 'package:nush/features/recipes/domain/entities/diet.dart';
import 'package:nush/features/recipes/domain/entities/difficulty.dart';
import 'package:nush/features/recipes/domain/entities/health_facts.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/ingredient_icon.dart';
import 'package:nush/features/recipes/domain/entities/ingredient_unit.dart';
import 'package:nush/features/recipes/domain/entities/kitchen.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/recipe_category.dart';
import 'package:nush/features/recipes/domain/entities/recipe_ingredient.dart';
import 'package:nush/features/recipes/domain/entities/sold_as.dart';

/// A three-language text for tests.
LocalizedText testText(String english) {
  return LocalizedText(az: 'az $english', ru: 'ru $english', en: english);
}

/// An ingredient with simple numbers: 100 kcal, 10 g of each nutrient per
/// 100 g.
Ingredient testIngredient({
  String id = 'rice',
  IngredientUnit unit = IngredientUnit.gram,
  double gramsPerUnit = 1,
  SoldAs? sold,
  HealthFacts? health,
}) {
  return Ingredient(
    id: id,
    name: testText(id),
    unit: unit,
    gramsPerUnit: gramsPerUnit,
    nutritionPer100g: const Nutrition(
      calories: 100,
      protein: 10,
      carbs: 10,
      fat: 10,
      fiber: 10,
    ),
    color: 0xFFF4EBD3,
    icon: IngredientIcon.rice,
    healthPer100g: health,
    sold: sold,
  );
}

Recipe testRecipe({
  String id = 'test-recipe',
  String kitchenId = 'az',
  Set<RecipeCategory> categories = const {RecipeCategory.hearty},
  int servings = 1,
  Set<Diet> diets = const {},
  List<RecipeIngredient> ingredients = const [],
}) {
  return Recipe(
    id: id,
    kitchenId: kitchenId,
    categories: categories,
    title: testText(id),
    timeMinutes: 30,
    difficulty: Difficulty.easy,
    servings: servings,
    diets: diets,
    plateColors: const [0xFFF4EBD3, 0xFFF0A830, 0xFF8A4B2A],
    ingredients: ingredients,
  );
}

Kitchen testKitchen(String id) {
  return Kitchen(id: id, name: testText(id), shortName: testText(id));
}
