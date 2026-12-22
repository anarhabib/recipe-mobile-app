import 'dart:math' as math;

import 'package:flutter/animation.dart';

/// The way a sheet moves on after a finger lets it go: it keeps the
/// finger's speed and stops softly, like a spring that never goes too far.
/// iPhone sheets move like this.
class ReleaseCurve extends Curve {
  /// [speed] is the finger's speed towards the goal, in whole distances per
  /// animation: 2 would arrive after half of the time.
  const new({required this.speed});

  final double speed;

  /// How stiff the spring is. At 8 it is 99.7% there at the end.
  static const _stiffness = 8.0;

  @override
  double transformInternal(double t) {
    // A faster start would shoot past the goal, and a finger that moved
    // away from it must not pull the sheet back first.
    final start = speed.clamp(0.0, _stiffness);

    return 1 - (1 + (_stiffness - start) * t) * math.exp(-_stiffness * t);
  }
}
