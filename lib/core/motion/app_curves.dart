import 'package:flutter/animation.dart';

/// Every animation curve, from `docs/DESIGN.md` §4.
///
/// [spring], [softSpring] and [plateDrop] go past 1 and come back. That is
/// fine for position, scale and rotation. Never use them for opacity, blur or
/// a [TweenSequence]: those break above 1.
abstract final class AppCurves {
  /// Entrances, sheets and fills. The default choice.
  static const smoothOut = Cubic(0.2, 0.8, 0.2, 1);

  /// Sliding pills, badges, button morphs and press feedback.
  static const spring = Cubic(0.34, 1.56, 0.64, 1);

  /// Rings, rolling numbers and bars.
  static const softSpring = Cubic(0.34, 1.3, 0.64, 1);

  /// The dot that flies to the basket.
  static const fly = Cubic(0.5, 0, 0.4, 1);

  /// The splash morph on Welcome.
  static const dramatic = Cubic(0.7, 0, 0.2, 1);

  /// The big plate landing on Welcome.
  static const plateDrop = Cubic(0.2, 0.9, 0.25, 1.15);

  /// The switch thumb. Its bounce comes from the steps, not from this curve.
  static const switchBounce = Cubic(0.3, 0.7, 0.4, 1);

  /// The highlight that sweeps once across the order card.
  static const glint = Cubic(0.4, 0, 0.2, 1);

  /// Loops that go back and forth, such as floating tags and steam.
  static const Curve easeInOut = Curves.easeInOut;

  /// Pulse rings, which spread out and fade.
  static const Curve easeOut = Curves.easeOut;

  /// Constant speed: spinning plates and the timer ring.
  static const Curve linear = Curves.linear;
}
