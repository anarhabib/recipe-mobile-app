import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/features/recipes/domain/entities/ingredient_icon.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// An ingredient's line icon on a soft tint of its own color.
///
/// It is hidden from screen readers: the name is next to it.
class IngredientTile extends StatelessWidget {
  const new({required this.icon, required this.color, super.key});

  final IngredientIcon icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: RecipeDetailLayout.rowTile,
      height: RecipeDetailLayout.rowTile,
      alignment: .center,
      decoration: BoxDecoration(
        color: color.withValues(alpha: RecipeDetailLayout.rowTileTint),
        borderRadius: AppRadii.tileSmall,
      ),
      child: SvgPicture.asset(
        'assets/icons/ingredients/${icon.code}.svg',
        width: RecipeDetailLayout.rowTileIcon,
        height: RecipeDetailLayout.rowTileIcon,
        excludeFromSemantics: true,
        colorFilter: .mode(Theme.of(context).colorScheme.onSurface, .srcIn),
      ),
    );
  }
}
