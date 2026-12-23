import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/own_recipes/domain/entities/recipe_audience.dart';
import 'package:mise/features/own_recipes/presentation/widgets/titled_pills.dart';

/// Who sees the recipe: only the user, or their followers too.
class OwnRecipeAudience extends StatelessWidget {
  const new({required this.audience, required this.onChanged, super.key});

  final RecipeAudience audience;
  final ValueChanged<RecipeAudience> onChanged;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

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
          selected: audience,
          onSelected: onChanged,
        ),
        if (audience != RecipeAudience.onlyMe)
          Text(
            texts.ownRecipeFollowersNote,
            style: AppTypography.caption.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}
