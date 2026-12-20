import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_shadows.dart';

/// An on/off switch whose thumb glides to the other side (animation 22 in
/// `docs/DESIGN.md`).
///
/// It is a drawing: the row around it takes the tap and tells screen
/// readers whether it is on.
class GlideSwitch extends StatelessWidget {
  const new({required this.isOn, super.key});

  final bool isOn;

  static const _width = 56.0;
  static const _height = 32.0;
  static const _thumb = 24.0;
  static const double _inset = (_height - _thumb) / 2;
  static const _offFill = 0.18;
  static const _borderWidth = 1.5;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final duration = ReducedMotion.duration(context, AppDurations.switchGlide);

    return AnimatedContainer(
      duration: duration,
      curve: AppCurves.smoothOut,
      width: _width,
      height: _height,
      padding: const .all(_inset),
      decoration: BoxDecoration(
        color: isOn
            ? colors.primary
            : colors.onSurface.withValues(alpha: _offFill),
        borderRadius: AppRadii.pill,
      ),
      // The pale track alone is hard to see, so it gets a darker outline.
      foregroundDecoration: BoxDecoration(
        borderRadius: AppRadii.pill,
        border: Border.all(
          color: isOn ? colors.primary : colors.onSurfaceVariant,
          width: _borderWidth,
        ),
      ),
      child: AnimatedAlign(
        duration: duration,
        curve: AppCurves.softSpring,
        alignment: isOn ? .centerRight : .centerLeft,
        child: const DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.paper,
            shape: .circle,
            boxShadow: AppShadows.small,
          ),
          child: SizedBox.square(dimension: _thumb),
        ),
      ),
    );
  }
}
