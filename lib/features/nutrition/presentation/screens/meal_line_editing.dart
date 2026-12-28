import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal.dart';
import 'package:nush/features/nutrition/domain/services/cooking_fats.dart';
import 'package:nush/features/nutrition/domain/services/own_meal_edits.dart';
import 'package:nush/features/nutrition/presentation/widgets/amount_sheet.dart';
import 'package:nush/features/nutrition/presentation/widgets/ingredient_picker_sheet.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/recipe_ingredient.dart';

/// What can be done to the ingredients of the meal on a screen.
mixin MealLineEditing<T extends ConsumerStatefulWidget> on ConsumerState<T> {
  OwnMeal get meal;
  set meal(OwnMeal value);

  Future<void> addIngredient(String languageCode) async {
    final ingredient = await showIngredientPicker(context);
    if (ingredient == null || !mounted) return;

    await askAmount(
      ingredient,
      OwnMealEdits.firstAmount(ingredient.unit),
      languageCode,
    );
  }

  Future<void> askAmount(
    Ingredient ingredient,
    double amount,
    String languageCode,
  ) async {
    final picked = await showAmountSheet(
      context,
      ingredient: ingredient,
      amount: amount,
      languageCode: languageCode,
    );
    if (picked == null || !mounted) return;

    setState(() => meal = OwnMealEdits.withLine(meal, ingredient.id, picked));
  }

  void remove(RecipeIngredient line) {
    setState(() => meal = OwnMealEdits.withoutLine(meal, line.ingredient.id));
  }

  Future<void> swap(RecipeIngredient line) async {
    final isFat = CookingFats.ids.contains(line.ingredient.id);
    final ingredient = await showIngredientPicker(
      context,
      first: isFat ? CookingFats.ids : const [],
    );
    if (ingredient == null || !mounted) return;

    setState(
      () => meal = OwnMealEdits.swapped(meal, line.ingredient, ingredient),
    );
  }
}
