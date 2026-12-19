import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// One pill in a row of choices: light glass, or ink when it is picked
/// (animation 6). [child] inherits the matching text color.
///
/// It is drawn [height] tall inside a 48 px tap area. The glass doesn't
/// blur: behind it is only the smooth mesh gradient, where blur can't be
/// seen.
class ChoicePill extends StatelessWidget {
  const new({
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.height,
    required this.padding,
    required this.textStyle,
    required this.child,
    this.isExpanded,
    super.key,
  });

  /// What a screen reader says.
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final double height;
  final EdgeInsets padding;
  final TextStyle textStyle;
  final Widget child;

  /// For a pill that opens more choices: whether they are open. Null for a
  /// plain choice.
  final bool? isExpanded;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final duration = ReducedMotion.duration(context, AppDurations.chipSelect);

    return Semantics(
      button: true,
      selected: isSelected,
      expanded: isExpanded,
      label: label,
      onTap: onTap,
      excludeSemantics: true,
      child: Pressable(
        onTap: onTap,
        pressedScale: DiscoverLayout.chipPressScale,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: AnimatedContainer(
              duration: duration,
              curve: AppCurves.smoothOut,
              constraints: BoxConstraints(minHeight: height),
              padding: padding,
              decoration: _decoration(context),
              child: AnimatedDefaultTextStyle(
                duration: duration,
                curve: AppCurves.smoothOut,
                style: textStyle.copyWith(
                  color: isSelected
                      ? colors.onInverseSurface
                      : colors.onSurface,
                ),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }

  BoxDecoration _decoration(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final glassFill = MediaQuery.highContrastOf(context)
        ? AppGlass.solidFill
        : AppGlass.meshCardFill;

    return BoxDecoration(
      color: isSelected
          ? colors.inverseSurface
          : colors.surface.withValues(alpha: glassFill),
      borderRadius: AppRadii.pill,
      border: Border.all(
        color: isSelected
            ? colors.inverseSurface
            : AppGlass.edge.withValues(alpha: DiscoverLayout.chipBorderAlpha),
      ),
    );
  }
}
