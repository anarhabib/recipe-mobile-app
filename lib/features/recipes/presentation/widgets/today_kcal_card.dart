import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/core/widgets/progress_ring.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// The card at the bottom of Discover with today's calories against the
/// daily goal. Tapping it opens the Diary.
class TodayKcalCard extends StatelessWidget {
  const new({
    required this.eaten,
    required this.goal,
    required this.onTap,
    super.key,
  });

  final int eaten;
  final int goal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final palette = AppPalette.of(context);
    final share = goal <= 0 ? 0.0 : (eaten / goal).clamp(0.0, 1.0);

    // The ring is a drawing, so the tomato color is fine here.
    return Pressable(
      onTap: onTap,
      pressedScale: 0.97,
      child: Container(
        padding: const .symmetric(
          horizontal: AppSpacing.gap16,
          vertical: AppSpacing.gap14,
        ),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: AppRadii.listCard,
        ),
        child: Row(
          spacing: AppSpacing.gap14,
          children: [
            ProgressRing(
              value: share,
              size: DiscoverLayout.todayRing,
              strokeWidth: DiscoverLayout.todayRingStroke,
              color: palette.tomato,
              trackColor: palette.track,
              duration: AppDurations.todayFill,
              delay: AppDurations.todayFillDelay,
            ),
            Expanded(
              child: _Numbers(eaten: eaten, goal: goal),
            ),
            _FillBar(share: share),
          ],
        ),
      ),
    );
  }
}

/// "Today so far" over the calories eaten and the goal.
class _Numbers extends StatelessWidget {
  const new({required this.eaten, required this.goal});

  final int eaten;
  final int goal;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: .start,
      spacing: DiscoverLayout.macroGap,
      children: [
        Text(
          texts.discoverTodaySoFar,
          style: AppTypography.captionSmall.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
        Text(
          texts.discoverTodayKcal(eaten, goal),
          style: AppTypography.bodyStrong.copyWith(color: colors.onSurface),
        ),
      ],
    );
  }
}

/// A short olive bar that fills to [share] of its width.
class _FillBar extends StatelessWidget {
  const new({required this.share});

  final double share;

  @override
  Widget build(BuildContext context) {
    final total = ReducedMotion.duration(
      context,
      AppDurations.todayFillDelay + AppDurations.todayFill,
    );
    final delayShare = total == Duration.zero
        ? 0.0
        : AppDurations.todayFillDelay.inMicroseconds / total.inMicroseconds;

    return ClipRRect(
      borderRadius: AppRadii.pill,
      child: Container(
        width: DiscoverLayout.todayBarWidth,
        height: DiscoverLayout.todayBarHeight,
        alignment: .centerLeft,
        color: AppPalette.of(context).track,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: share),
          duration: total,
          curve: Interval(delayShare, 1, curve: AppCurves.smoothOut),
          builder: (context, fill, _) => FractionallySizedBox(
            widthFactor: fill,
            heightFactor: 1,
            child: ColoredBox(color: Theme.of(context).colorScheme.primary),
          ),
        ),
      ),
    );
  }
}
