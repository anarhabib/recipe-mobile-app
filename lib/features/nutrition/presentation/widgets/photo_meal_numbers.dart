import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/core/widgets/rolling_number.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';

/// The calories large on a dark card, with protein, carbs and fat on three
/// light cards under it.
class PhotoMealNumbers extends StatelessWidget {
  const new({required this.nutrition, required this.languageCode, super.key});

  final Nutrition nutrition;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap10,
      children: [
        _Calories(
          calories: nutrition.calories.round(),
          languageCode: languageCode,
        ),
        Row(
          spacing: AppSpacing.gap10,
          children: [
            _Macro(label: texts.macroProtein, grams: nutrition.protein),
            _Macro(label: texts.macroCarbsShort, grams: nutrition.carbs),
            _Macro(label: texts.macroFat, grams: nutrition.fat),
          ],
        ),
      ],
    );
  }
}

/// The calories of the plate, rolling to each new value.
class _Calories extends StatelessWidget {
  const new({required this.calories, required this.languageCode});

  final int calories;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final number = AppTypography.ringNumber.copyWith(color: AppColors.onDark);

    return GlassSurface(
      dark: true,
      fill: AppPalette.of(context).ringCard,
      borderRadius: AppRadii.card,
      blurred: false,
      child: Padding(
        padding: const .all(AppSpacing.gap18),
        child: Row(
          crossAxisAlignment: .baseline,
          textBaseline: .alphabetic,
          children: [
            Text(texts.approxSign, style: number),
            RollingNumber(
              value: calories,
              format: NumberFormat.decimalPattern(languageCode),
              style: number,
              semanticLabel: texts.diaryKcalApprox(calories),
            ),
            const SizedBox(width: AppSpacing.gap8),
            Text(
              texts.kcalUnit,
              style: AppTypography.body.copyWith(color: AppColors.softOnDark),
            ),
          ],
        ),
      ),
    );
  }
}

/// One nutrient: its name over its grams.
class _Macro extends StatelessWidget {
  const new({required this.label, required this.grams});

  final String label;
  final double grams;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    return Expanded(
      child: GlassSurface(
        borderRadius: AppRadii.card,
        fill: colors.surface.withValues(alpha: AppGlass.meshCardFill),
        blurred: false,
        child: Padding(
          padding: const .all(AppSpacing.gap14),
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
        ),
      ),
    );
  }
}
