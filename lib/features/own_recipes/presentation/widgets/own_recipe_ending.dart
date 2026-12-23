import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/wide_button.dart';
import 'package:nush/features/community/data/can_share_recipes.dart';
import 'package:nush/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:nush/features/own_recipes/domain/entities/recipe_audience.dart';
import 'package:nush/features/own_recipes/presentation/widgets/own_recipe_audience.dart';
import 'package:nush/features/profile/presentation/widgets/account_text_link.dart';

/// The end of the form: who sees the recipe, what is missing, the save
/// button, and deleting.
class OwnRecipeEnding extends ConsumerWidget {
  const new({
    required this.recipe,
    required this.onAudience,
    required this.problem,
    required this.onSave,
    required this.onDelete,
    super.key,
  });

  final OwnRecipe recipe;
  final ValueChanged<RecipeAudience> onAudience;

  /// What must be added before it can be saved, or null.
  final String? problem;
  final VoidCallback onSave;

  /// Null for a recipe that isn't saved yet.
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final problem = this.problem;
    final onDelete = this.onDelete;

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap12,
      children: [
        // One that is shared can always be taken back.
        if (recipe.isShared || ref.watch(canShareRecipesProvider))
          Padding(
            padding: const .only(bottom: AppSpacing.gap6),
            child: OwnRecipeAudience(recipe: recipe, onChanged: onAudience),
          ),
        if (problem != null)
          Semantics(
            liveRegion: true,
            child: Text(
              problem,
              textAlign: .center,
              style: AppTypography.labelStrong.copyWith(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ),
        WideButton(label: texts.ownMealSave, onTap: onSave),
        if (onDelete != null)
          AccountTextLink(label: texts.ownRecipeDelete, onTap: onDelete),
      ],
    );
  }
}
