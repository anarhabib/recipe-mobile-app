import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_shadows.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/core/widgets/pressable.dart';

/// The − or + of an `AmountStepper`: a 36 px circle in a 48 px tap area.
/// Faded when it can't go further.
class StepButton extends StatelessWidget {
  const new({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.fill,
    required this.iconColor,
    this.tinted = false,
    super.key,
  });

  final IconData icon;
  final String label;

  /// Null when it can't go further.
  final VoidCallback? onTap;
  final Color fill;
  final Color iconColor;
  final bool tinted;

  static const _circle = 36.0;
  static const _iconSize = 18.0;
  static const _pressedScale = 0.97;
  static const _disabledAlpha = 0.4;

  @override
  Widget build(BuildContext context) {
    final isEnabled = onTap != null;

    return Pressable(
      onTap: onTap ?? () {},
      semanticLabel: label,
      pressedScale: isEnabled ? _pressedScale : 1,
      child: Opacity(
        opacity: isEnabled ? 1 : _disabledAlpha,
        child: SizedBox.square(
          dimension: AppSpacing.tapTarget,
          child: Center(
            child: GlassSurface(
              borderRadius: AppRadii.pill,
              fill: fill,
              tinted: tinted,
              blurred: false,
              shadows: tinted ? AppShadows.glassTinted : const [],
              child: SizedBox.square(
                dimension: _circle,
                child: Icon(icon, size: _iconSize, color: iconColor),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
