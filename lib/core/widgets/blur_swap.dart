import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:nush/core/motion/app_curves.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';

/// Swaps [child] for a new one that comes in out of a blur (animations 14,
/// 16 and 27 in `docs/DESIGN.md`).
///
/// Give each child a different `key`, such as `ValueKey(servings)`: a new
/// key starts the swap. The new child fades in, moves from [slideFrom] to
/// its place, grows from [scaleFrom] and sharpens from [blur]. The old one
/// disappears at once, so two numbers never overlap.
class BlurSwap extends StatelessWidget {
  const new({
    required this.child,
    this.slideFrom = Offset.zero,
    this.scaleFrom = 1,
    this.blur = 4,
    this.duration = AppDurations.numberSwap,
    this.alignment = Alignment.center,
    super.key,
  });

  final Widget child;

  /// Where the new child starts, in pixels from its place: `Offset(0, 8)`
  /// rises from below.
  final Offset slideFrom;
  final double scaleFrom;

  /// How blurry the new child starts, as a blur sigma.
  final double blur;
  final Duration duration;

  /// Where both children sit while they swap. Text blocks of different
  /// heights need the top, or the new one would jump at the end.
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: ReducedMotion.duration(context, duration),
      // The old child jumps to the start values, where it is invisible.
      switchOutCurve: const Threshold(1),
      layoutBuilder: (current, previous) =>
          Stack(alignment: alignment, children: [...previous, ?current]),
      transitionBuilder: (child, animation) => _BlurIn(
        animation: animation,
        slideFrom: slideFrom,
        scaleFrom: scaleFrom,
        blur: blur,
        child: child,
      ),
      child: child,
    );
  }
}

class _BlurIn extends StatelessWidget {
  const new({
    required this.animation,
    required this.slideFrom,
    required this.scaleFrom,
    required this.blur,
    required this.child,
  });

  final Animation<double> animation;
  final Offset slideFrom;
  final double scaleFrom;
  final double blur;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      child: child,
      builder: (context, child) {
        final smooth = AppCurves.smoothOut.transform(animation.value);
        final left = 1 - smooth;
        final sigma = blur * left;

        // The same widgets on every frame: adding or removing one would
        // build the child anew, and its own animations would start again.
        return Opacity(
          opacity: smooth,
          child: ImageFiltered(
            // A blur of 0 still costs a layer, so it is off when sharp.
            enabled: sigma > 0,
            imageFilter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
            child: Transform.translate(
              offset: slideFrom * left,
              child: Transform.scale(
                scale: lerpDouble(scaleFrom, 1, smooth),
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}
