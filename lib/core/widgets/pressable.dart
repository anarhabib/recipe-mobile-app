import 'package:flutter/widgets.dart';
import 'package:nush/core/motion/app_curves.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';

/// Makes [child] a button that shrinks a little while a finger is on it
/// and springs back softly (animation 29 in `docs/DESIGN.md`).
///
/// Screen readers hear a button. Give [semanticLabel] when [child] has no
/// text, such as an icon-only button.
class Pressable extends StatefulWidget {
  const new({
    required this.onTap,
    required this.child,
    this.pressedScale = 0.97,
    this.semanticLabel,
    this.toggled,
    this.onPressedChanged,
    super.key,
  });

  final VoidCallback onTap;
  final Widget child;

  /// How small [child] gets while pressed: 0.97, or 0.98 for rows and big
  /// cards.
  final double pressedScale;

  final String? semanticLabel;

  /// For a button that is on or off, such as a ticked ingredient. Screen
  /// readers say which. Null for a normal button.
  final bool? toggled;

  /// Told when a press starts and ends, for a [child] that moves with it.
  /// A finger that starts to scroll is not a press.
  final ValueChanged<bool>? onPressedChanged;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  var _isPressed = false;

  void _setPressed(bool isPressed) {
    if (_isPressed == isPressed) return;

    setState(() => _isPressed = isPressed);
    widget.onPressedChanged?.call(isPressed);
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      toggled: widget.toggled,
      label: widget.semanticLabel,
      child: GestureDetector(
        onTap: widget.onTap,
        onTapDown: (_) => _setPressed(true),
        onTapUp: (_) => _setPressed(false),
        onTapCancel: () => _setPressed(false),
        behavior: .opaque,
        child: AnimatedScale(
          scale: _isPressed ? widget.pressedScale : 1,
          duration: ReducedMotion.duration(
            context,
            _isPressed ? AppDurations.press : AppDurations.pressRelease,
          ),
          curve: _isPressed ? AppCurves.smoothOut : AppCurves.tapSpring,
          child: widget.child,
        ),
      ),
    );
  }
}
