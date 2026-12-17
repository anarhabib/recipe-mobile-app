import 'package:flutter/widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:mise/core/motion/animate_once.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';

/// Animation 4: [child] rises in after [delay], then bobs up and down
/// forever. [phase] (0 to 1) is where in the bob it starts, so several tags
/// don't move together.
class FloatingTag extends StatefulWidget {
  const new({
    required this.delay,
    required this.phase,
    required this.child,
    super.key,
  });

  final Duration delay;
  final double phase;
  final Widget child;

  @override
  State<FloatingTag> createState() => _FloatingTagState();
}

class _FloatingTagState extends State<FloatingTag>
    with SingleTickerProviderStateMixin {
  // Half the loop: up, then `reverse` brings it back down.
  late final _bob = AnimationController(
    vsync: this,
    duration: AppDurations.tagBobLoop ~/ 2,
    value: widget.phase,
  );

  // Made once: a CurvedAnimation listens to its parent until disposed.
  late final _height = CurvedAnimation(
    parent: _bob,
    curve: AppCurves.easeInOut,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (ReducedMotion.isOn(context)) {
      _bob.stop();
    } else if (!_bob.isAnimating) {
      _bob.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _height.dispose();
    _bob.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const duration = AppDurations.tagRise;

    return AnimatedBuilder(
          animation: _height,
          builder: (context, child) => Transform.translate(
            offset: Offset(0, -WelcomeLayout.tagBobHeight * _height.value),
            child: child,
          ),
          child: widget.child,
        )
        .animateOnce(context, delay: widget.delay)
        .fadeIn(duration: duration, curve: AppCurves.smoothOut)
        .moveY(
          begin: WelcomeLayout.revealRise,
          end: 0,
          duration: duration,
          curve: AppCurves.smoothOut,
        )
        .blur(
          begin: const Offset(
            WelcomeLayout.revealBlur,
            WelcomeLayout.revealBlur,
          ),
          end: Offset.zero,
          duration: duration,
          curve: AppCurves.smoothOut,
        );
  }
}
