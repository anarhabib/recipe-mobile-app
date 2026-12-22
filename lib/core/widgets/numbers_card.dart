import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/rolling_number.dart';
import 'package:mise/features/recipes/domain/entities/nutrition.dart';

/// The dark card with calories, protein, carbs and fat. The numbers roll to
/// their new value at every change.
class NumbersCard extends StatelessWidget {
  const new({
    required this.nutrition,
    required this.isApproximate,
    required this.caption,
    required this.languageCode,
    super.key,
  });

  final Nutrition nutrition;

  /// Puts ≈ before the calories.
  final bool isApproximate;

  /// Under the calories: what they are for, such as "kcal · per serving".
  final String caption;
  final String languageCode;

  static const _padding = 20.0;
  static const _gap = 18.0;
  static const _largeText = 1.4;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    const light = AppColors.onDark;
    final hasLargeText =
        MediaQuery.textScalerOf(context).scale(1) >= _largeText;
    final calories = _Calories(
      calories: nutrition.calories.round(),
      approx: isApproximate ? texts.approxSign : '',
      caption: caption,
      languageCode: languageCode,
    );
    final macros = Row(
      children: [
        _Grams(label: texts.macroProtein, grams: nutrition.protein),
        _Grams(label: texts.macroCarbsShort, grams: nutrition.carbs),
        _Grams(label: texts.macroFat, grams: nutrition.fat),
      ],
    );

    return DefaultTextStyle.merge(
      style: const TextStyle(color: light),
      child: GlassSurface(
        dark: true,
        fill: AppPalette.of(context).ringCard,
        borderRadius: AppRadii.card,
        blurred: false,
        child: Padding(
          padding: const .all(_padding),
          // Large text gets the whole width for the calories.
          child: hasLargeText
              ? Column(
                  crossAxisAlignment: .stretch,
                  spacing: _gap,
                  children: [calories, macros],
                )
              : Row(
                  spacing: _gap,
                  children: [
                    calories,
                    Expanded(child: macros),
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

/// The calories, large, rolling to each new value.
class _Calories extends StatelessWidget {
  const new({
    required this.calories,
    required this.approx,
    required this.caption,
    required this.languageCode,
  });

  final int calories;

  /// The sign ≈, or empty.
  final String approx;
  final String caption;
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
        Text(caption, style: AppTypography.caption),
      ],
    );
  }
}
