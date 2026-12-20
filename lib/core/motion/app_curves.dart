import 'package:flutter/animation.dart';

/// Every animation curve, from `docs/DESIGN.md` §4.
///
/// Motion in Nush is calm. Only the springs and [settle] go past 1, once
/// and by very little: where a finger has just touched something, and when
/// the opening's logo lands.
abstract final class AppCurves {
  /// Starts quickly and stops softly. The default choice: entrances,
  /// morphs, sheets and rings.
  static const smoothOut = Cubic(0.2, 0.8, 0.2, 1);

  /// Things that slide to a new place after a tap or a swipe: they go about
  /// 4% too far and settle.
  static const softSpring = Cubic(0.3, 1.35, 0.5, 1);

  /// Small changes of size after a tap, such as a button that is let go.
  /// It goes 25% too far, which is under 1% of a button's size.
  static const tapSpring = Cubic(0.3, 2, 0.5, 1);

  /// The opening, where the olive screen shrinks into the logo badge: a
  /// slow start, a fast middle and a soft stop.
  static const morph = Cubic(0.6, 0, 0.3, 1);

  /// The logo on its way up to its place: it rises a little above it (3%)
  /// and sits down.
  static const settle = Cubic(0.5, 0, 0.3, 1.25);

  /// The dot that flies to the basket.
  static const fly = Cubic(0.5, 0, 0.4, 1);

  /// The highlight that sweeps once across the order card.
  static const glint = Cubic(0.4, 0, 0.2, 1);

  /// Loops and nudges that go back and forth.
  static const Curve easeInOut = Curves.easeInOut;

  /// Pulse rings, which spread out and fade.
  static const Curve easeOut = Curves.easeOut;

  /// Constant speed: spinners and the timer ring.
  static const Curve linear = Curves.linear;
}
