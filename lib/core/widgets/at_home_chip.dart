import 'package:material_ui/material_ui.dart';
import 'package:nush/core/motion/app_curves.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/at_home_chip_icon.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/recipes/domain/entities/ingredient_icon.dart';

/// One ingredient to tap. At home it turns light olive, like a ticked row
/// on Recipe detail, and a check mark draws itself over the icon (15).
class AtHomeChip extends StatelessWidget {
  const new({
    required this.name,
    required this.icon,
    required this.color,
    required this.isAtHome,
    required this.onTap,
    super.key,
  });

  final String name;
  final IngredientIcon icon;

  /// The tint behind the icon.
  final Color color;
  final bool isAtHome;
  final VoidCallback onTap;

  /// How strong the light olive of an ingredient at home is.
  static const _atHomeFill = 0.35;

  @override
  Widget build(BuildContext context) {
    final fill = isAtHome
        ? AppPalette.of(context).oliveLight.withValues(alpha: _atHomeFill)
        : Theme.of(context).colorScheme.surface
              .withValues(alpha: AppGlass.meshCardFill);

    return MergeSemantics(
      child: Pressable(
        onTap: onTap,
        toggled: isAtHome,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: TweenAnimationBuilder<Color?>(
              tween: ColorTween(end: fill),
              duration: ReducedMotion.duration(context, AppDurations.rowFill),
              curve: AppCurves.smoothOut,
              builder: (context, shownFill, content) => GlassSurface(
                borderRadius: AppRadii.pill,
                fill: shownFill,
                blurred: false,
                child: content ?? const SizedBox.shrink(),
              ),
              child: _Content(
                name: name,
                icon: AtHomeChipIcon(
                  icon: icon,
                  color: color,
                  checked: isAtHome,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const new({required this.name, required this.icon});

  final String name;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    // 4 px of padding and the 1 px glass line, the same on three sides.
    const inset = 4 + AppGlass.lineWidth;

    return Padding(
      padding: const .fromLTRB(inset, inset, AppSpacing.gap16, inset),
      child: Row(
        mainAxisSize: .min,
        spacing: AppSpacing.gap8,
        children: [
          icon,
          // A very long name wraps instead of leaving the screen.
          Flexible(child: Text(name, style: AppTypography.label)),
        ],
      ),
    );
  }
}
