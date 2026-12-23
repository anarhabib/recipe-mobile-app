import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/community/presentation/widgets/author_line.dart';
import 'package:mise/features/own_recipes/presentation/widgets/remix_line.dart';
import 'package:mise/features/recipes/presentation/providers/recipe_detail_state.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_actions.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_sheet_actions.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_sheet_list.dart';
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
    final right = side + MediaQuery.paddingOf(context).right;

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Padding(
          padding: .fromLTRB(side, AppSpacing.gap12, right, 0),
          child: RecipeTitleRow(
            state: state,
            languageCode: languageCode,
            onAddServing: actions.addServing,
            onRemoveServing: actions.removeServing,
          ),
        ),
        Padding(
          padding: .fromLTRB(side, 0, right, 0),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              AuthorLine(recipeId: state.recipe.id),
              RemixLine(recipeId: state.recipe.id),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.gap12),
        Expanded(
          child: Stack(
            children: [
              RecipeSheetList(
                state: state,
                languageCode: languageCode,
                actions: actions,
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: RecipeActions(
                  missingCount: state.missingCount,
                  inBasket: state.inBasket,
                  onHowToMake: actions.howToMake,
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
