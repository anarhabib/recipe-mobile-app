import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/blur_swap.dart';
import 'package:mise/core/widgets/draw_check.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/recipes/domain/entities/ingredient_icon.dart';
import 'package:mise/features/recipes/presentation/widgets/ingredient_tile.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// One ingredient: its icon, name, amount and a tick. Tapping the row
/// marks it as at home: it turns light olive, the name is struck through
/// and the tick draws itself (animation 15).
class IngredientRow extends StatelessWidget {
  const new({
    required this.name,
    required this.amount,
    required this.icon,
    required this.color,
    required this.have,
    required this.amountRose,
    required this.onTap,
    super.key,
  });

  final String name;

  /// With its unit, such as `400 q`.
  final String amount;
  final IngredientIcon icon;

  /// The tint behind the icon.
  final Color color;
  final bool have;

  /// Whether the amount last went up, so it swaps upward (animation 14).
  final bool amountRose;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final fill = have
        ? AppPalette.of(context).oliveLight
              .withValues(alpha: RecipeDetailLayout.rowHaveFill)
        : colors.surface.withValues(alpha: AppGlass.meshCardFill);
    return MergeSemantics(
      child: Pressable(
        onTap: onTap,
        toggled: have,
        pressedScale: RecipeDetailLayout.rowPressedScale,
        child: TweenAnimationBuilder<Color?>(
          tween: ColorTween(end: fill),
          duration: ReducedMotion.duration(context, AppDurations.rowFill),
          curve: AppCurves.smoothOut,
          builder: (context, shownFill, content) => GlassSurface(
            borderRadius: AppRadii.concentric(
              AppRadii.tileSmall,
              RecipeDetailLayout.rowInset,
            ),
            fill: shownFill,
            // See NutritionCard: no blur on the smooth gradient.
            blurred: false,
            child: content ?? const SizedBox.shrink(),
          ),
          child: _RowContent(
            name: name,
            amount: amount,
            icon: icon,
            color: color,
            have: have,
            amountRose: amountRose,
          ),
        ),
      ),
    );
  }
}

/// The icon, name, amount and tick inside a row.
class _RowContent extends StatelessWidget {
  const new({
    required this.name,
    required this.amount,
    required this.icon,
    required this.color,
    required this.have,
    required this.amountRose,
  });

  final String name;
  final String amount;
  final IngredientIcon icon;
  final Color color;
  final bool have;
  final bool amountRose;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    const shift = RecipeDetailLayout.numberShift;

    return Padding(
      padding: const .fromLTRB(
        RecipeDetailLayout.rowInset,
        RecipeDetailLayout.rowInset,
        RecipeDetailLayout.rowEndInset,
        RecipeDetailLayout.rowInset,
      ),
      child: Row(
        spacing: AppSpacing.gap12,
        children: [
          IngredientTile(icon: icon, color: color),
          Expanded(
            child: Text(
              name,
              style: AppTypography.label.copyWith(
                decoration: have ? .lineThrough : .none,
              ),
            ),
          ),
          BlurSwap(
            slideFrom: Offset(0, amountRose ? shift : -shift),
            child: Text(
              amount,
              key: ValueKey(amount),
              style: AppTypography.caption.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ),
          DrawCheck(
            checked: have,
            color: colors.primary,
            markColor: colors.onPrimary,
          ),
        ],
      ),
    );
  }
}
