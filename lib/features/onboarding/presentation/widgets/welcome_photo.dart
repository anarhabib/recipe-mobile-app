import 'dart:math' as math;

import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/motion/animate_once.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/features/onboarding/presentation/providers/welcome_recipe.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';

/// The full-screen dish photo behind Welcome (`docs/DESIGN.md` §0), with a
/// dark shade so the white text on it stays readable.
///
/// After the splash, the photo settles from a slight zoom and fades in
/// (animation 2). Until it has loaded, the screen stays dark.
class WelcomePhoto extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipe = ref.watch(welcomeRecipeProvider).value;
    final language = ref.watch(appLocaleProvider).languageCode;
    final image = recipe?.image;

    return Stack(
      fit: .expand,
      children: [
        // Built from the first frame, even while the dish loads: the
        // entrance starts a timer, which must not begin late.
        Semantics(
              image: true,
              label: recipe?.title.resolve(language),
              excludeSemantics: true,
              child: image == null ? const SizedBox.shrink() : _Photo(image),
            )
            .animateOnce(context, delay: AppDurations.photoSettleDelay)
            .fadeIn(
              duration: AppDurations.photoSettle,
              curve: AppCurves.smoothOut,
            )
            .scale(
              begin: const Offset(
                WelcomeLayout.photoSettle,
                WelcomeLayout.photoSettle,
              ),
              end: const Offset(1, 1),
              duration: AppDurations.photoSettle,
              curve: AppCurves.smoothOut,
            ),
        const _Shade(),
      ],
    );
  }
}

class _Photo extends StatelessWidget {
  const new(this.image);

  final String image;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      image,
      fit: .cover,
      gaplessPlayback: true,
      excludeFromSemantics: true,
      errorBuilder: (context, error, stackTrace) => const SizedBox.shrink(),
    );
  }
}

/// Dark at the top and the bottom, almost clear in the middle.
class _Shade extends StatelessWidget {
  const new();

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
