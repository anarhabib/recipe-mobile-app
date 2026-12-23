import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/numbers_card.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/core/widgets/wide_button.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal_summary.dart';
import 'package:nush/features/nutrition/presentation/widgets/own_meal_lines.dart';
import 'package:nush/features/nutrition/presentation/widgets/own_meal_servings.dart';
import 'package:nush/features/recipes/domain/entities/recipe_ingredient.dart';

/// Everything on the own meal page below the name: the numbers, the
/// servings, the ingredients and the button. Each block rises in after the
/// one before.
class OwnMealBody extends StatelessWidget {
  const new({
    required this.summary,
    required this.languageCode,
    required this.servingsRose,
    required this.problem,
    required this.saveLabel,
    required this.onServings,
    required this.onAdd,
    required this.onChange,
    required this.onRemove,
    required this.onSave,
    super.key,
  });

  final OwnMealSummary summary;
  final String languageCode;
  final bool servingsRose;

  /// What is missing before saving, or null.
  final String? problem;
  final String saveLabel;
  final ValueChanged<int> onServings;
  final VoidCallback onAdd;
  final ValueChanged<RecipeIngredient> onChange;
  final ValueChanged<RecipeIngredient> onRemove;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final problem = this.problem;
    final texts = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap18,
      children: [
        RiseIn(
          order: 2,
          child: NumbersCard(
            nutrition: summary.perServing,
            isApproximate: summary.isApproximate,
            caption: texts.ownMealKcalServing,
            languageCode: languageCode,
          ),
        ),
        if (summary.meal.isEstimate)
          RiseIn(
            order: 2,
            child: Text(
              texts.platePhotoNote,
              style: AppTypography.caption.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        RiseIn(
          order: 3,
          child: OwnMealServings(
            summary: summary,
            rose: servingsRose,
            onChanged: onServings,
          ),
        ),
        RiseIn(
          order: 4,
          child: OwnMealLines(
            summary: summary,
            languageCode: languageCode,
            onAdd: onAdd,
            onChange: onChange,
            onRemove: onRemove,
          ),
        ),
        if (problem != null)
          Text(
            problem,
            textAlign: .center,
            style: AppTypography.labelStrong.copyWith(
              color: Theme.of(context).colorScheme.error,
            ),
          ),
        RiseIn(
          order: 5,
          child: WideButton(label: saveLabel, onTap: onSave),
        ),
      ],
    );
  }
}
