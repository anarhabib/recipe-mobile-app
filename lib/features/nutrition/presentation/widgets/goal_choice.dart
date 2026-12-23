import 'package:material_ui/material_ui.dart';
import 'package:nush/core/motion/app_curves.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/nutrition/presentation/widgets/goals_layout.dart';

/// One answer on the body page: light glass, or ink when it is picked
/// (animation 6 in `docs/DESIGN.md`).
class GoalChoice extends StatelessWidget {
  const new({
    required this.title,
    required this.isSelected,
    required this.onTap,
    this.detail,
    this.isCentered = false,
    super.key,
  });

  final String title;

  /// A small line under [title] that explains it.
  final String? detail;

  /// Puts the text in the middle, for short answers next to each other.
  final bool isCentered;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final detail = this.detail;
    final fill = MediaQuery.highContrastOf(context)
        ? AppGlass.solidFill
        : AppGlass.meshCardFill;

    return MergeSemantics(
      child: Semantics(
        selected: isSelected,
        child: Pressable(
          onTap: onTap,
          pressedScale: GoalsLayout.choicePressedScale,
          child: AnimatedContainer(
            duration: ReducedMotion.duration(context, AppDurations.chipSelect),
            curve: AppCurves.smoothOut,
            constraints: const BoxConstraints(minHeight: AppSpacing.ctaHeight),
            padding: GoalsLayout.choicePadding,
            decoration: BoxDecoration(
              color: isSelected
                  ? colors.inverseSurface
                  : colors.surface.withValues(alpha: fill),
              borderRadius: GoalsLayout.rowRadius,
            ),
            child: DefaultTextStyle.merge(
              style: TextStyle(
                color: isSelected ? colors.onInverseSurface : colors.onSurface,
              ),
              child: Column(
                mainAxisAlignment: .center,
                crossAxisAlignment: isCentered ? .center : .start,
                spacing: GoalsLayout.choiceTextGap,
                children: [
                  Text(title, style: AppTypography.labelStrong),
                  if (detail != null)
                    Text(detail, style: AppTypography.captionSmall),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
