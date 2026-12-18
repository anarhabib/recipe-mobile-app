import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/delayed_curve.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_glass.dart';

/// A soft highlight that sweeps once across a glass card when it appears
/// (animation 23 in `docs/DESIGN.md`). Lay it over the card's content.
class GlassGlint extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    if (ReducedMotion.isOn(context)) return const SizedBox.shrink();

    return IgnorePointer(
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: AppDurations.glintDelay + AppDurations.glint,
        curve: delayedCurve(
          delay: AppDurations.glintDelay,
          duration: AppDurations.glint,
          curve: AppCurves.glint,
        ),
        builder: (context, progress, _) =>
            CustomPaint(painter: _GlintPainter(progress)),
      ),
    );
  }
}

class _GlintPainter extends CustomPainter {
  const new(this.progress);

  final double progress;

  static const _band = 90.0;
  static const _opacity = 0.55;

  /// How much the band leans, as the tangent of 18 degrees.
  static const _lean = -0.325;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0 || progress >= 1) return;

    // Leaning moves the band's top and bottom sideways, so it starts and
    // ends that much further out.
    final reach = _band - _lean * size.height;
    final left = lerpDouble(-reach, size.width + reach, progress) ?? 0;
    final band = Rect.fromLTWH(0, 0, _band, size.height);
    final light = AppGlass.edge.withValues(alpha: _opacity);
    final clear = AppGlass.edge.withValues(alpha: 0);

    canvas
      ..save()
      ..clipRect(Offset.zero & size)
      ..translate(left, 0)
      ..skew(_lean, 0)
      ..drawRect(
        band,
        Paint()
          ..shader = LinearGradient(colors: [clear, light, clear])
              .createShader(band),
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_GlintPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
