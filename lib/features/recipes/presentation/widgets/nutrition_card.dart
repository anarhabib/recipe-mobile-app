import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/core/widgets/progress_ring.dart';
import 'package:nush/features/nutrition/data/daily_goals_store.dart';
import 'package:nush/features/nutrition/domain/entities/daily_goals.dart';
import 'package:nush/features/nutrition/domain/entities/nutrient.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';
import 'package:nush/features/recipes/presentation/widgets/macro_bar.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// One serving's calories in a ring and its carbs, protein and fat in bars.
/// The ring and bars fill to the serving's share of the user's
/// goals for a day ([DailyGoals]).
class NutritionCard extends ConsumerWidget {
  const new({
    required this.nutrition,
    required this.languageCode,
    this.isApproximate = false,
    super.key,
  });

  /// For one serving, worked out from the seed's ingredients.
  final Nutrition nutrition;
  final String languageCode;

  /// Puts ≈ before the calories.
  final bool isApproximate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goals = ref.watch(dailyGoalsStoreProvider);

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
              goals: goals,
              languageCode: languageCode,
              approx: isApproximate
                  ? AppLocalizations.of(context).approxSign
                  : '',
            ),
            Expanded(
              child: _MacroBars(nutrition: nutrition, goals: goals),
            ),
          ],
        ),
      ),
    );
  }
}

/// Carbs, protein and fat, each filling a little after the one above.
class _MacroBars extends StatelessWidget {
  const new({required this.nutrition, required this.goals});

  final Nutrition nutrition;
  final DailyGoals goals;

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
          share: goals.share(Nutrient.carbs, nutrition.carbs),
          color: palette.saffron,
          delay: delay,
        ),
        MacroBar(
          name: texts.macroProtein,
          grams: nutrition.protein.round(),
          share: goals.share(Nutrient.protein, nutrition.protein),
          color: Theme.of(context).colorScheme.primary,
          delay: delay + stagger,
        ),
        MacroBar(
          name: texts.macroFat,
          grams: nutrition.fat.round(),
          share: goals.share(Nutrient.fat, nutrition.fat),
          color: palette.tomato,
          delay: delay + stagger * 2,
        ),
      ],
    );
  }
}

/// The calorie ring with the number in its middle.
class _CalorieRing extends StatelessWidget {
  const new({
    required this.calories,
    required this.goals,
    required this.languageCode,
    required this.approx,
  });

  final int calories;
  final DailyGoals goals;
  final String languageCode;

  /// The sign ≈, or empty.
  final String approx;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox.square(
      dimension: RecipeDetailLayout.ring,
      child: Stack(
        alignment: .center,
        children: [
          ProgressRing(
            value: goals.share(Nutrient.calories, calories.toDouble()),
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
                  approx +
                      NumberFormat.decimalPattern(languageCode)
                          .format(calories),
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
