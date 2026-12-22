import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_mesh.dart';
import 'package:mise/core/theme/app_palette.dart';

/// The shared mesh gradient (`docs/DESIGN.md` §0): saffron at the top
/// right, sage in the middle left and peach at the bottom right, each
/// fading out on [base]. Glass cards go on top of it.
///
/// Without [base], the theme's calm color is used, and in dark mode the
/// glows are much fainter. With a [base], such as olive, the glows keep
/// their full strength.
///
/// [glows] replaces the three colors, in that order, such as with a dish's
/// own. Fewer than three are repeated.
class MeshBackground extends StatelessWidget {
  const new({this.child, this.base, this.glows = AppMesh.glows, super.key});

  final Widget? child;
  final Color? base;
  final List<Color> glows;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final strength = base == null ? palette.glowStrength : 1.0;
    final shown = [
      for (final glow in glows) glow.withValues(alpha: glow.a * strength),
    ];

    return CustomPaint(
      painter: _MeshPainter(base: base ?? palette.meshBase, colors: shown),
      child: child ?? const SizedBox.expand(),
    );
  }
}

/// One glow: an ellipse centered at `center` (0 to 1 across the box), with
/// radii given as shares of the box's width and height, like CSS
/// `radial-gradient(120% 60% at 100% 0%, …)`.
typedef _Glow = ({Offset center, double radiusX, double radiusY, double fade});

class _MeshPainter extends CustomPainter {
  const new({required this.base, required this.colors});

  final Color base;
  final List<Color> colors;

  static const List<_Glow> _glows = [
    (center: Offset(1, 0), radiusX: 1.2, radiusY: 0.6, fade: AppMesh.fade),
    (
      center: Offset(0, 0.45),
      radiusX: 0.9,
      radiusY: 0.5,
      fade: AppMesh.sageFade,
    ),
    (center: Offset(1, 1), radiusX: 1.1, radiusY: 0.55, fade: AppMesh.fade),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..clipRect(Offset.zero & size)
      ..drawColor(base, BlendMode.src);

    for (final (index, glow) in _glows.indexed) {
      _paintGlow(canvas, size, glow, colors[index % colors.length]);
    }
  }

  // A unit circle, stretched into the glow's ellipse.
  void _paintGlow(Canvas canvas, Size size, _Glow glow, Color color) {
    const unit = Rect.fromLTRB(-1, -1, 1, 1);
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [color, color.withValues(alpha: 0)],
        stops: [0, glow.fade],
      ).createShader(unit);

    canvas
      ..save()
      ..translate(glow.center.dx * size.width, glow.center.dy * size.height)
      ..scale(glow.radiusX * size.width, glow.radiusY * size.height)
      ..drawRect(unit, paint)
      ..restore();
  }

  @override
  bool shouldRepaint(_MeshPainter oldDelegate) {
    return oldDelegate.base != base || !listEquals(oldDelegate.colors, colors);
  }
}
