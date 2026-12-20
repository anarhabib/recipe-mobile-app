import 'package:flutter/widgets.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/features/recipes/presentation/widgets/swipe_layout.dart';

/// Makes a heart grow a little and spring back softly each time [beats]
/// goes up (animation 9).
class HeartPulse extends StatefulWidget {
  const new({required this.beats, required this.child, super.key});

  final int beats;
  final Widget child;

  @override
  State<HeartPulse> createState() => _HeartPulseState();
}

class _HeartPulseState extends State<HeartPulse>
    with SingleTickerProviderStateMixin {
  // Starts finished: nothing moves until the first like.
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: AppDurations.likePulse,
    value: 1,
  );

  late final Animation<double> _scale = _pulse.drive(
    TweenSequence([
      TweenSequenceItem(
        tween: Tween<double>(
          begin: 1,
          end: SwipeLayout.likeScale,
        ).chain(CurveTween(curve: AppCurves.smoothOut)),
        weight: 1,
      ),
      TweenSequenceItem(
        tween: Tween<double>(
          begin: SwipeLayout.likeScale,
          end: 1,
        ).chain(CurveTween(curve: AppCurves.tapSpring)),
        weight: 2,
      ),
    ]),
  );

  @override
  void didUpdateWidget(HeartPulse oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.beats > oldWidget.beats && !ReducedMotion.isOn(context)) {
      _pulse.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(scale: _scale, child: widget.child);
  }
}
