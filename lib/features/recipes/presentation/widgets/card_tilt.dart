import 'package:flutter/widgets.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// Tilts [child] in 3D toward the finger while it touches, and springs back
/// when the finger lifts (animation 8).
///
/// It listens to raw pointer events instead of drags, so the screen can
/// still scroll when a drag starts on the card.
class CardTilt extends StatefulWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  State<CardTilt> createState() => _CardTiltState();
}

class _CardTiltState extends State<CardTilt> {
  /// Turn around the vertical axis (dx) and the horizontal axis (dy), in
  /// radians.
  Offset _tilt = Offset.zero;

  void _follow(PointerEvent event) {
    final size = context.size;
    if (size == null || size.isEmpty) return;

    // -0.5 at the left or top edge, 0.5 at the right or bottom edge.
    final across = (event.localPosition.dx / size.width - 0.5).clamp(-0.5, 0.5);
    final down = (event.localPosition.dy / size.height - 0.5).clamp(-0.5, 0.5);

    setState(() {
      _tilt = Offset(
        across * 2 * DiscoverLayout.tiltMaxY,
        -down * 2 * DiscoverLayout.tiltMaxX,
      );
    });
  }

  void _release(PointerEvent event) {
    setState(() => _tilt = Offset.zero);
  }

  @override
  Widget build(BuildContext context) {
    if (ReducedMotion.isOn(context)) return widget.child;

    return Listener(
      onPointerDown: _follow,
      onPointerMove: _follow,
      onPointerUp: _release,
      onPointerCancel: _release,
      child: TweenAnimationBuilder<Offset>(
        tween: Tween(end: _tilt),
        duration: AppDurations.cardTilt,
        curve: AppCurves.smoothOut,
        builder: (context, tilt, card) => Transform(
          alignment: .center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, DiscoverLayout.perspective)
            ..rotateX(tilt.dy)
            ..rotateY(tilt.dx),
          child: card,
        ),
        child: widget.child,
      ),
    );
  }
}
