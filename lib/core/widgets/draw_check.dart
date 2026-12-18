import 'package:flutter/widgets.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';

/// A round tick box. When [checked] turns on, the circle fills and the
/// check mark draws itself along its path (animation 15 in
/// `docs/DESIGN.md`). It is a drawing: the button around it tells screen
/// readers whether it is on.
class DrawCheck extends StatelessWidget {
  const new({
    required this.checked,
    required this.color,
    required this.markColor,
    this.size = 24,
    super.key,
  });

  final bool checked;

  /// The circle's outline and fill.
  final Color color;

  /// The check mark, drawn on the filled circle.
  final Color markColor;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: checked ? 1 : 0),
        duration: ReducedMotion.duration(context, AppDurations.checkDraw),
        curve: AppCurves.smoothOut,
        builder: (context, progress, _) => CustomPaint(
          size: Size.square(size),
          painter: _CheckPainter(
            progress: progress,
            color: color,
            markColor: markColor,
          ),
        ),
      ),
    );
  }
}

class _CheckPainter extends CustomPainter {
  const new({
    required this.progress,
    required this.color,
    required this.markColor,
  });

  final double progress;
  final Color color;
  final Color markColor;

  // Sizes in a 24 × 24 box, from the HTML's SVG, scaled to the real size.
  static const _box = 24.0;
  static const _radius = 10.5;
  static const _ringWidth = 2.0;
  static const _markWidth = 2.6;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / _box;
    canvas.scale(scale);

    const center = Offset(_box / 2, _box / 2);
    final amount = progress.clamp(0.0, 1.0);

    canvas
      ..drawCircle(
        center,
        _radius,
        Paint()..color = color.withValues(alpha: color.a * amount),
      )
      ..drawCircle(
        center,
        _radius,
        Paint()
          ..style = .stroke
          ..strokeWidth = _ringWidth
          ..color = color,
      );
    if (amount <= 0) return;

    _paintMark(canvas, amount);
  }

  /// The check mark, drawn from its start for [amount] of its length.
  void _paintMark(Canvas canvas, double amount) {
    final mark = Path()
      ..moveTo(7, 12.5)
      ..lineTo(10.2, 15.7)
      ..lineTo(17, 9);

    // Only the first part of the path, as long as the progress says.
    final drawn = Path();
    for (final metric in mark.computeMetrics()) {
      drawn.addPath(metric.extractPath(0, metric.length * amount), .zero);
    }

    canvas.drawPath(
      drawn,
      Paint()
        ..style = .stroke
        ..strokeWidth = _markWidth
        ..strokeCap = .round
        ..strokeJoin = .round
        ..color = markColor,
    );
  }

  @override
  bool shouldRepaint(_CheckPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.color != color ||
        oldDelegate.markColor != markColor;
  }
}
