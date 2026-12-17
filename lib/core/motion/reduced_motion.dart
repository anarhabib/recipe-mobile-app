import 'package:flutter/widgets.dart';

/// Reads the phone's "remove animations" setting.
abstract final class ReducedMotion {
  static bool isOn(BuildContext context) {
    return MediaQuery.disableAnimationsOf(context);
  }

  /// Returns [normal], or zero when the user turned animations off.
  ///
  /// Use it for durations, delays and staggers of animations that play once.
  /// Not for loops: `AnimationController.repeat` fails with a zero duration.
  /// Check [isOn] and don't start the loop instead.
  static Duration duration(BuildContext context, Duration normal) {
    return isOn(context) ? Duration.zero : normal;
  }
}
