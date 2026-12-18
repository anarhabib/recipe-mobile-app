import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_colors.dart';

/// A drawn plate of food: a rim, a thin ring, and a wedge per color.
///
/// Dishes are shown with real photos (`RecipePhoto`). This drawing only
/// stands in while a photo loads, or for a recipe that has none. It never
/// spins (`docs/DESIGN.md` §1d).
class FoodPlate extends StatelessWidget {
  const new({
    required this.size,
    required this.colors,
    this.weights,
    super.key,
  });

  final double size;
  final List<Color> colors;

  /// How big each wedge is compared with the others. Equal when null.
  final List<double>? weights;

  @override
  Widget build(BuildContext context) {
    final weights = this.weights;
    assert(
      weights == null || weights.length == colors.length,
      'Give one weight per color.',
    );

    return ExcludeSemantics(
      child: CustomPaint(
        size: Size.square(size),
        painter: _PlatePainter(colors: colors, weights: weights),
      ),
    );
  }
}

/// Draws in a 200 × 200 box, the size of the plates in `design/screens/`,
/// scaled to the real size.
class _PlatePainter extends CustomPainter {
  const new({required this.colors, required this.weights});

  final List<Color> colors;
  final List<double>? weights;

  @override
  void paint(Canvas canvas, Size size) {
    const center = Offset(100, 100);
    final ring = Paint()
      ..color = AppColors.track
      ..style = .stroke
      ..strokeWidth = 2;

    canvas
      ..scale(size.width / 200)
      ..drawCircle(center, 98, Paint()..color = AppColors.surface)
      ..drawCircle(center, 88, ring);
    _paintWedges(canvas, Rect.fromCircle(center: center, radius: 80));
  }

  void _paintWedges(Canvas canvas, Rect food) {
    final sizes = weights ?? List<double>.filled(colors.length, 1);
    final total = sizes.fold<double>(0, (sum, size) => sum + size);
    var start = 0.0;

    for (var index = 0; index < colors.length; index++) {
      final sweep = sizes[index] / total * 2 * math.pi;
      canvas.drawArc(food, start, sweep, true, Paint()..color = colors[index]);
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(_PlatePainter oldDelegate) {
    return oldDelegate.colors != colors || oldDelegate.weights != weights;
  }
}
