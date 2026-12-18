import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Icons;
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';

/// An ↗ arrow. When [isPressed] turns on, it flies out to the top right and
/// comes back in from the bottom left, once (animation 35). Put it in a
/// shape that clips, such as a [ClipOval].
class LoopingArrow extends StatefulWidget {
  const new({
    required this.isPressed,
    required this.size,
    required this.color,
    super.key,
  });

  final bool isPressed;
  final double size;
  final Color color;

  @override
  State<LoopingArrow> createState() => _LoopingArrowState();
}

class _LoopingArrowState extends State<LoopingArrow>
    with SingleTickerProviderStateMixin {
  /// How far the arrow flies, in pixels.
  static const _flight = 14.0;

  // Starts finished, with the arrow at rest.
  late final AnimationController _loop;

  @override
  void initState() {
    super.initState();
    _loop = AnimationController(
      vsync: this,
      duration: AppDurations.arrowLoop,
      value: 1,
    );
  }

  @override
  void didUpdateWidget(LoopingArrow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.isPressed || oldWidget.isPressed) return;
    if (ReducedMotion.isOn(context)) return;

    _loop.forward(from: 0);
  }

  @override
  void dispose() {
    _loop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _loop,
      builder: (context, arrow) {
        final (:shift, :opacity) = _arrowAt(_loop.value);

        return Opacity(
          opacity: opacity,
          child: Transform.translate(
            offset: Offset(shift, -shift),
            child: arrow,
          ),
        );
      },
      child: Icon(Icons.north_east, size: widget.size, color: widget.color),
    );
  }

  /// How far the arrow is toward the top right, and how visible it is: it
  /// leaves in the first half and returns in the second.
  static ({double shift, double opacity}) _arrowAt(double progress) {
    if (progress < 0.5) {
      final gone = AppCurves.smoothOut.transform(progress * 2);

      return (shift: _flight * gone, opacity: 1 - gone);
    }

    final back = AppCurves.smoothOut.transform(progress * 2 - 1);

    return (shift: -_flight * (1 - back), opacity: back);
  }
}
