import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';

/// Dark at the top and the bottom of a Welcome photo, almost clear in the
/// middle.
class WelcomeShade extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final height = constraints.maxHeight;
        // Pixels become shares of this screen's height. On a very short
        // screen the bottom band may start above the top one ends; the
        // max keeps the stops in order.
        final stops = [
          for (final (opacity, top) in WelcomeLayout.shadeTop)
            (opacity, top / height),
          for (final (opacity, fromBottom) in WelcomeLayout.shadeBottom)
            (opacity, (height - fromBottom) / height),
        ];
        var last = 0.0;

        return DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: .topCenter,
              end: .bottomCenter,
              colors: [
                for (final (opacity, _) in stops)
                  AppColors.photoShade.withValues(alpha: opacity),
              ],
              stops: [
                for (final (_, stop) in stops) last = math.max(last, stop),
              ],
            ),
          ),
        );
      },
    );
  }
}
