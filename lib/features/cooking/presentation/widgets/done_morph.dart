import 'package:flutter/widgets.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_layout.dart';

/// Bounces [child] in once: small, a little too big, then its real size
/// (animation 28). The last step's button uses it.
class DoneMorph extends StatelessWidget {
  const new({required this.child, super.key});

  final Widget child;

  static final Animatable<double> _scale = TweenSequence([
    TweenSequenceItem(
      tween: Tween<double>(
        begin: CookLayout.doneStart,
        end: CookLayout.donePeak,
      ).chain(CurveTween(curve: AppCurves.smoothOut)),
      weight: 60,
    ),
    TweenSequenceItem(
      tween: Tween<double>(
        begin: CookLayout.donePeak,
        end: 1,
      ).chain(CurveTween(curve: AppCurves.smoothOut)),
      weight: 40,
    ),
  ]);

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: ReducedMotion.duration(context, AppDurations.doneMorph),
      child: child,
      builder: (context, time, child) => Opacity(
        opacity: AppCurves.smoothOut.transform(time),
        child: Transform.scale(scale: _scale.transform(time), child: child),
      ),
    );
  }
}
