import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/blur_swap.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// − servings + in a glass pill. The number blurs in from below when it
/// goes up and from above when it goes down (animation 14).
class ServingsStepper extends StatelessWidget {
  const new({
    required this.servings,
    required this.rose,
    required this.canAdd,
    required this.canRemove,
    required this.onAdd,
    required this.onRemove,
    super.key,
  });

  final int servings;

  /// Whether the last change went up.
  final bool rose;
  final bool canAdd;
  final bool canRemove;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    return GlassSurface(
      borderRadius: AppRadii.pill,
      fill: colors.surface.withValues(alpha: AppGlass.meshCardFill),
      // See NutritionCard: no blur on the smooth gradient.
      blurred: false,
      child: Row(
        mainAxisSize: .min,
        children: [
          _StepButton(
            icon: Icons.remove_rounded,
            label: texts.recipeServingsLess,
            enabled: canRemove,
            onTap: onRemove,
            fill: Theme.of(context).scaffoldBackgroundColor,
            iconColor: colors.onSurface,
          ),
          _Count(servings: servings, rose: rose),
          _StepButton(
            icon: Icons.add_rounded,
            label: texts.recipeServingsMore,
            enabled: canAdd,
            onTap: onAdd,
            fill: colors.inverseSurface.withValues(
              alpha: RecipeDetailLayout.stepPlusFill,
            ),
            iconColor: colors.onInverseSurface,
            tinted: true,
          ),
        ],
      ),
    );
  }
}

/// The number of servings, which blur-swaps up or down, over its word.
class _Count extends StatelessWidget {
  const new({required this.servings, required this.rose});

  final int servings;
  final bool rose;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    const shift = RecipeDetailLayout.numberShift;

    return ConstrainedBox(
      constraints: const BoxConstraints(
        minWidth: RecipeDetailLayout.stepCountWidth,
      ),
      child: MergeSemantics(
        child: Column(
          mainAxisSize: .min,
          children: [
            BlurSwap(
              slideFrom: Offset(0, rose ? shift : -shift),
              child: Text(
                '$servings',
                key: ValueKey(servings),
                style: AppTypography.titleSmall,
              ),
            ),
            Text(
              texts.recipeServingsUnit(servings),
              style: AppTypography.micro.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A 36 px circle in a 48 px tap area. Faded when it can't go further.
class _StepButton extends StatelessWidget {
  const new({
    required this.icon,
    required this.label,
    required this.enabled,
    required this.onTap,
    required this.fill,
    required this.iconColor,
    this.tinted = false,
  });

  final IconData icon;
  final String label;
  final bool enabled;
  final VoidCallback onTap;
  final Color fill;
  final Color iconColor;
  final bool tinted;

  @override
  Widget build(BuildContext context) {
    final circle = Icon(
      icon,
      size: RecipeDetailLayout.stepIcon,
      color: iconColor,
    );

    return Pressable(
      onTap: enabled ? onTap : () {},
      semanticLabel: label,
      pressedScale: enabled ? RecipeDetailLayout.stepPressedScale : 1,
      child: Opacity(
        opacity: enabled ? 1 : RecipeDetailLayout.stepDisabled,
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
                dimension: RecipeDetailLayout.stepCircle,
                child: circle,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
