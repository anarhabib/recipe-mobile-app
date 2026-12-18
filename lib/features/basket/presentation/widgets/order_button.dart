import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';
import 'package:mise/features/basket/presentation/widgets/order_button_label.dart';
import 'package:mise/features/basket/presentation/widgets/order_knob.dart';

/// The ink order button. A tap stretches its white knob across the whole
/// button, then the knob shrinks back and [onOrdered] is called
/// (animation 36).
///
/// There is no market to wait for yet. Phase 7 keeps the knob stretched
/// until the market answers.
class OrderButton extends StatefulWidget {
  const new({
    required this.leftCount,
    required this.leftRose,
    required this.onOrdered,
    super.key,
  });

  final int leftCount;
  final bool leftRose;
  final VoidCallback onOrdered;

  @override
  State<OrderButton> createState() => _OrderButtonState();
}

class _OrderButtonState extends State<OrderButton> {
  var _isSending = false;
  var _isPressed = false;

  void _order() {
    if (_isSending) return;
    if (ReducedMotion.isOn(context)) return widget.onOrdered();

    setState(() => _isSending = true);
  }

  // Also called when the knob has shrunk back, which needs nothing.
  void _onStretched() {
    if (!_isSending) return;

    setState(() => _isSending = false);
    widget.onOrdered();
  }

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: _order,
      onPressedChanged: (isPressed) => setState(() => _isPressed = isPressed),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.inverseSurface,
          borderRadius: AppRadii.pill,
          boxShadow: AppShadows.darkButton,
        ),
        // The stretching knob overshoots a little; the pill cuts it off.
        child: ClipRRect(
          borderRadius: AppRadii.pill,
          child: LayoutBuilder(
            builder: (context, constraints) => Stack(
              children: [
                OrderButtonLabel(
                  leftCount: widget.leftCount,
                  leftRose: widget.leftRose,
                  isHidden: _isSending,
                ),
                Positioned(
                  top: BasketLayout.knobInset,
                  bottom: BasketLayout.knobInset,
                  right: BasketLayout.knobInset,
                  child: OrderKnob(
                    width: _isSending
                        ? constraints.maxWidth - 2 * BasketLayout.knobInset
                        : BasketLayout.knob,
                    isSending: _isSending,
                    isPressed: _isPressed,
                    onStretched: _onStretched,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
