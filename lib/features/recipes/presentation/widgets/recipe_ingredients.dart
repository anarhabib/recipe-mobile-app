import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/recipes/presentation/providers/recipe_detail_state.dart';
import 'package:mise/features/recipes/presentation/widgets/ingredient_row.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_labels.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_rise.dart';
import 'package:mise/features/recipes/presentation/widgets/section_title.dart';

/// The Ingredients title with its hint, and one row per ingredient with
/// its amount for the chosen servings.
class RecipeIngredients extends StatelessWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.onToggle,
    super.key,
  });

  final RecipeDetailState state;
  final String languageCode;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final lines = state.recipe.ingredients;

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap8,
      children: [
        Wrap(
          alignment: .spaceBetween,
          crossAxisAlignment: .end,
          spacing: AppSpacing.gap8,
          children: [
            SectionTitle(texts.recipeIngredients),
            Text(
              texts.recipeIngredientsHint,
              // Ink, not muted, for contrast on the sheet (see title row).
              style: AppTypography.captionSmall.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ],
        ),
        for (final (index, line) in lines.indexed)
          RecipeRise(
            delay:
                AppDurations.ingredientDelay +
                AppDurations.ingredientStagger * index,
            child: IngredientRow(
              name: line.ingredient.name.resolve(languageCode),
              amount: RecipeLabels.amount(
                texts,
                line.ingredient.unit,
                state.amountOf(line),
              ),
              icon: line.ingredient.icon,
              color: Color(line.ingredient.color),
              have: state.has(line),
              amountRose: state.servingsRose,
              onTap: () => onToggle(line.ingredient.id),
            ),
          ),
      ],
    );
  }
}
