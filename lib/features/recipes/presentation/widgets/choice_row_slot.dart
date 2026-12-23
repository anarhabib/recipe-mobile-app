import 'package:flutter/widgets.dart';
import 'package:nush/core/motion/app_curves.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';

/// Grows to make room for a `ChoiceRow`, so the cards below move smoothly
/// (animation 34). With no [row] it takes no height.
class ChoiceRowSlot extends StatelessWidget {
  const new({required this.row, super.key});

  final Widget? row;

  @override
  Widget build(BuildContext context) {
    final child = row ?? const SizedBox(width: double.infinity);

    // AnimatedSize throws when its duration is zero, so it is left out when
    // animations are off.
    if (ReducedMotion.isOn(context)) return child;

    return AnimatedSize(
      duration: AppDurations.kitchenRowReveal,
      curve: AppCurves.smoothOut,
      alignment: .topCenter,
      child: child,
    );
  }
}
