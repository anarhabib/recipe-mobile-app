import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/widgets/progress_ring.dart';
import 'package:mise/features/nutrition/domain/entities/daily_goals.dart';
import 'package:mise/features/nutrition/domain/entities/nutrient.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_layout.dart';
import 'package:mise/features/nutrition/presentation/widgets/ring_calories.dart';
import 'package:mise/features/recipes/domain/entities/nutrition.dart';

/// Energy, protein and fiber as three rings inside each other (animation 19)
/// around the day's calories.
class DiaryRings extends StatelessWidget {
  const new({
    required this.eaten,
    required this.goals,
    required this.languageCode,
    super.key,
  });

  final Nutrition eaten;
  final DailyGoals goals;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);

    return SizedBox.square(
      dimension: DiaryLayout.ringsBox,
      child: Stack(
        alignment: .center,
        children: [
          _Ring(
            share: goals.share(Nutrient.calories, eaten.calories),
            size: DiaryLayout.outerRing,
            strokeWidth: DiaryLayout.outerStroke,
            color: palette.oliveLight,
            order: 0,
          ),
          _Ring(
            share: goals.share(Nutrient.protein, eaten.protein),
            size: DiaryLayout.middleRing,
            strokeWidth: DiaryLayout.middleStroke,
            color: palette.saffron,
            order: 1,
          ),
          _Ring(
            share: goals.share(Nutrient.fiber, eaten.fiber),
            size: DiaryLayout.innerRing,
            strokeWidth: DiaryLayout.innerStroke,
            color: AppColors.tomatoOnDark,
            order: 2,
          ),
          RingCalories(
            calories: eaten.calories.round(),
            languageCode: languageCode,
          ),
        ],
      ),
    );
  }
}

class _Ring extends StatelessWidget {
  const new({
    required this.share,
    required this.size,
    required this.strokeWidth,
    required this.color,
    required this.order,
  });

  final double share;
  final double size;
  final double strokeWidth;
  final Color color;

  /// Each ring starts a little after the one around it.
  final int order;

  @override
  Widget build(BuildContext context) {
    final light = Theme.of(context).colorScheme.onInverseSurface;

    return ProgressRing(
      value: share,
      size: size,
      strokeWidth: strokeWidth,
      color: color,
      trackColor: light.withValues(alpha: DiaryLayout.ringTrackAlpha),
      duration: AppDurations.diaryRing,
      delay: AppDurations.diaryRingStagger * order,
    );
  }
}
