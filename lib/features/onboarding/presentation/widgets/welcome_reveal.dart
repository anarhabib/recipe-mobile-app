import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/animate_once.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';

/// Rises [child] 28 px out of an 8 px blur (animation 3). Each [order]
/// starts a little later than the one before.
class WelcomeReveal extends StatelessWidget {
  const new({required this.order, required this.child, super.key});

  final int order;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    const duration = AppDurations.headlineReveal;
    final delay =
        AppDurations.headlineDelay + AppDurations.headlineStagger * order;
    const blur = WelcomeLayout.revealBlur;

    return child
        .animateOnce(context, delay: delay)
        .fadeIn(duration: duration, curve: AppCurves.smoothOut)
        .moveY(
          begin: WelcomeLayout.revealRise,
          end: 0,
          duration: duration,
          curve: AppCurves.smoothOut,
        )
        .blur(
          begin: const Offset(blur, blur),
          end: Offset.zero,
          duration: duration,
          curve: AppCurves.smoothOut,
        );
  }
}
