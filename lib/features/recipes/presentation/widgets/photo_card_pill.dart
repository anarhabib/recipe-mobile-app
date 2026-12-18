import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// The small dark glass pill with a dish's numbers on a photo card. It
/// rises out of a blur after its card (animation 7).
class PhotoCardPill extends StatelessWidget {
  const new({required this.text, required this.progress, super.key});

  final String text;

  /// 0 is hidden, 1 is the pill at rest.
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: progress,
      child: _Pill(text: text),
      builder: (context, pill) {
        final rest = 1 - progress.value;
        final sigma = DiscoverLayout.pillBlur * rest;

        return Opacity(
          opacity: progress.value,
          child: Transform.translate(
            offset: Offset(0, DiscoverLayout.pillRise * rest),
            child: ImageFiltered(
              enabled: rest > 0,
              imageFilter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
              child: pill,
            ),
          ),
        );
      },
    );
  }
}

class _Pill extends StatelessWidget {
  const new({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      borderRadius: AppRadii.pill,
      fill: AppGlass.darkButton,
      tinted: true,
      shadows: const [],
      child: Container(
        constraints: const BoxConstraints(minHeight: DiscoverLayout.pillHeight),
        padding: const .symmetric(horizontal: AppSpacing.gap14),
        child: Center(
          widthFactor: 1,
          heightFactor: 1,
          child: Text(
            text,
            maxLines: 1,
            style: AppTypography.captionStrong.copyWith(
              color: Theme.of(context).colorScheme.surface,
            ),
          ),
        ),
      ),
    );
  }
}
