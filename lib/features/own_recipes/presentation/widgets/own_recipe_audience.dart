import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/community/data/hidden_content.dart';
import 'package:mise/features/community/presentation/hidden_text.dart';
import 'package:mise/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:mise/features/own_recipes/domain/entities/recipe_audience.dart';
import 'package:mise/features/own_recipes/presentation/widgets/titled_pills.dart';

/// Who sees the [recipe]: only the user, or their followers too. When it is
/// hidden from them, it says why.
class OwnRecipeAudience extends ConsumerWidget {
  const new({required this.recipe, required this.onChanged, super.key});

  final OwnRecipe recipe;
  final ValueChanged<RecipeAudience> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final hidden = ref.watch(hiddenContentProvider).value?[recipe.id];

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap6,
      children: [
        TitledPills(
          title: texts.ownRecipeAudience,
          values: RecipeAudience.values,
          nameOf: (audience) => switch (audience) {
            .onlyMe => texts.ownRecipeOnlyMe,
            .followers => texts.ownRecipeFollowers,
          },
          selected: recipe.audience,
          onSelected: onChanged,
        ),
        if (recipe.isShared)
          Text(
            hidden == null
                ? texts.ownRecipeFollowersNote
                : HiddenText.long(texts, hidden),
            style: AppTypography.caption.copyWith(
              color: hidden == null ? colors.onSurfaceVariant : colors.error,
            ),
          ),
      ],
    );
  }
}
