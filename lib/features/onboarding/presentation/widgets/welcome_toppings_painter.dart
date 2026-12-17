import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:mise/core/theme/app_food_colors.dart';

/// The toppings on the Welcome plate: tomato slices, herbs, carrot sticks,
/// leaves, pepper and an egg in the middle.
///
/// Positions are copied from the SVG in `design/screens/Main.dc.html`, which
/// draws in a 200 × 200 box.
class WelcomeToppingsPainter extends CustomPainter {
  const new();

  // (x, y, outer radius, inner radius)
  static const _tomatoes = [(52.0, 80.0, 10.0, 6.5), (66.0, 64.0, 9.0, 5.5)];
  static const _smallTomato = (44.0, 99.0, 8.0, 5.0);

  // (x, y, half width, half height, degrees)
  static const _herbs = [
    (86.0, 44.0, 15.0, 6.0, -20.0),
    (104.0, 40.0, 15.0, 6.0, 5.0),
    (121.0, 48.0, 14.0, 6.0, 30.0),
  ];
  static const _leaves = [
    (55.0, 128.0, 10.0, 5.0, 35.0),
    (70.0, 142.0, 10.0, 5.0, -25.0),
    (48.0, 114.0, 9.0, 4.5, 70.0),
  ];
  static const _pepper = [
    (124.0, 140.0, 2.0, 1.0, 0.0),
    (134.0, 128.0, 2.0, 1.0, 40.0),
    (116.0, 154.0, 2.0, 1.0, -30.0),
    (146.0, 138.0, 2.0, 1.0, 0.0),
  ];

  // (center x, center y, length, degrees). Every stick is 6 thick.
  static const _carrots = [
    (145.0, 65.0, 22.0, 25.0),
    (151.0, 81.0, 22.0, -10.0),
    (137.0, 53.0, 18.0, 55.0),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 200);

    for (final tomato in [..._tomatoes, _smallTomato]) {
      final (x, y, outer, inner) = tomato;
      canvas
        ..drawCircle(Offset(x, y), outer, _fill(AppFoodColors.tomatoSkin))
        ..drawCircle(Offset(x, y), inner, _fill(AppFoodColors.tomatoFlesh));
    }
    _paintOvals(canvas, _herbs, AppFoodColors.herb);
    _paintOvals(canvas, _leaves, AppFoodColors.darkLeaf);
    _paintOvals(canvas, _pepper, AppFoodColors.pepper);
    _paintCarrots(canvas);
    canvas
      ..drawCircle(const Offset(100, 100), 21, _fill(AppFoodColors.eggWhite))
      ..drawCircle(const Offset(102, 98), 9, _fill(AppFoodColors.yolk));
  }

  Paint _fill(Color color) => Paint()..color = color;

  void _paintOvals(
    Canvas canvas,
    List<(double, double, double, double, double)> ovals,
    Color color,
  ) {
    for (final (x, y, halfWidth, halfHeight, degrees) in ovals) {
      final shape = Rect.fromCenter(
        center: Offset.zero,
        width: halfWidth * 2,
        height: halfHeight * 2,
      );
      _rotatedAt(canvas, Offset(x, y), degrees, () {
        canvas.drawOval(shape, _fill(color));
      });
    }
  }

  void _paintCarrots(Canvas canvas) {
    for (final (x, y, length, degrees) in _carrots) {
      final stick = RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset.zero, width: length, height: 6),
        const Radius.circular(3),
      );
      _rotatedAt(canvas, Offset(x, y), degrees, () {
        canvas.drawRRect(stick, _fill(AppFoodColors.carrotStick));
      });
    }
  }

  // Moves the canvas to [center], turns it, draws, then puts it back.
  void _rotatedAt(
    Canvas canvas,
    Offset center,
    double degrees,
    VoidCallback draw,
  ) {
    canvas
      ..save()
      ..translate(center.dx, center.dy)
      ..rotate(degrees * math.pi / 180);
    draw();
    canvas.restore();
  }

  @override
  bool shouldRepaint(WelcomeToppingsPainter oldDelegate) => false;
}
