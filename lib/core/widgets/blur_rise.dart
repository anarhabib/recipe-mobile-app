import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/delayed_curve.dart';
import 'package:mise/core/motion/reduced_motion.dart';

/// Brings [child] in once: it rises by [distance] out of a blur while it
/// fades in, after [delay]. A new `key` plays it again.
class BlurRise extends StatelessWidget {
  const new({
    required this.child,
    required this.duration,
    required this.distance,
    this.delay = Duration.zero,
    this.blur = 6,
    super.key,
  });

  final Widget child;
  final Duration duration;

  /// In pixels.
  final double distance;
  final Duration delay;

  /// How blurry [child] starts, as a blur sigma.
  final double blur;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: ReducedMotion.duration(context, delay + duration),
      curve: delayedCurve(
        delay: delay,
        duration: duration,
        curve: AppCurves.smoothOut,
      ),
      child: child,
      builder: (context, progress, child) {
        final left = 1 - progress;
        final sigma = blur * left;

        // The same widgets stay in the tree at the end, so [child] keeps
        // its state, such as a ring that is still filling.
        return Opacity(
          opacity: progress,
          child: ImageFiltered(
            enabled: sigma > 0,
            imageFilter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
            child: Transform.translate(
              offset: Offset(0, distance * left),
              child: child,
            ),
          ),
        );
      },
    );
  }
}
