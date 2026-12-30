import 'package:material_ui/material_ui.dart';
import 'package:nush/core/layout/window_size.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/even_grid.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/core/widgets/two_pane.dart';
import 'package:nush/features/cooked/presentation/widgets/cooked_strip.dart';
import 'package:nush/features/recipes/domain/entities/user_recipe_id.dart';
import 'package:nush/features/recipes/domain/services/nutrition_calculator.dart';
import 'package:nush/features/recipes/presentation/providers/recipe_detail_state.dart';
import 'package:nush/features/recipes/presentation/widgets/feedback_button.dart';
import 'package:nush/features/recipes/presentation/widgets/health_note.dart';
import 'package:nush/features/recipes/presentation/widgets/log_meal_button.dart';
import 'package:nush/features/recipes/presentation/widgets/nutrition_card.dart';
import 'package:nush/features/recipes/presentation/widgets/plan_meal_button.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_layout.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_food_note.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_ingredients.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_sheet_actions.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_source_line.dart';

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
          // Feedback is about our own recipes. A friend's can be reported
          // from the menu at the top.
          if (!UserRecipeId.isUsers(state.recipe.id))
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
          // Last on the page.
          if (state.recipe.source case final source?)
            RiseIn(
              delay: AppDurations.ingredientDelay,
              order: state.recipe.ingredients.length + 1,
              child: RecipeSourceLine(source: source),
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
        // Above everything else: a warning must be seen first.
        RiseIn(
          delay: AppDurations.nutritionCardDelay,
          child: RecipeFoodNote(
            recipe: state.recipe,
            languageCode: languageCode,
          ),
        ),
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
