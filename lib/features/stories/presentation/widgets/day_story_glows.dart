import 'package:flutter/widgets.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/features/stories/presentation/widgets/story_layout.dart';

/// The two faint glows on the dark "today's result" card: olive at the top
/// right and saffron at the bottom left.
class DayStoryGlows extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomPaint(painter: _GlowsPainter());
  }
}

class _GlowsPainter extends CustomPainter {
  const new();

  // How far the glows reach, as shares of the card's width and height.
  static const _oliveReach = Size(0.9, 0.45);
  static const _saffronReach = Size(0.8, 0.4);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.clipRect(Offset.zero & size);

    _glow(
      canvas,
      center: Offset(size.width, 0),
      reach: Size(
        size.width * _oliveReach.width,
        size.height * _oliveReach.height,
      ),
      color: AppColors.oliveLight.withValues(alpha: StoryLayout.oliveGlow),
    );
    _glow(
      canvas,
      center: Offset(0, size.height),
      reach: Size(
        size.width * _saffronReach.width,
        size.height * _saffronReach.height,
      ),
      color: AppColors.saffron.withValues(alpha: StoryLayout.saffronGlow),
    );
  }

  // A unit circle, stretched into an ellipse.
  void _glow(
    Canvas canvas, {
    required Offset center,
    required Size reach,
    required Color color,
  }) {
    const unit = Rect.fromLTRB(-1, -1, 1, 1);
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [color, color.withValues(alpha: 0)],
        stops: const [0, StoryLayout.glowFade],
      ).createShader(unit);

    canvas
      ..save()
      ..translate(center.dx, center.dy)
      ..scale(reach.width, reach.height)
      ..drawRect(unit, paint)
      ..restore();
  }

  @override
  bool shouldRepaint(_GlowsPainter oldDelegate) => false;
}
