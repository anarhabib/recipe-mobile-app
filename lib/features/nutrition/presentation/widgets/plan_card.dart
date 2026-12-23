import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/motion/app_curves.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/core/widgets/rolling_number.dart';
import 'package:nush/features/nutrition/data/daily_goals_store.dart';
import 'package:nush/features/nutrition/presentation/widgets/diary_layout.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';

/// In the place of the rings on a coming day: the calories planned against
/// the day's goal, with a bar (`design/screens/Planner.dc.html`).
class PlanCard extends ConsumerWidget {
  const new({required this.planned, required this.languageCode, super.key});

  final Nutrition planned;
  final String languageCode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    const light = AppColors.onDark;
    final goal = ref.watch(dailyGoalsStoreProvider).of(.calories);
    final calories = planned.calories.round();
    final share = goal <= 0 ? 0.0 : (calories / goal).clamp(0.0, 1.0);
    final format = NumberFormat.decimalPattern(languageCode);

    return DefaultTextStyle.merge(
      style: const TextStyle(color: light),
      child: GlassSurface(
        dark: true,
        fill: AppPalette.of(context).ringCard,
        borderRadius: AppRadii.card,
        blurred: false,
        child: Padding(
          padding: const .all(AppSpacing.screenSide),
          child: Column(
            crossAxisAlignment: .stretch,
            spacing: AppSpacing.gap6,
            children: [
              Text(texts.diaryPlanTotal, style: AppTypography.caption),
              Row(
                crossAxisAlignment: .baseline,
                textBaseline: .alphabetic,
                spacing: AppSpacing.gap8,
                children: [
                  RollingNumber(
                    value: calories,
                    format: format,
                    style: AppTypography.ringNumber,
                    semanticLabel: texts.diaryKcal(calories),
                  ),
                  Text(texts.diaryPlanGoal(goal), style: AppTypography.caption),
                ],
              ),
              _Bar(share: share),
            ],
          ),
        ),
      ),
    );
  }
}

/// How much of the goal is planned, growing to its new length.
class _Bar extends StatelessWidget {
  const new({required this.share});

  final double share;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: AppRadii.pill,
      child: SizedBox(
        height: DiaryLayout.planBarHeight,
        child: Stack(
          fit: .expand,
          children: [
            ColoredBox(
              color: AppColors.onDark.withValues(
                alpha: DiaryLayout.planTrackAlpha,
              ),
            ),
            TweenAnimationBuilder<double>(
              tween: Tween(end: share),
              duration: ReducedMotion.duration(context, AppDurations.macroBar),
              curve: AppCurves.smoothOut,
              builder: (context, value, _) => FractionallySizedBox(
                alignment: .centerLeft,
                widthFactor: value,
                child: ColoredBox(color: colors.primaryContainer),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
