import 'package:flutter/widgets.dart';
import 'package:nush/features/nutrition/domain/services/own_meal_edits.dart';
import 'package:nush/features/nutrition/presentation/widgets/amount_sheet.dart';
import 'package:nush/features/nutrition/presentation/widgets/ingredient_picker_sheet.dart';
import 'package:nush/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:nush/features/own_recipes/domain/entities/own_step.dart';
import 'package:nush/features/own_recipes/domain/services/own_recipe_edits.dart';
import 'package:nush/features/own_recipes/presentation/widgets/own_step_sheet.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/recipe_ingredient.dart';

/// Opens the sheets that ask for an ingredient or a step, and gives the
/// change to [_onChanged]. Nothing changes when a sheet is closed.
class AskRecipeParts {
  const new(
    this._context, {
    required this._languageCode,
    required this._onChanged,
  });

  final BuildContext _context;
  final String _languageCode;
  final void Function(OwnRecipe Function(OwnRecipe recipe) change) _onChanged;

  Future<void> newLine() async {
    final ingredient = await showIngredientPicker(_context);
    if (ingredient == null) return;

    await _askAmount(ingredient, OwnMealEdits.firstAmount(ingredient.unit));
  }

  Future<void> changeLine(RecipeIngredient line) {
    return _askAmount(line.ingredient, line.amount);
  }

  Future<void> newStep({required int number}) async {
    final step = await showOwnStepSheet(_context, number: number);
    if (step == null) return;

    _onChanged((recipe) => OwnRecipeEdits.withNewStep(recipe, step));
  }

  Future<void> changeStep(int index, OwnStep step) async {
    final changed = await showOwnStepSheet(
      _context,
      number: index + 1,
      step: step,
    );
    if (changed == null) return;

    _onChanged((recipe) => OwnRecipeEdits.withStep(recipe, index, changed));
  }

  Future<void> _askAmount(Ingredient ingredient, double amount) async {
    if (!_context.mounted) return;

    final picked = await showAmountSheet(
      _context,
      ingredient: ingredient,
      amount: amount,
      languageCode: _languageCode,
    );
    if (picked == null) return;

    _onChanged(
      (recipe) => OwnRecipeEdits.withLine(recipe, ingredient.id, picked),
    );
  }
}
