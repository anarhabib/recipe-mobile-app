import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/numbers_card.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/nutrition/domain/services/own_meal_calculator.dart';
import 'package:nush/features/nutrition/presentation/widgets/own_meal_lines.dart';
import 'package:nush/features/nutrition/presentation/widgets/own_meal_servings.dart';
import 'package:nush/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:nush/features/own_recipes/domain/services/own_recipe_edits.dart';
import 'package:nush/features/own_recipes/presentation/ask_recipe_parts.dart';
import 'package:nush/features/own_recipes/presentation/widgets/own_recipe_about.dart';
import 'package:nush/features/own_recipes/presentation/widgets/own_recipe_steps.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/kitchen.dart';

/// The form below the name: what kind of dish it is, its ingredients, its
/// numbers and its steps. Every change gives a new recipe to [onChanged].
class OwnRecipeParts extends StatefulWidget {
  const new({
    required this.recipe,
    required this.ingredientsById,
    required this.kitchens,
    required this.languageCode,
    required this.onChanged,
    super.key,
  });

  final OwnRecipe recipe;
  final Map<String, Ingredient> ingredientsById;
  final List<Kitchen> kitchens;
  final String languageCode;

  /// Gets what to do with the recipe as it is then: a sheet may have been
  /// open for a while.
  final void Function(OwnRecipe Function(OwnRecipe recipe) change) onChanged;

  @override
  State<OwnRecipeParts> createState() => _OwnRecipePartsState();
}

class _OwnRecipePartsState extends State<OwnRecipeParts> {
  var _servingsRose = true;

  AskRecipeParts get _ask => AskRecipeParts(
    context,
    languageCode: widget.languageCode,
    onChanged: (change) {
      if (mounted) widget.onChanged(change);
    },
  );

  void _setServings(int servings) {
    setState(() => _servingsRose = servings > widget.recipe.servings);
    widget.onChanged((old) => OwnRecipeEdits.withServings(old, servings));
  }

  @override
  Widget build(BuildContext context) {
    final recipe = widget.recipe;
    final summary = OwnMealCalculator.summarize(
      recipe.asMeal,
      widget.ingredientsById,
    );

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap18,
      children: [
        RiseIn(
          order: 3,
          child: OwnRecipeAbout(
            recipe: recipe,
            kitchens: widget.kitchens,
            languageCode: widget.languageCode,
            onChanged: (changed) => widget.onChanged((_) => changed),
          ),
        ),
        RiseIn(
          order: 4,
          child: OwnMealServings(
            summary: summary,
            rose: _servingsRose,
            onChanged: _setServings,
          ),
        ),
        RiseIn(
          order: 5,
          child: OwnMealLines(
            summary: summary,
            languageCode: widget.languageCode,
            onAdd: _ask.newLine,
            onChange: _ask.changeLine,
            onRemove: (line) => widget.onChanged(
              (old) => OwnRecipeEdits.withoutLine(old, line.ingredient.id),
            ),
          ),
        ),
        RiseIn(
          order: 6,
          child: NumbersCard(
            nutrition: summary.perServing,
            isApproximate: summary.isApproximate,
            caption: AppLocalizations.of(context).ownMealKcalServing,
            languageCode: widget.languageCode,
          ),
        ),
        RiseIn(
          order: 7,
          child: OwnRecipeSteps(
            steps: recipe.steps,
            onAdd: () => _ask.newStep(number: recipe.steps.length + 1),
            onChange: (index) => _ask.changeStep(index, recipe.steps[index]),
            onRemove: (index) => widget.onChanged(
              (old) => OwnRecipeEdits.withoutStep(old, index),
            ),
            onMove: (from, to) => widget.onChanged(
              (old) => OwnRecipeEdits.withMovedStep(old, from, to),
            ),
          ),
        ),
      ],
    );
  }
}
