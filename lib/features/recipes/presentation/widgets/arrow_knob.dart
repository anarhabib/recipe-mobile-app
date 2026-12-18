import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// The white circle with an ↗ arrow on a photo card. When the card is
/// pressed, the arrow flies out to the top right and comes back in from the
/// bottom left, once (animation 35).
class ArrowKnob extends StatefulWidget {
  const new({required this.isPressed, super.key});

  final bool isPressed;

  @override
  State<ArrowKnob> createState() => _ArrowKnobState();
}

class _ArrowKnobState extends State<ArrowKnob>
    with SingleTickerProviderStateMixin {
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
  void didUpdateWidget(ArrowKnob oldWidget) {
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
    final colors = Theme.of(context).colorScheme;

    return ClipOval(
      child: Container(
        width: DiscoverLayout.knobSize,
        height: DiscoverLayout.knobSize,
        color: colors.surface,
        alignment: .center,
        child: AnimatedBuilder(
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
          child: Icon(
            Icons.north_east,
            size: DiscoverLayout.knobArrow,
            color: colors.onSurface,
          ),
        ),
      ),
    );
  }

  /// How far the arrow is toward the top right, and how visible it is: it
  /// leaves in the first half and returns in the second.
  static ({double shift, double opacity}) _arrowAt(double progress) {
    if (progress < 0.5) {
      final gone = AppCurves.smoothOut.transform(progress * 2);

      return (shift: DiscoverLayout.arrowShift * gone, opacity: 1 - gone);
    }

    final back = AppCurves.smoothOut.transform(progress * 2 - 1);

    return (shift: -DiscoverLayout.arrowShift * (1 - back), opacity: back);
  }
}
