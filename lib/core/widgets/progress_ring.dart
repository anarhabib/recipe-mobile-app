import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/reduced_motion.dart';

/// A ring that fills clockwise from the top to [value], between 0 and 1
/// (animations 13, 19 and 26 in `docs/DESIGN.md`).
///
/// It fills from empty when it first appears, and moves from the old value
/// to the new one when [value] changes. The ring is a drawing: put the
/// number it shows in text next to it.
class ProgressRing extends StatelessWidget {
  const new({
    required this.value,
    required this.size,
    required this.strokeWidth,
    required this.color,
    required this.trackColor,
    this.duration = Duration.zero,
    this.delay = Duration.zero,
    this.curve = AppCurves.smoothOut,
    super.key,
  });

  final double value;
  final double size;
  final double strokeWidth;
  final Color color;
  final Color trackColor;
  final Duration duration;

  /// A wait before the ring starts to fill.
  final Duration delay;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    final total = ReducedMotion.duration(context, delay + duration);
    // The delay is the first part of one longer animation, so no timer is
    // needed.
    final delayShare = total == Duration.zero
        ? 0.0
        : delay.inMicroseconds / total.inMicroseconds;

    return ExcludeSemantics(
      child: RepaintBoundary(
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: value),
          duration: total,
          curve: Interval(delayShare, 1, curve: curve),
          builder: (context, progress, _) => CustomPaint(
            size: Size.square(size),
            painter: _RingPainter(
              progress: progress,
              strokeWidth: strokeWidth,
              color: color,
              trackColor: trackColor,
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const new({
    required this.progress,
    required this.strokeWidth,
    required this.color,
    required this.trackColor,
  });

  final double progress;
  final double strokeWidth;
  final Color color;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    final ring = Rect.fromLTWH(
      0,
      0,
      size.width,
      size.height,
    ).deflate(strokeWidth / 2);
    final stroke = Paint()
      ..style = .stroke
      ..strokeWidth = strokeWidth;

    canvas.drawOval(ring, stroke..color = trackColor);

    // Springy curves go a little past the end, but never past a full ring.
    final sweep = progress.clamp(0.0, 1.0) * 2 * math.pi;
    if (sweep <= 0) return;

    canvas.drawArc(
      ring,
      -math.pi / 2,
      sweep,
      false,
      stroke
        ..color = color
        ..strokeCap = .round,
    );
  }

  @override
  bool shouldRepaint(_RingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.color != color ||
        oldDelegate.trackColor != trackColor;
  }
}
