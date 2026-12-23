import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/motion/app_curves.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/features/nutrition/domain/entities/day_result.dart';
import 'package:nush/features/nutrition/presentation/widgets/day_result_badge.dart';
import 'package:nush/features/nutrition/presentation/widgets/diary_layout.dart';

/// One day in the week strip: its short name over its number. The text turns
/// light as the ink pill arrives behind it.
///
/// With own goals, the day is tinted olive when the goal was reached and
/// tomato when it wasn't, with a tiny badge on its corner.
class WeekDay extends StatelessWidget {
  const new({
    required this.date,
    required this.isSelected,
    required this.languageCode,
    this.result,
    this.hasPlan = false,
    super.key,
  });

  final DateTime date;
  final bool isSelected;
  final String languageCode;
  final DayResult? result;

  /// Shows a small dot under the number.
  final bool hasPlan;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final duration = ReducedMotion.duration(context, AppDurations.chipSelect);

    return TweenAnimationBuilder<Color?>(
      tween: ColorTween(
        end: isSelected ? colors.onInverseSurface : colors.onSurface,
      ),
      duration: duration,
      curve: AppCurves.smoothOut,
      builder: (context, color, _) => Stack(
        // Keeps the day as wide as its slot.
        fit: .passthrough,
        clipBehavior: .none,
        children: [
          AnimatedContainer(
            duration: duration,
            curve: AppCurves.smoothOut,
            margin: const .symmetric(horizontal: DiaryLayout.dayTintGap),
            padding: const .symmetric(vertical: DiaryLayout.dayPadding),
            decoration: BoxDecoration(
              color: _tint(AppPalette.of(context)),
              borderRadius: DiaryLayout.dayRadius,
            ),
            child: Column(
              spacing: DiaryLayout.dayGap,
              children: [
                Text(
                  DateFormat.E(languageCode).format(date),
                  style: AppTypography.micro.copyWith(
                    color: color?.withValues(alpha: DiaryLayout.dayNameAlpha),
                  ),
                ),
                Text(
                  DateFormat.d(languageCode).format(date),
                  style: AppTypography.amount.copyWith(color: color),
                ),
              ],
            ),
          ),
          if (hasPlan)
            Positioned(
              left: 0,
              right: 0,
              bottom: DiaryLayout.planDotBottom,
              child: Center(
                child: Container(
                  width: DiaryLayout.planDot,
                  height: DiaryLayout.planDot,
                  decoration: BoxDecoration(
                    color: isSelected ? color : colors.primary,
                    shape: .circle,
                  ),
                ),
              ),
            ),
          Positioned(
            top: DiaryLayout.resultTop,
            right: DiaryLayout.resultRight,
            child: DayResultBadge(result: result),
          ),
        ],
      ),
    );
  }

  /// Clear on the picked day, where the ink pill is behind the text.
  Color _tint(AppPalette palette) {
    final (color, alpha) = switch (result) {
      .reached => (palette.oliveLight, DiaryLayout.reachedAlpha),
      .missed => (palette.tomato, DiaryLayout.missedAlpha),
      null => (palette.oliveLight, 0.0),
    };

    return color.withValues(alpha: isSelected ? 0 : alpha);
  }
}
