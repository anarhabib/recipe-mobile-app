import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/count_badge.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// The round buttons over the photo: Back on the left, and on the right
/// ⋯ (or a pencil on an own recipe), the favorite heart and the basket,
/// which the added dot flies to.
class RecipeTopBar extends StatelessWidget {
  const new({
    required this.basketKey,
    required this.basketCount,
    required this.isFavorite,
    required this.onBack,
    required this.onFavorite,
    required this.onBasket,
    required this.onMore,
    this.onEdit,
    super.key,
  });

  /// Marks the basket button, so the flying dot knows where to land.
  final GlobalKey basketKey;

  /// The number on the basket button.
  final int basketCount;
  final bool isFavorite;
  final VoidCallback onBack;
  final VoidCallback onFavorite;
  final VoidCallback onBasket;

  /// Opens the menu. Null while the recipe loads, and for one without a menu.
  final VoidCallback? onMore;

  /// Changes the recipe, for the user's own ones.
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final onMore = this.onMore;
    final onEdit = this.onEdit;

    return Row(
      children: [
        _RoundButton(
          icon: Icons.chevron_left_rounded,
          label: texts.back,
          onTap: onBack,
        ),
        const Spacer(),
        if (onEdit != null) ...[
          _RoundButton(
            icon: Icons.edit_outlined,
            label: texts.ownRecipeEdit,
            onTap: onEdit,
          ),
          const SizedBox(width: AppSpacing.gap8),
        ],
        if (onMore != null) ...[
          _RoundButton(
            icon: Icons.more_horiz_rounded,
            label: texts.authorMore,
            onTap: onMore,
          ),
          const SizedBox(width: AppSpacing.gap8),
        ],
        _RoundButton(
          icon: isFavorite
              ? Icons.favorite_rounded
              : Icons.favorite_border_rounded,
          label: texts.favoriteButton,
          toggled: isFavorite,
          onTap: onFavorite,
        ),
        const SizedBox(width: AppSpacing.gap8),
        Stack(
          clipBehavior: .none,
          children: [
            _RoundButton(
              key: basketKey,
              icon: Icons.shopping_basket_outlined,
              label: basketCount == 0
                  ? texts.navBasket
                  : texts.basketWithCount(basketCount),
              onTap: onBasket,
            ),
            Positioned(
              top: -RecipeDetailLayout.badgeOut,
              right: -RecipeDetailLayout.badgeOut,
              child: IgnorePointer(child: CountBadge(count: basketCount)),
            ),
          ],
        ),
      ],
    );
  }
}

/// A 46 px dark glass circle in a 48 px tap area. A photo can be any color,
/// so the glass is dark enough for the white icon on a white plate too.
class _RoundButton extends StatelessWidget {
  const new({
    required this.icon,
    required this.label,
    required this.onTap,
    this.toggled,
    super.key,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  /// For a button that is on or off. Null for a normal one.
  final bool? toggled;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      semanticLabel: label,
      toggled: toggled,
      child: SizedBox.square(
        dimension: AppSpacing.tapTarget,
        child: Center(
          child: GlassSurface(
            borderRadius: AppRadii.pill,
            fill: AppGlass.darkCircle,
            tinted: true,
            shadows: const [],
            child: SizedBox.square(
              dimension: AppSpacing.iconButton,
              child: Icon(
                icon,
                size: RecipeDetailLayout.headerIcon,
                color: AppColors.onDark,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
