import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/widgets/progress_ring.dart';
import 'package:mise/features/cooking/domain/step_timer.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_layout.dart';

/// The big ring around the clock. It fills at a steady speed, second by
/// second, and turns saffron when the time is up (animation 26).
class TimerRing extends StatelessWidget {
  const new({required this.timer, super.key});

  final StepTimer timer;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);

    return CustomPaint(
      painter: _DashedTrackPainter(
        color: palette.darkSurface,
        dashColor: palette.darkTrack,
      ),
      child: ProgressRing(
        value: timer.progress,
        size: CookLayout.ringSize,
        strokeWidth: CookLayout.ringWidth,
        color: timer.isDone ? palette.saffron : palette.oliveLight,
        // The dashed track is painted behind it.
        trackColor: palette.darkSurface.withValues(alpha: 0),
        duration: AppDurations.timerTick,
        curve: AppCurves.linear,
      ),
    );
  }
}

/// The empty ring, with fine dashes along its middle like a kitchen timer.
class _DashedTrackPainter extends CustomPainter {
  const new({required this.color, required this.dashColor});

  final Color color;
  final Color dashColor;

  @override
  void paint(Canvas canvas, Size size) {
    final ring = (Offset.zero & size).deflate(CookLayout.ringWidth / 2);
    final radius = ring.width / 2;
    final stroke = Paint()..style = .stroke;

    canvas.drawOval(
      ring,
      stroke
        ..strokeWidth = CookLayout.ringWidth
        ..color = color,
    );

    // A length along the ring divided by the radius is an angle.
    const spacing = CookLayout.dashLength + CookLayout.dashGap;
    final count = (2 * math.pi * radius / spacing).round();
    final dashes = Path();
    for (var index = 0; index < count; index++) {
      dashes.addArc(
        ring,
        2 * math.pi * index / count,
        CookLayout.dashLength / radius,
      );
    }

    canvas.drawPath(
      dashes,
      stroke
        ..strokeWidth = CookLayout.dashWidth
        ..color = dashColor,
    );
  }

  @override
  bool shouldRepaint(_DashedTrackPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.dashColor != dashColor;
  }
}
