import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/delayed_curve.dart';
import 'package:mise/core/motion/entrance_gate.dart';
import 'package:mise/core/motion/page_arrival.dart';
import 'package:mise/core/motion/reduced_motion.dart';

/// Brings [child] in once: it fades in while it rises a little. Every
/// screen uses it, so content enters the same calm way everywhere
/// (`docs/DESIGN.md` §0, Motion). A new `key` plays it again.
///
/// It waits while an [EntranceGate] above it is closed, as during the
/// opening, and is there at once on a page that slides in as a whole
/// ([PageArrival]). The delay is part of the animation, so tests need no
/// timers.
class RiseIn extends StatelessWidget {
  const new({
    required this.child,
    this.order = 0,
    this.delay = Duration.zero,
    this.scaleFrom = 1,
    this.distance = 16,
    super.key,
  });

  final Widget child;

  /// Block 0 comes first, and each next one a little later.
  final int order;

  /// An extra wait before block 0.
  final Duration delay;

  /// [child] grows to its size from this one. 1 only rises.
  final double scaleFrom;

  /// How far [child] rises. 0 only fades in.
  final double distance;

  /// Blocks far down a list don't wait any longer than this one.
  static const _lastOrder = 6;

  @override
  Widget build(BuildContext context) {
    const duration = AppDurations.rise;
    final wait = delay + AppDurations.riseStagger * math.min(order, _lastOrder);

    return TweenAnimationBuilder<double>(
      tween: Tween(
        // Only the first build uses it.
        begin: PageArrival.isArriving(context) ? 1 : 0,
        end: EntranceGate.isOpenOf(context) ? 1 : 0,
      ),
      duration: ReducedMotion.duration(context, wait + duration),
      curve: delayedCurve(
        delay: wait,
        duration: duration,
        curve: AppCurves.smoothOut,
      ),
      child: child,
      // The same widgets stay in the tree at the end, so [child] keeps its
      // state, such as a ring that is still filling.
      builder: (context, progress, child) => Opacity(
        opacity: progress,
        child: Transform.translate(
          offset: Offset(0, distance * (1 - progress)),
          child: Transform.scale(
            scale: scaleFrom + (1 - scaleFrom) * progress,
            child: child,
          ),
        ),
      ),
    );
  }
}
