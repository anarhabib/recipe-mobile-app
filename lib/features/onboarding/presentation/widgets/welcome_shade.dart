import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';

/// Dark at the top and the bottom of a Welcome photo, clear in the middle.
/// On a short screen the two shades lie over each other, without an edge.
class WelcomeShade extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: _Shade(from: .topCenter, steps: WelcomeLayout.shadeTop),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: _Shade(from: .bottomCenter, steps: WelcomeLayout.shadeBottom),
        ),
      ],
    );
  }
}

/// One shade that starts at the edge [from]. Each of its [steps] is an
/// opacity and how many pixels it is from that edge.
class _Shade extends StatelessWidget {
  const new({required this.from, required this.steps});

  final Alignment from;
  final List<(double, double)> steps;

  @override
  Widget build(BuildContext context) {
    final (_, height) = steps.last;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: from,
          end: -from,
          colors: [
            for (final (opacity, _) in steps)
              AppColors.photoShade.withValues(alpha: opacity),
          ],
          stops: [for (final (_, distance) in steps) distance / height],
        ),
      ),
      child: SizedBox(height: height),
    );
  }
}
