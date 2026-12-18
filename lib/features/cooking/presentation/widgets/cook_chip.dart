import 'dart:ui';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_layout.dart';
import 'package:mise/features/recipes/domain/entities/ingredient_icon.dart';

/// An ingredient this step needs: its line icon and its name. Chips
/// pop in one after another (animation 27).
class CookChip extends StatelessWidget {
  const new({
    required this.name,
    required this.icon,
    required this.index,
    super.key,
  });

  final String name;
  final IngredientIcon icon;

  /// The chip's place in the row. Later chips wait a little longer.
  final int index;

  @override
  Widget build(BuildContext context) {
    final delay = AppDurations.chipPopDelay + AppDurations.chipStagger * index;
    final total = delay + AppDurations.chipPop;
    // The wait is the first part of one longer animation, so no timer is
    // needed.
    final delayShare = delay.inMicroseconds / total.inMicroseconds;
    final fade = Interval(delayShare, 1, curve: AppCurves.smoothOut);
    final pop = Interval(delayShare, 1, curve: AppCurves.spring);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: ReducedMotion.duration(context, total),
      child: _Chip(name: name, icon: icon),
      builder: (context, time, chip) {
        final popped = pop.transform(time);
        final scale = lerpDouble(CookLayout.chipScale, 1, popped) ?? 1;

        return Opacity(
          opacity: fade.transform(time),
          child: Transform.translate(
            offset: Offset(0, CookLayout.chipRise * (1 - popped)),
            child: Transform.scale(scale: scale, child: chip),
          ),
        );
      },
    );
  }
}

class _Chip extends StatelessWidget {
  const new({required this.name, required this.icon});

  final String name;
  final IngredientIcon icon;

  @override
  Widget build(BuildContext context) {
    final white = Theme.of(context).colorScheme.onInverseSurface;

    return GlassSurface(
      borderRadius: AppRadii.pill,
      dark: true,
      // It lies on the plain dark background: nothing to blur.
      blurred: false,
      child: Padding(
        padding: const .symmetric(
          horizontal: AppSpacing.gap12,
          vertical: CookLayout.chipPad,
        ),
        child: Row(
          mainAxisSize: .min,
          spacing: AppSpacing.gap6,
          children: [
            SvgPicture.asset(
              icon.asset,
              width: CookLayout.chipIcon,
              height: CookLayout.chipIcon,
              excludeFromSemantics: true,
              colorFilter: .mode(white, .srcIn),
            ),
            Flexible(
              child: Text(
                name,
                style: AppTypography.caption.copyWith(color: white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
