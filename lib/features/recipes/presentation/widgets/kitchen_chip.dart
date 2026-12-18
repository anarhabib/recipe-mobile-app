import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// One kitchen in the Discover selector: a small plate in a ring, with the
/// kitchen's name under it. The ring turns olive when it is picked.
class KitchenChip extends StatelessWidget {
  const new({
    required this.label,
    required this.colors,
    required this.isSelected,
    super.key,
  });

  final String label;

  /// Three colors for the small plate: the food, a wedge and the middle.
  final List<Color> colors;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ringColor = isSelected ? scheme.primary : colors[1];

    return Padding(
      padding: const .only(top: AppSpacing.gap6, bottom: AppSpacing.gap12),
      child: Column(
        spacing: AppSpacing.gap8,
        children: [
          AnimatedContainer(
            duration: ReducedMotion.duration(context, AppDurations.kitchenRing),
            curve: AppCurves.smoothOut,
            width: DiscoverLayout.kitchenIcon,
            height: DiscoverLayout.kitchenIcon,
            alignment: .center,
            decoration: BoxDecoration(
              color: scheme.surface,
              shape: .circle,
              border: Border.all(
                color: ringColor,
                width: DiscoverLayout.kitchenRingWidth,
              ),
            ),
            child: CustomPaint(
              size: const .square(DiscoverLayout.kitchenPlate),
              painter: _SmallPlatePainter(colors),
            ),
          ),
          // Long names shrink a little instead of being cut off.
          FittedBox(
            fit: .scaleDown,
            child: Text(
              label,
              maxLines: 1,
              style: AppTypography.captionSmallStrong.copyWith(
                color: scheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A plate seen from above, drawn in a 40 × 40 box as in the HTML: the food,
/// a quarter wedge from the top to the right, and a middle.
class _SmallPlatePainter extends CustomPainter {
  const new(this.colors);

  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    const center = Offset(20, 20);
    final food = Rect.fromCircle(center: center, radius: 18);

    canvas
      ..scale(size.width / 40)
      ..drawCircle(center, 18, Paint()..color = colors[0])
      ..drawArc(
        food,
        -math.pi / 2,
        math.pi / 2,
        true,
        Paint()..color = colors[1],
      )
      ..drawCircle(center, 7, Paint()..color = colors[2]);
  }

  @override
  bool shouldRepaint(_SmallPlatePainter oldDelegate) {
    return oldDelegate.colors != colors;
  }
}
