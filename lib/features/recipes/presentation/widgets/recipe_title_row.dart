import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/l10n/recipe_labels.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/features/recipes/domain/entities/other_kitchen.dart';
import 'package:nush/features/recipes/domain/entities/user_recipe_id.dart';
import 'package:nush/features/recipes/presentation/providers/recipe_detail_state.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_layout.dart';
import 'package:nush/features/recipes/presentation/widgets/servings_stepper.dart';

/// The top of the sheet: kitchen, time and difficulty over the dish name,
/// with the servings stepper on the right.
class RecipeTitleRow extends StatelessWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.onAddServing,
    required this.onRemoveServing,
    super.key,
  });

  final RecipeDetailState state;
  final String languageCode;
  final VoidCallback onAddServing;
  final VoidCallback onRemoveServing;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final recipe = state.recipe;
    // "Other" is called "My recipe", which a friend's isn't.
    final isOthers =
        state.kitchen == OtherKitchen.kitchen &&
        UserRecipeId.isFriends(recipe.id);
    final meta = texts.recipeMeta(
      isOthers
          ? texts.ownRecipeKitchenOther
          : state.kitchen.name.resolve(languageCode),
      recipe.timeMinutes,
      RecipeLabels.difficulty(texts, recipe.difficulty),
    );

    return Row(
      crossAxisAlignment: .start,
      spacing: AppSpacing.gap12,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            spacing: RecipeDetailLayout.titleGap,
            children: [
              Text(
                meta,
                // Ink, not muted: muted text on the see-through sheet is
                // only 3.7:1 against the olive behind it.
                style: AppTypography.captionSmall.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              Semantics(
                header: true,
                child: Text(
                  recipe.title.resolve(languageCode),
                  style: AppTypography.h1,
                ),
              ),
            ],
          ),
        ),
        ServingsStepper(
          servings: state.servings,
          rose: state.servingsRose,
          canAdd: state.canAddServing,
          canRemove: state.canRemoveServing,
          onAdd: onAddServing,
          onRemove: onRemoveServing,
        ),
      ],
    );
  }
}
