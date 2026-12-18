import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_mesh.dart';

/// The shared mesh gradient (`docs/DESIGN.md` §0): saffron at the top
/// right, sage in the middle left and peach at the bottom right, each
/// fading out on `AppMesh.base`. Light glass cards go on top of it.
class MeshBackground extends StatelessWidget {
  const new({this.child, super.key});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: const _MeshPainter(),
      child: child ?? const SizedBox.expand(),
    );
  }
}

/// One glow: an ellipse centered at `center` (0 to 1 across the box), with
/// radii given as shares of the box's width and height, like CSS
/// `radial-gradient(120% 60% at 100% 0%, …)`.
typedef _Glow = ({
  Offset center,
  double radiusX,
  double radiusY,
  Color color,
  double fade,
});

class _MeshPainter extends CustomPainter {
  const new();

  static const List<_Glow> _glows = [
    (
      center: Offset(1, 0),
      radiusX: 1.2,
      radiusY: 0.6,
      color: AppMesh.saffron,
      fade: AppMesh.fade,
    ),
    (
      center: Offset(0, 0.45),
      radiusX: 0.9,
      radiusY: 0.5,
      color: AppMesh.sage,
      fade: AppMesh.sageFade,
    ),
    (
      center: Offset(1, 1),
      radiusX: 1.1,
      radiusY: 0.55,
      color: AppMesh.peach,
      fade: AppMesh.fade,
    ),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..clipRect(Offset.zero & size)
      ..drawColor(AppMesh.base, BlendMode.src);

    for (final glow in _glows) {
      _paintGlow(canvas, size, glow);
    }
  }

  // A unit circle, stretched into the glow's ellipse.
  void _paintGlow(Canvas canvas, Size size, _Glow glow) {
    const unit = Rect.fromLTRB(-1, -1, 1, 1);
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [glow.color, glow.color.withValues(alpha: 0)],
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
  bool shouldRepaint(_MeshPainter oldDelegate) => false;
}
