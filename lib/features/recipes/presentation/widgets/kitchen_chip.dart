import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/recipe_photo.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// One kitchen in the Discover selector: a small photo of its tonight
/// recipe in a ring, with the kitchen's name under it. The ring turns olive
/// when it is picked.
class KitchenChip extends StatelessWidget {
  const new({
    required this.label,
    required this.recipe,
    required this.isSelected,
    super.key,
  });

  final String label;

  /// The kitchen's tonight recipe. Null for a kitchen with no recipes.
  final Recipe? recipe;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final recipe = this.recipe;
    final plateColors = [
      for (final color in recipe?.plateColors ?? const <int>[]) Color(color),
    ];
    // The unpicked ring takes the dish's second color, as in the design.
    final ringColor = isSelected
        ? scheme.primary
        : (plateColors.length > 1 ? plateColors[1] : scheme.outlineVariant);

    return Padding(
      padding: const .only(top: AppSpacing.gap6, bottom: AppSpacing.gap12),
      child: Column(
        spacing: AppSpacing.gap8,
        children: [
          AnimatedContainer(
            duration: ReducedMotion.duration(context, AppDurations.kitchenRing),
            curve: AppCurves.smoothOut,
            width: DiscoverLayout.kitchenIcon,
            height: DiscoverLayout.kitchenIcon,
            alignment: .center,
            decoration: BoxDecoration(
              color: scheme.surface,
              shape: .circle,
              border: Border.all(
                color: ringColor,
                width: DiscoverLayout.kitchenRingWidth,
              ),
            ),
            child: RecipePhoto(
              image: recipe?.image,
              fallbackColors: plateColors,
              size: DiscoverLayout.kitchenPhoto,
              ringWidth: 0,
              shadows: const [],
            ),
          ),
          // Long names shrink a little instead of being cut off.
          FittedBox(
            fit: .scaleDown,
            child: Text(
              label,
              maxLines: 1,
              style: AppTypography.captionSmallStrong.copyWith(
                color: scheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
