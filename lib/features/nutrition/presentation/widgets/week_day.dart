import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_layout.dart';

/// One day in the week strip: its short name over its number. The text turns
/// light as the ink pill arrives behind it.
class WeekDay extends StatelessWidget {
  const new({
    required this.date,
    required this.isSelected,
    required this.languageCode,
    super.key,
  });

  final DateTime date;
  final bool isSelected;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return TweenAnimationBuilder<Color?>(
      tween: ColorTween(
        end: isSelected ? colors.onInverseSurface : colors.onSurface,
      ),
      duration: ReducedMotion.duration(context, AppDurations.chipSelect),
      curve: AppCurves.smoothOut,
      builder: (context, color, _) => Padding(
        padding: const .symmetric(vertical: DiaryLayout.dayPadding),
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
    );
  }
}
