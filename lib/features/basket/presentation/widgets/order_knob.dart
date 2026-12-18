import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/widgets/looping_arrow.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';
import 'package:mise/features/basket/presentation/widgets/order_spinner.dart';

/// The white knob on the order button: an arrow, or a spinner while
/// [isSending]. A new [width] stretches it with a spring.
class OrderKnob extends StatelessWidget {
  const new({
    required this.width,
    required this.isSending,
    required this.isPressed,
    required this.onStretched,
    super.key,
  });

  final double width;
  final bool isSending;
  final bool isPressed;

  /// Called when the knob reached its [width].
  final VoidCallback onStretched;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return AnimatedContainer(
      duration: ReducedMotion.duration(context, AppDurations.orderMorph),
      curve: AppCurves.softSpring,
      onEnd: onStretched,
      width: width,
      alignment: .center,
      clipBehavior: .antiAlias,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: AppRadii.pill,
      ),
      child: isSending
          ? OrderSpinner(color: colors.onSurface)
          : LoopingArrow(
              isPressed: isPressed,
              size: BasketLayout.knobArrow,
              color: colors.onSurface,
            ),
    );
  }
}
