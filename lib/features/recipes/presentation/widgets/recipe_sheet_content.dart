import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/recipes/domain/services/nutrition_calculator.dart';
import 'package:mise/features/recipes/presentation/providers/recipe_detail_state.dart';
import 'package:mise/features/recipes/presentation/widgets/nutrition_card.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_actions.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_ingredients.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_rise.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_sheet_actions.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_title_row.dart';

/// Everything in the sheet once the recipe is loaded: the title row, the
/// nutrition card and ingredients that scroll, and the buttons that stay at
/// the bottom.
class RecipeSheetContent extends StatelessWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.actions,
    super.key,
  });

  final RecipeDetailState state;
  final String languageCode;
  final RecipeSheetActions actions;

  @override
  Widget build(BuildContext context) {
    const side = RecipeDetailLayout.sheetSide;

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Padding(
          padding: const .fromLTRB(side, AppSpacing.gap12, side, 0),
          child: RecipeTitleRow(
            state: state,
            languageCode: languageCode,
            onAddServing: actions.addServing,
            onRemoveServing: actions.removeServing,
          ),
        ),
        const SizedBox(height: AppSpacing.gap12),
        Expanded(
          child: Stack(
            children: [
              _Scrolling(
                state: state,
                languageCode: languageCode,
                onToggle: actions.toggleHave,
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: RecipeActions(
                  missingCount: state.missingCount,
                  inBasket: state.inBasket,
                  // Opens How to make in task 2.12.
                  onHowToMake: null,
                  onAddMissing: actions.addMissing,
                  onOpenBasket: actions.openBasket,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// The nutrition card and ingredients, which scroll under the buttons.
class _Scrolling extends StatelessWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.onToggle,
  });

  final RecipeDetailState state;
  final String languageCode;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    const side = RecipeDetailLayout.sheetSide;

    return SingleChildScrollView(
      // Scrolls together with the sheet: see RecipePullSheet.
      primary: true,
      padding: const .fromLTRB(side, 0, side, RecipeDetailLayout.scrollEnd),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          RecipeRise(
            delay: AppDurations.nutritionCardDelay,
            child: NutritionCard(
              nutrition: NutritionCalculator.perServing(state.recipe),
              languageCode: languageCode,
            ),
          ),
          const SizedBox(height: AppSpacing.gap22),
          RecipeIngredients(
            state: state,
            languageCode: languageCode,
            onToggle: onToggle,
          ),
        ],
      ),
    );
  }
}
