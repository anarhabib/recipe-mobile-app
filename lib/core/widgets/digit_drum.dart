import 'package:flutter/widgets.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/delayed_curve.dart';
import 'package:mise/core/motion/reduced_motion.dart';

/// One digit of a `RollingNumber`. It rolls from the old digit to the new
/// one through the digits between them, and from 0 when it first appears.
class DigitDrum extends StatelessWidget {
  const new({
    required this.digit,
    required this.style,
    this.delay = Duration.zero,
    super.key,
  });

  /// From 0 to 9.
  final int digit;
  final TextStyle style;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    const duration = AppDurations.digitRoll;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: digit.toDouble()),
      duration: ReducedMotion.duration(context, delay + duration),
      curve: delayedCurve(
        delay: delay,
        duration: duration,
        curve: AppCurves.softSpring,
      ),
      builder: (context, position, _) {
        final current = position.floor();
        final rolled = position - current;

        return ClipRect(
          child: Stack(
            children: [
              _face(current, -rolled),
              if (rolled > 0) _face(current + 1, 1 - rolled),
            ],
          ),
        );
      },
    );
  }

  // The spring goes a little past the digit. Like on a real drum, 0 comes
  // after 9 there, so there is never an empty gap.
  Widget _face(int number, double offset) {
    return FractionalTranslation(
      translation: Offset(0, offset),
      child: Text('${number % 10}', style: style),
    );
  }
}
