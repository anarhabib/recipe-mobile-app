import 'package:flutter/widgets.dart';
import 'package:nush/core/motion/app_curves.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/features/cooking/presentation/widgets/cook_layout.dart';

/// Fades [child] in once while it grows a little to its real size
/// (animation 28). The last step's button uses it.
class DoneMorph extends StatelessWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: ReducedMotion.duration(context, AppDurations.doneMorph),
      curve: AppCurves.smoothOut,
      child: child,
      builder: (context, progress, child) => Opacity(
        opacity: progress,
        child: Transform.scale(
          scale: CookLayout.doneStart + (1 - CookLayout.doneStart) * progress,
          child: child,
        ),
      ),
    );
  }
}
