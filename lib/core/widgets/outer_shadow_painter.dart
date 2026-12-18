import 'package:flutter/rendering.dart';

/// Paints [shadows] around a rounded shape, but never under it.
///
/// A normal `BoxShadow` is also drawn under the box. Under see-through glass
/// it would show as a gray smudge, so the shape's own area is cut out first.
class OuterShadowPainter extends CustomPainter {
  const new({required this.borderRadius, required this.shadows});

  final BorderRadius borderRadius;
  final List<BoxShadow> shadows;

  @override
  void paint(Canvas canvas, Size size) {
    final shape = borderRadius.toRRect(Offset.zero & size).scaleRadii();

    for (final shadow in shadows) {
      final reach = shadow.blurRadius * 2 + shadow.offset.distance;
      final outside = Path.combine(
        PathOperation.difference,
        Path()..addRect(shape.outerRect.inflate(reach)),
        Path()..addRRect(shape),
      );

      canvas
        ..save()
        ..clipPath(outside)
        ..drawRRect(
          shape.shift(shadow.offset).inflate(shadow.spreadRadius),
          shadow.toPaint(),
        )
        ..restore();
    }
  }

  @override
  bool shouldRepaint(OuterShadowPainter oldDelegate) {
    return oldDelegate.borderRadius != borderRadius ||
        oldDelegate.shadows != shadows;
  }
}
