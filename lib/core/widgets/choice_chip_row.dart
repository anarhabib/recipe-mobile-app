import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/pressable.dart';

/// Chips of which one is picked: ink when picked, white otherwise. They
/// wrap onto more lines when they don't fit.
class ChoiceChipRow extends StatelessWidget {
  const new({
    required this.count,
    required this.selectedIndex,
    required this.onSelected,
    required this.chipBuilder,
    super.key,
  });

  final int count;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  /// The chip's content, in the color it is given.
  final Widget Function(BuildContext context, int index, Color color)
  chipBuilder;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final duration = ReducedMotion.duration(context, AppDurations.chipSelect);

    return Wrap(
      spacing: AppSpacing.gap8,
      runSpacing: AppSpacing.gap8,
      children: [
        for (var index = 0; index < count; index++)
          Pressable(
            onTap: () => onSelected(index),
            toggled: index == selectedIndex,
            child: AnimatedContainer(
              duration: duration,
              curve: AppCurves.smoothOut,
              constraints: const BoxConstraints(
                minHeight: AppSpacing.minTouchTarget,
              ),
              padding: const .symmetric(
                horizontal: AppSpacing.gap14,
                vertical: AppSpacing.gap6,
              ),
              decoration: BoxDecoration(
                color: index == selectedIndex
                    ? colors.inverseSurface
                    : colors.surface,
                borderRadius: AppRadii.listCardSmall,
              ),
              // In the middle of the touch height, and as wide as its text.
              child: Center(
                widthFactor: 1,
                heightFactor: 1,
                child: chipBuilder(
                  context,
                  index,
                  index == selectedIndex
                      ? colors.onInverseSurface
                      : colors.onSurface,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
