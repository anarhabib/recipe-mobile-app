import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_mesh.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/blur_swap.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_action_button.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// The glass bar at the bottom of Recipe detail, with How to make and the
/// basket button. After the missing ingredients are added, the basket
/// button turns into an outlined "In your basket · View" (animation 16).
class RecipeActions extends StatelessWidget {
  const new({
    required this.missingCount,
    required this.inBasket,
    required this.onHowToMake,
    required this.onAddMissing,
    required this.onOpenBasket,
    super.key,
  });

  final int missingCount;
  final bool inBasket;

  /// Null until How to make exists (task 2.12).
  final VoidCallback? onHowToMake;

  /// Gets the button's own context, so a dot can fly from it.
  final ValueChanged<BuildContext> onAddMissing;
  final VoidCallback onOpenBasket;

  @override
  Widget build(BuildContext context) {
    final bottom = math.max(
      AppSpacing.navBottom,
      MediaQuery.paddingOf(context).bottom + AppSpacing.gap12,
    );

    return GlassSurface(
      borderRadius: BorderRadius.zero,
      fill: AppMesh.base.withValues(alpha: RecipeDetailLayout.footerFill),
      shadows: const [],
      child: Padding(
        padding: .fromLTRB(
          RecipeDetailLayout.sheetSide,
          RecipeDetailLayout.footerTop,
          RecipeDetailLayout.sheetSide,
          bottom,
        ),
        child: Row(
          spacing: AppSpacing.gap10,
          children: [
            Expanded(
              flex: RecipeDetailLayout.howToFlex,
              child: _HowToMake(onTap: onHowToMake),
            ),
            Expanded(
              flex: RecipeDetailLayout.basketFlex,
              child: BlurSwap(
                scaleFrom: RecipeDetailLayout.morphScale,
                blur: RecipeDetailLayout.morphBlur,
                duration: AppDurations.buttonMorph,
                scaleCurve: AppCurves.spring,
                child: _BasketButton(
                  key: ValueKey((inBasket, missingCount == 0)),
                  missingCount: missingCount,
                  inBasket: inBasket,
                  onAddMissing: onAddMissing,
                  onOpenBasket: onOpenBasket,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The light glass How to make button.
class _HowToMake extends StatelessWidget {
  const new({required this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return RecipeActionButton(
      icon: Icons.play_arrow_rounded,
      label: AppLocalizations.of(context).recipeHowToMake,
      fill: colors.surface.withValues(alpha: RecipeDetailLayout.howToFill),
      contentColor: colors.onSurface,
      tinted: false,
      onTap: onTap,
    );
  }
}

/// The basket button in one of its three forms: add the missing
/// ingredients, everything is at home, or already in the basket.
class _BasketButton extends StatelessWidget {
  const new({
    required this.missingCount,
    required this.inBasket,
    required this.onAddMissing,
    required this.onOpenBasket,
    super.key,
  });

  final int missingCount;
  final bool inBasket;
  final ValueChanged<BuildContext> onAddMissing;
  final VoidCallback onOpenBasket;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final texts = AppLocalizations.of(context);
    final ink = colors.inverseSurface.withValues(alpha: AppGlass.tintedFill);

    if (inBasket) {
      return RecipeActionButton(
        icon: Icons.check_rounded,
        label: texts.recipeInBasket,
        fill: colors.surface.withValues(alpha: RecipeDetailLayout.inBasketFill),
        contentColor: colors.primary,
        border: colors.primary,
        onTap: onOpenBasket,
      );
    }

    if (missingCount == 0) {
      return RecipeActionButton(
        icon: Icons.check_rounded,
        label: texts.recipeAllAtHome,
        fill: ink,
        contentColor: colors.onInverseSurface,
      );
    }

    return RecipeActionButton(
      icon: Icons.shopping_basket_outlined,
      label: texts.recipeAddMissing(missingCount),
      fill: ink,
      contentColor: colors.onInverseSurface,
      onTap: () => onAddMissing(context),
    );
  }
}
