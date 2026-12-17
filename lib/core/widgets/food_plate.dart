import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_colors.dart';

/// A drawn plate of food: a rim, a thin ring, and a wedge per color.
///
/// It stands in for food photos until there are some. The plate turns once
/// every 48 s, unless [spinning] is false or the user turned animations off.
/// [toppings] is painted on top and turns with the plate.
class FoodPlate extends StatefulWidget {
  const new({
    required this.size,
    required this.colors,
    this.weights,
    this.toppings,
    this.spinning = true,
    super.key,
  });

  final double size;
  final List<Color> colors;

  /// How big each wedge is compared with the others. Equal when null.
  final List<double>? weights;
  final CustomPainter? toppings;
  final bool spinning;

  @override
  State<FoodPlate> createState() => _FoodPlateState();
}

class _FoodPlateState extends State<FoodPlate>
    with SingleTickerProviderStateMixin {
  late final _spin = AnimationController(
    vsync: this,
    duration: AppDurations.plateSpinLoop,
  );

  // Runs again when the animation setting changes.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateSpin();
  }

  @override
  void didUpdateWidget(FoodPlate oldWidget) {
    super.didUpdateWidget(oldWidget);
    _updateSpin();
  }

  void _updateSpin() {
    final shouldSpin = widget.spinning && !ReducedMotion.isOn(context);

    if (!shouldSpin) {
      _spin.stop();
    } else if (!_spin.isAnimating) {
      _spin.repeat();
    }
  }

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final weights = widget.weights;
    assert(
      weights == null || weights.length == widget.colors.length,
      'Give one weight per color.',
    );

    // The outer RepaintBoundary keeps the turning plate from repainting the
    // rest of the screen. The inner one records the drawing once, so each
    // frame only turns it.
    return ExcludeSemantics(
      child: RepaintBoundary(
        child: RotationTransition(
          // The controller already runs at a constant speed.
          turns: _spin,
          child: RepaintBoundary(
            child: CustomPaint(
              size: Size.square(widget.size),
              painter: _PlatePainter(colors: widget.colors, weights: weights),
              foregroundPainter: widget.toppings,
            ),
          ),
        ),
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
