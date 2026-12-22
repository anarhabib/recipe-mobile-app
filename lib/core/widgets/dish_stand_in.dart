import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/dish_mesh.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/recipes/domain/entities/ingredient_icon.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/services/main_ingredients.dart';

/// What is in a dish's place when its photo isn't there (DESIGN.md §1d): a
/// [DishMesh] in its own colors. When the photo [isMissing], the icons of its
/// main ingredients rise in on it, if the box has room for them.
class DishStandIn extends StatelessWidget {
  const new({required this.recipe, required this.isMissing, super.key});

  final Recipe recipe;
  final bool isMissing;

  /// A smaller box shows only the colors.
  static const _smallestBox = 120.0;

  @override
  Widget build(BuildContext context) {
    return DishMesh(
      colors: [for (final color in recipe.plateColors) Color(color)],
      child: LayoutBuilder(
        builder: (context, box) {
          final side = box.biggest.shortestSide;
          if (!isMissing || side < _smallestBox) return const SizedBox.expand();

          return Center(
            child: _Icons(
              icons: MainIngredients.iconsOf(recipe),
              size: side * _Icons.share,
            ),
          );
        },
      ),
    );
  }
}

class _Icons extends StatelessWidget {
  const new({required this.icons, required this.size});

  /// A circle's width as a share of the box's shorter side.
  static const share = 0.2;
  static const _iconShare = 0.56;
  static const _glass = 0.18;

  final List<IngredientIcon> icons;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: .min,
      spacing: AppSpacing.gap10,
      children: [
        for (final (index, icon) in icons.indexed)
          RiseIn(
            order: index,
            child: Container(
              width: size,
              height: size,
              alignment: .center,
              decoration: BoxDecoration(
                shape: .circle,
                color: AppColors.onDark.withValues(alpha: _glass),
              ),
              child: SvgPicture.asset(
                icon.asset,
                width: size * _iconShare,
                height: size * _iconShare,
                excludeFromSemantics: true,
                colorFilter: const .mode(AppColors.onDark, .srcIn),
              ),
            ),
          ),
      ],
    );
  }
}
