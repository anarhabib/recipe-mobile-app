import 'package:flutter/widgets.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/widgets/pressable.dart';

/// A row of equal slots with a pill behind the picked one. The pill slides
/// to the slot that is tapped (animations 6, 17 and 21 in `docs/DESIGN.md`).
///
/// [itemBuilder] draws each slot's content; [labelOf] is what a screen
/// reader says for it.
class SlidingPillSelector extends StatelessWidget {
  const new({
    required this.itemCount,
    required this.selectedIndex,
    required this.onSelected,
    required this.itemBuilder,
    required this.labelOf,
    required this.pillColor,
    required this.pillRadius,
    this.pillMargin = EdgeInsets.zero,
    this.duration = AppDurations.pillSlide,
    super.key,
  });

  final int itemCount;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final Widget Function(BuildContext context, int index, bool isSelected)
  itemBuilder;
  final String Function(int index) labelOf;
  final Color pillColor;
  final BorderRadius pillRadius;

  /// Makes the pill smaller than its slot, so a small pill keeps a big tap
  /// area.
  final EdgeInsets pillMargin;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final slotWidth = constraints.maxWidth / itemCount;

        return Stack(
          children: [
            AnimatedPositioned(
              duration: ReducedMotion.duration(context, duration),
              curve: AppCurves.spring,
              left: selectedIndex * slotWidth,
              top: 0,
              bottom: 0,
              width: slotWidth,
              child: Padding(
                padding: pillMargin,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: pillColor,
                    borderRadius: pillRadius,
                  ),
                ),
              ),
            ),
            Row(
              children: [
                for (var index = 0; index < itemCount; index++)
                  Expanded(child: _slot(context, index)),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _slot(BuildContext context, int index) {
    final isSelected = index == selectedIndex;

    // One screen reader node per slot, which says whether it is picked.
    return Semantics(
      button: true,
      selected: isSelected,
      label: labelOf(index),
      onTap: () => onSelected(index),
      excludeSemantics: true,
      child: Pressable(
        onTap: () => onSelected(index),
        pressedScale: 0.92,
        child: itemBuilder(context, index, isSelected),
      ),
    );
  }
}
