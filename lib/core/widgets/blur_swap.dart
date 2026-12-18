import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';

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
    this.scaleCurve = AppCurves.smoothOut,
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

  /// The curve of the scale. A springy curve is fine here, but never for
  /// the fade or the blur, which break above 1.
  final Curve scaleCurve;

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
        scaleCurve: scaleCurve,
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
    required this.scaleCurve,
    required this.child,
  });

  final Animation<double> animation;
  final Offset slideFrom;
  final double scaleFrom;
  final double blur;
  final Curve scaleCurve;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      child: child,
      builder: (context, child) {
        final time = animation.value;
        final smooth = AppCurves.smoothOut.transform(time);
        // The old child, or the new one before it starts: invisible, so it
        // needs no blur or movement.
        if (smooth <= 0) return Opacity(opacity: 0, child: child);

        final left = 1 - smooth;
        final scale = lerpDouble(scaleFrom, 1, scaleCurve.transform(time));
        final sigma = blur * left;

        final moved = Transform.translate(
          offset: slideFrom * left,
          child: Transform.scale(scale: scale ?? 1, child: child),
        );

        return Opacity(
          opacity: smooth,
          // A blur of 0 still costs a layer, so it is left out when sharp.
          child: sigma <= 0
              ? moved
              : ImageFiltered(
                  imageFilter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
                  child: moved,
                ),
        );
      },
    );
  }
}
