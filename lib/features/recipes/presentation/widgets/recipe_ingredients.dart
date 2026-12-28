import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/l10n/recipe_labels.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/even_grid.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/recipes/presentation/providers/recipe_detail_state.dart';
import 'package:nush/features/recipes/presentation/widgets/ingredient_row.dart';
import 'package:nush/features/recipes/presentation/widgets/ingredients_title.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// The Ingredients title with its hint, and one row per ingredient with
/// its amount for the chosen servings.
class RecipeIngredients extends StatelessWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.onToggle,
    required this.onKeepAtHome,
    super.key,
  });

  final RecipeDetailState state;
  final String languageCode;
  final ValueChanged<String> onToggle;
  final VoidCallback onKeepAtHome;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final lines = state.recipe.ingredients;

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        IngredientsTitle(
          newCount: state.newAtHomeIds.length,
          onKeep: onKeepAtHome,
        ),
        LayoutBuilder(
          builder: (context, constraints) => EvenGrid(
            columns: constraints.maxWidth < RecipeDetailLayout.twoColumnsFrom
                ? 1
                : 2,
            spacing: AppSpacing.gap8,
            children: [
              for (final (index, line) in lines.indexed)
                RiseIn(
                  delay: AppDurations.ingredientDelay,
                  order: index,
                  child: IngredientRow(
                    name: line.ingredient.name.resolve(languageCode),
                    amount: RecipeLabels.ingredientAmount(
                      texts,
                      line.ingredient,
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
          ),
        ),
      ],
    );
  }
}
