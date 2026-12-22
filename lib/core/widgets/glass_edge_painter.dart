import 'package:flutter/rendering.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_glass.dart';

/// Draws the edges of a `GlassSurface`: a thin light border, a bright line
/// along the top inside edge and, on tinted glass, a faint dark line along
/// the bottom. On [dark] glass the light lines are fainter. Together they
/// make the surface look like a sheet of glass.
class GlassEdgePainter extends CustomPainter {
  const new({
    required this.borderRadius,
    required this.tinted,
    this.dark = false,
    this.plainBorder = AppGlass.plainBorder,
    this.plainHighlight = AppGlass.plainHighlight,
  });

  final BorderRadius borderRadius;
  final bool tinted;
  final bool dark;

  /// The edge of plain glass, which is fainter in dark mode.
  final double plainBorder;
  final double plainHighlight;

  @override
  void paint(Canvas canvas, Size size) {
    final shape = borderRadius.toRRect(Offset.zero & size).scaleRadii();
    final (highlight, border) = switch ((dark, tinted)) {
      (true, _) => (AppGlass.darkHighlight, AppGlass.darkBorder),
      (_, true) => (AppGlass.tintedHighlight, AppGlass.tintedBorder),
      _ => (plainHighlight, plainBorder),
    };

    // A CSS "inset 0 1px 0" line: the part of the shape that is not covered
    // by the same shape moved down by one pixel.
    _paintInsetLine(
      canvas,
      shape,
      AppGlass.lineWidth,
      highlight,
      AppGlass.edge,
    );
    if (tinted) {
      _paintInsetLine(
        canvas,
        shape,
        -AppGlass.lineWidth,
        AppGlass.tintedBottomLine,
        AppColors.ink,
      );
    }

    final borderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = AppGlass.lineWidth
      ..color = AppGlass.edge.withValues(alpha: border);
    canvas.drawRRect(shape.deflate(AppGlass.lineWidth / 2), borderPaint);
  }

  void _paintInsetLine(
    Canvas canvas,
    RRect shape,
    double shift,
    double opacity,
    Color color,
  ) {
    final line = Path.combine(
      PathOperation.difference,
      Path()..addRRect(shape),
      Path()..addRRect(shape.shift(Offset(0, shift))),
    );
    canvas.drawPath(line, Paint()..color = color.withValues(alpha: opacity));
  }

  @override
  bool shouldRepaint(GlassEdgePainter oldDelegate) {
    return oldDelegate.borderRadius != borderRadius ||
        oldDelegate.tinted != tinted ||
        oldDelegate.dark != dark ||
        oldDelegate.plainBorder != plainBorder ||
        oldDelegate.plainHighlight != plainHighlight;
  }
}
