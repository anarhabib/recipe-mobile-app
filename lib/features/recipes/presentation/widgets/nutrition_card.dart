import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/progress_ring.dart';
import 'package:mise/features/recipes/domain/entities/nutrition.dart';
import 'package:mise/features/recipes/domain/services/daily_values.dart';
import 'package:mise/features/recipes/presentation/widgets/macro_bar.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// One serving's calories in a ring and its carbs, protein and fat in bars.
/// The ring and bars fill to the serving's share of a day's need
/// ([DailyValues]).
class NutritionCard extends StatelessWidget {
  const new({required this.nutrition, required this.languageCode, super.key});

  /// For one serving, worked out from the seed's ingredients.
  final Nutrition nutrition;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      borderRadius: AppRadii.listCardLarge,
      fill: Theme.of(context).colorScheme.surface
          .withValues(alpha: AppGlass.meshCardFill),
      // A blur of the smooth gradient would look the same, and nine
      // blurred rows would be slow to scroll.
      blurred: false,
      child: Padding(
        padding: const .symmetric(
          horizontal: AppSpacing.gap16,
          vertical: AppSpacing.gap14,
        ),
        child: Row(
          spacing: AppSpacing.gap16,
          children: [
            _CalorieRing(
              calories: nutrition.calories.round(),
              languageCode: languageCode,
            ),
            Expanded(child: _MacroBars(nutrition: nutrition)),
          ],
        ),
      ),
    );
  }
}

/// Carbs, protein and fat, each filling a little after the one above.
class _MacroBars extends StatelessWidget {
  const new({required this.nutrition});

  final Nutrition nutrition;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final palette = AppPalette.of(context);
    const delay = AppDurations.macroBarDelay;
    const stagger = AppDurations.macroBarStagger;

    return Column(
      spacing: AppSpacing.gap8,
      children: [
        MacroBar(
          name: texts.macroCarbs,
          grams: nutrition.carbs.round(),
          share: DailyValues.share(nutrition.carbs, DailyValues.carbs),
          color: palette.saffron,
          delay: delay,
        ),
        MacroBar(
          name: texts.macroProtein,
          grams: nutrition.protein.round(),
          share: DailyValues.share(nutrition.protein, DailyValues.protein),
          color: Theme.of(context).colorScheme.primary,
          delay: delay + stagger,
        ),
        MacroBar(
          name: texts.macroFat,
          grams: nutrition.fat.round(),
          share: DailyValues.share(nutrition.fat, DailyValues.fat),
          color: palette.tomato,
          delay: delay + stagger * 2,
        ),
      ],
    );
  }
}

/// The calorie ring with the number in its middle.
class _CalorieRing extends StatelessWidget {
  const new({required this.calories, required this.languageCode});

  final int calories;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox.square(
      dimension: RecipeDetailLayout.ring,
      child: Stack(
        alignment: .center,
        children: [
          ProgressRing(
            value: DailyValues.share(calories.toDouble(), DailyValues.calories),
            size: RecipeDetailLayout.ring,
            strokeWidth: RecipeDetailLayout.ringStroke,
            color: colors.primary,
            trackColor: AppPalette.of(context).track,
            duration: AppDurations.calorieRing,
            delay: AppDurations.calorieRingDelay,
          ),
          MergeSemantics(
            child: Column(
              mainAxisSize: .min,
              children: [
                Text(
                  NumberFormat.decimalPattern(languageCode).format(calories),
                  style: AppTypography.titleSmall,
                ),
                Text(
                  AppLocalizations.of(context).kcalUnit,
                  style: AppTypography.micro.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
