import 'package:mise/features/nutrition/domain/entities/own_meal_line.dart';
import 'package:mise/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:mise/features/own_recipes/domain/entities/own_step.dart';
import 'package:mise/features/recipes/domain/entities/recipe_category.dart';

/// A finished recipe for two: 379 kcal of oats and two bananas.
const ownPorridge = OwnRecipe(
  id: 'porridge',
  name: 'Bananlı yulaf',
  kitchenId: 'other',
  category: RecipeCategory.breakfast,
  timeMinutes: 15,
  lines: [
    OwnMealLine(ingredientId: 'oats', amount: 100),
    OwnMealLine(ingredientId: 'banana', amount: 2),
  ],
  steps: [
    OwnStep(text: 'Yulafı suda bişir.', timerMinutes: 10),
    OwnStep(text: 'Bananı doğrayıb üstünə düz.'),
  ],
);

/// Only its name is written.
const ownDraft = OwnRecipe(
  id: 'draft',
  name: 'Nənəmin qutabı',
  kitchenId: 'az',
);
