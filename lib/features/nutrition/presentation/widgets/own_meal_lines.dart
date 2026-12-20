import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/core/widgets/section_title.dart';
import 'package:mise/core/widgets/swipe_to_remove.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal_summary.dart';
import 'package:mise/features/nutrition/presentation/widgets/own_meal_line_row.dart';
import 'package:mise/features/recipes/domain/entities/recipe_ingredient.dart';

/// The meal's ingredients, each removed with a swipe to the left, and the
/// button that adds one. A note says which numbers are approximate.
class OwnMealLines extends StatelessWidget {
  const new({
    required this.summary,
    required this.languageCode,
    required this.onAdd,
    required this.onChange,
    required this.onRemove,
    super.key,
  });

  final OwnMealSummary summary;
  final String languageCode;
  final VoidCallback onAdd;
  final ValueChanged<RecipeIngredient> onChange;
  final ValueChanged<RecipeIngredient> onRemove;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final approximate = [
      for (final line in summary.lines)
        if (line.ingredient.isApproximate)
          line.ingredient.name.resolve(languageCode),
    ];

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Padding(
          padding: const .only(bottom: AppSpacing.gap10),
          child: SectionTitle(texts.ownMealIngredients),
        ),
        for (final (index, line) in summary.lines.indexed)
          SwipeToRemove(
            key: ValueKey(line.ingredient.id),
            semanticLabel: texts.ownMealRemoveIngredient(
              line.ingredient.name.resolve(languageCode),
            ),
            onRemove: () => onRemove(line),
            showsHint: index == 0,
            gapBelow: AppSpacing.gap8,
            child: OwnMealLineRow(
              line: line,
              languageCode: languageCode,
              onTap: () => onChange(line),
            ),
          ),
        _AddButton(onTap: onAdd),
        if (approximate.isNotEmpty)
          Padding(
            padding: const .only(top: AppSpacing.gap10),
            child: Text(
              texts.ownMealApproxNote(approximate.join(', ')),
              style: AppTypography.caption.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
      ],
    );
  }
}

/// "+ Add an ingredient" in a white pill as wide as the list.
class _AddButton extends StatelessWidget {
  const new({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Pressable(
      onTap: onTap,
      child: GlassSurface(
        borderRadius: AppRadii.pill,
        fill: colors.surface.withValues(alpha: AppGlass.fieldFill),
        blurred: false,
        child: SizedBox(
          height: AppSpacing.tapTarget,
          child: Row(
            mainAxisAlignment: .center,
            spacing: AppSpacing.gap6,
            children: [
              Icon(Icons.add_rounded, color: colors.onSurface),
              Text(
                AppLocalizations.of(context).ownMealAddIngredient,
                style: AppTypography.labelStrong,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
