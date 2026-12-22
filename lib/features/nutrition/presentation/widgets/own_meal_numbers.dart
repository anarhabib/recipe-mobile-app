import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/rolling_number.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal_summary.dart';
import 'package:mise/features/nutrition/presentation/widgets/own_meal_layout.dart';

/// The dark card with one serving's calories, protein, carbs and fat. The
/// numbers roll to their new value at every change.
class OwnMealNumbers extends StatelessWidget {
  const new({required this.summary, required this.languageCode, super.key});

  final OwnMealSummary summary;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    const light = AppColors.onDark;
    final serving = summary.perServing;
    final approx = summary.isApproximate ? texts.approxSign : '';

    return DefaultTextStyle.merge(
      style: const TextStyle(color: light),
      child: GlassSurface(
        dark: true,
        fill: AppPalette.of(context).ringCard,
        borderRadius: AppRadii.card,
        blurred: false,
        child: Padding(
          padding: const .all(OwnMealLayout.numbersPadding),
          child: Row(
            spacing: OwnMealLayout.numbersGap,
            children: [
              _Calories(
                calories: serving.calories.round(),
                approx: approx,
                languageCode: languageCode,
              ),
              Expanded(
                child: Row(
                  children: [
                    _Grams(label: texts.macroProtein, grams: serving.protein),
                    _Grams(label: texts.macroCarbs, grams: serving.carbs),
                    _Grams(label: texts.macroFat, grams: serving.fat),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One nutrient: its name over its grams.
class _Grams extends StatelessWidget {
  const new({required this.label, required this.grams});

  final String label;
  final double grams;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Expanded(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(label, style: AppTypography.caption),
          Text(
            texts.ownMealGrams(grams.round()),
            style: AppTypography.labelStrong,
          ),
        ],
      ),
    );
  }
}

/// One serving's calories, large, rolling to each new value.
class _Calories extends StatelessWidget {
  const new({
    required this.calories,
    required this.approx,
    required this.languageCode,
  });

  final int calories;

  /// The sign ≈, or empty.
  final String approx;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: .start,
      children: [
        Row(
          mainAxisSize: .min,
          children: [
            if (approx.isNotEmpty)
              Text(approx, style: AppTypography.ringNumber),
            RollingNumber(
              value: calories,
              format: NumberFormat.decimalPattern(languageCode),
              style: AppTypography.ringNumber,
              semanticLabel: '$approx${texts.diaryKcal(calories)}',
            ),
          ],
        ),
        Text(texts.ownMealKcalServing, style: AppTypography.caption),
      ],
    );
  }
}
