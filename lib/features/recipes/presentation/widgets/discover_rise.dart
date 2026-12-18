import 'package:flutter/widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:mise/core/motion/animate_once.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// Fades [child] in while it rises into place, after [delay]. Each block of
/// Discover uses it once, the first time it appears.
class DiscoverRise extends StatelessWidget {
  const new({required this.child, this.delay = Duration.zero, super.key});

  final Widget child;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    return child
        .animateOnce(context, delay: delay)
        .fadeIn(duration: AppDurations.discoverRise, curve: AppCurves.smoothOut)
        .moveY(
          begin: DiscoverLayout.riseDistance,
          end: 0,
          duration: AppDurations.discoverRise,
          curve: AppCurves.smoothOut,
        );
  }
}
