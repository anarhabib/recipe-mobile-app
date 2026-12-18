import 'package:flutter/animation.dart';

/// A curve that waits for [delay], then plays [curve] over [duration].
///
/// Use it with an animation that lasts `delay + duration`. The wait is then
/// part of one animation, so no timer is needed.
Curve delayedCurve({
  required Duration delay,
  required Duration duration,
  required Curve curve,
}) {
  final total = delay + duration;
  if (total == Duration.zero) return curve;

  return Interval(delay.inMicroseconds / total.inMicroseconds, 1, curve: curve);
}
