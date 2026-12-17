import 'package:flutter/widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:mise/core/motion/reduced_motion.dart';

/// Starts a `flutter_animate` chain that plays once after `delay`.
///
/// When the user turned animations off, it shows the end state from the first
/// frame. Zero durations are not enough: the first frame would still be
/// invisible.
extension AnimateOnce on Widget {
  Animate animateOnce(BuildContext context, {Duration delay = Duration.zero}) {
    final isStill = ReducedMotion.isOn(context);

    // flutter_animate starts its delay timer even when it won't play, so a
    // still animation gets no delay.
    return animate(
      delay: isStill ? Duration.zero : delay,
      autoPlay: !isStill,
      value: isStill ? 1 : 0,
    );
  }
}
