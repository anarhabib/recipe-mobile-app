import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/amount_stepper.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal_summary.dart';
import 'package:nush/features/nutrition/domain/services/own_meal_edits.dart';

/// How many servings the meal makes, with − and +, and what they all have
/// together.
class OwnMealServings extends StatelessWidget {
  const new({
    required this.summary,
    required this.rose,
    required this.onChanged,
    super.key,
  });

  final OwnMealSummary summary;

  /// Whether the last change went up.
  final bool rose;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final servings = summary.meal.servings;
    final total = summary.total.calories.round();

    return Row(
      spacing: AppSpacing.gap12,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(texts.ownMealServings, style: AppTypography.labelStrong),
              Text(
                summary.isApproximate
                    ? texts.ownMealTotalApprox(total)
                    : texts.ownMealTotal(total),
                style: AppTypography.caption.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        AmountStepper(
          amount: '$servings',
          unit: texts.ownMealServingsUnit(servings),
          rose: rose,
          lessLabel: texts.ownMealServingsLess,
          moreLabel: texts.ownMealServingsMore,
          onLess: servings > OwnMealEdits.minServings
              ? () => onChanged(servings - 1)
              : null,
          onMore: servings < OwnMealEdits.maxServings
              ? () => onChanged(servings + 1)
              : null,
        ),
      ],
    );
  }
}
