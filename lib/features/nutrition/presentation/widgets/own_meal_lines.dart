import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/add_line_button.dart';
import 'package:nush/core/widgets/section_title.dart';
import 'package:nush/core/widgets/swipe_to_remove.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal_summary.dart';
import 'package:nush/features/nutrition/presentation/widgets/own_meal_line_row.dart';
import 'package:nush/features/recipes/domain/entities/recipe_ingredient.dart';

/// The meal's ingredients, each removed with a swipe to the left, and the
/// button that adds one. A note says which numbers are approximate.
class OwnMealLines extends StatelessWidget {
  const new({
    required this.summary,
    required this.languageCode,
    required this.onAdd,
    required this.onChange,
    required this.onRemove,
    this.onSwap,
    this.similar = const {},
    super.key,
  });

  final OwnMealSummary summary;
  final String languageCode;
  final VoidCallback onAdd;
  final ValueChanged<RecipeIngredient> onChange;
  final ValueChanged<RecipeIngredient>? onSwap;
  final ValueChanged<RecipeIngredient> onRemove;

  /// Ingredient ids to point out, each with the id of the one it is like.
  final Map<String, String> similar;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final names = {
      for (final line in summary.lines)
        line.ingredient.id: line.ingredient.name.resolve(languageCode),
    };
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
              similarTo: names[similar[line.ingredient.id]],
              onTap: () => onChange(line),
              onSwap: onSwap == null ? null : () => onSwap?.call(line),
            ),
          ),
        AddLineButton(label: texts.ownMealAddIngredient, onTap: onAdd),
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
