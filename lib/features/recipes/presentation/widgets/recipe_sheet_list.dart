import 'package:material_ui/material_ui.dart';
import 'package:mise/core/layout/window_size.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/even_grid.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/core/widgets/two_pane.dart';
import 'package:mise/features/community/presentation/widgets/report_recipe_button.dart';
import 'package:mise/features/cooked/presentation/widgets/cooked_strip.dart';
import 'package:mise/features/recipes/domain/entities/user_recipe_id.dart';
import 'package:mise/features/recipes/domain/services/nutrition_calculator.dart';
import 'package:mise/features/recipes/presentation/providers/recipe_detail_state.dart';
import 'package:mise/features/recipes/presentation/widgets/feedback_button.dart';
import 'package:mise/features/recipes/presentation/widgets/health_note.dart';
import 'package:mise/features/recipes/presentation/widgets/log_meal_button.dart';
import 'package:mise/features/recipes/presentation/widgets/nutrition_card.dart';
import 'package:mise/features/recipes/presentation/widgets/plan_meal_button.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_ingredients.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_sheet_actions.dart';

/// The nutrition card, the log button and ingredients, which scroll under
/// the buttons at the bottom. On an open foldable the ingredients are next
/// to the rest.
class RecipeSheetList extends StatelessWidget {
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
    final safe = MediaQuery.paddingOf(context);
    final end = RecipeDetailLayout.scrollEnd(safe.bottom);
    final isSideBySide = WindowSize.of(context) == .medium;

    final facts = _Facts(
      state: state,
      languageCode: languageCode,
      actions: actions,
      isNarrow: isSideBySide,
    );
    final ingredients = RecipeIngredients(
      state: state,
      languageCode: languageCode,
      onToggle: actions.toggleHave,
      onKeepAtHome: actions.keepAtHome,
    );

    return SingleChildScrollView(
      // Scrolls together with the sheet: see RecipePullSheet.
      primary: true,
      padding: .fromLTRB(side, 0, side + safe.right, end),
      child: Column(
        crossAxisAlignment: .stretch,
        // The ingredients' title is as tall as a button, so it brings its own
        // space.
        spacing: AppSpacing.gap8,
        children: [
          if (isSideBySide)
            TwoPane(side: side, start: facts, end: ingredients)
          else ...[
            facts,
            ingredients,
          ],
          CookedStrip(recipeId: state.recipe.id),
          // Feedback is about our own recipes. A friend's can be reported.
          if (UserRecipeId.isFriends(state.recipe.id))
            Padding(
              padding: const .only(top: AppSpacing.gap14),
              child: ReportRecipeButton(recipeId: state.recipe.id),
            )
          else if (!UserRecipeId.isUsers(state.recipe.id))
            RiseIn(
              delay: AppDurations.ingredientDelay,
              order: state.recipe.ingredients.length,
              child: Padding(
                padding: const .only(top: AppSpacing.gap14),
                child: FeedbackButton(
                  recipe: state.recipe,
                  languageCode: languageCode,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// One serving's numbers, and the buttons to log and to plan it.
class _Facts extends StatelessWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.actions,
    required this.isNarrow,
  });

  final RecipeDetailState state;
  final String languageCode;
  final RecipeSheetActions actions;

  /// Puts the buttons one under the other.
  final bool isNarrow;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        RiseIn(
          delay: AppDurations.nutritionCardDelay,
          child: NutritionCard(
            nutrition: NutritionCalculator.perServing(state.recipe),
            languageCode: languageCode,
            isApproximate: state.recipe.isApproximate,
          ),
        ),
        RiseIn(
          delay: AppDurations.nutritionCardDelay,
          order: 1,
          child: HealthNote(recipe: state.recipe, languageCode: languageCode),
        ),
        const SizedBox(height: AppSpacing.gap10),
        RiseIn(
          delay: AppDurations.nutritionCardDelay,
          order: 1,
          child: EvenGrid(
            columns: isNarrow ? 1 : 2,
            spacing: AppSpacing.gap8,
            children: [
              LogMealButton(
                inDiary: state.inDiary,
                onLog: actions.logMeal,
                onOpenDiary: actions.openDiary,
              ),
              PlanMealButton(onTap: actions.planMeal),
            ],
          ),
        ),
      ],
    );
  }
}
