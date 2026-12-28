import 'package:material_ui/material_ui.dart';
import 'package:nush/features/nutrition/presentation/widgets/photo_meal_layout.dart';

/// A line around a rounded box: dashed, or solid once the box is chosen.
class DashedBorderPainter extends CustomPainter {
  const new({
    required this.color,
    required this.borderRadius,
    required this.isSolid,
  });

  final Color color;
  final BorderRadius borderRadius;
  final bool isSolid;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = .stroke
      ..strokeWidth = isSolid ? PhotoMealLayout.chosenLine : 1.5;
    final outline = Path()..addRRect(borderRadius.toRRect(Offset.zero & size));
    if (isSolid) return canvas.drawPath(outline, paint);

    const step = PhotoMealLayout.dash + PhotoMealLayout.dashGap;
    for (final metric in outline.computeMetrics()) {
      for (var at = 0.0; at < metric.length; at += step) {
        canvas.drawPath(
          metric.extractPath(at, at + PhotoMealLayout.dash),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(DashedBorderPainter oldDelegate) {
    return color != oldDelegate.color || isSolid != oldDelegate.isSolid;
  }
}
