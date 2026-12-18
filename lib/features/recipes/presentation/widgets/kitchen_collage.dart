import 'package:material_ui/material_ui.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:mise/features/recipes/presentation/widgets/dish_photo.dart';

/// Up to four dish photos in a round 2 × 2 grid, for the world kitchens
/// chip.
class KitchenCollage extends StatelessWidget {
  const new({required this.recipes, super.key});

  final List<Recipe> recipes;

  static const _perRow = 2;

  @override
  Widget build(BuildContext context) {
    final decodeWidth =
        (DiscoverLayout.chipPhoto * MediaQuery.devicePixelRatioOf(context))
            .round();

    return ClipOval(
      child: Container(
        width: DiscoverLayout.chipPhoto,
        height: DiscoverLayout.chipPhoto,
        color: Theme.of(context).colorScheme.surface,
        child: Column(
          crossAxisAlignment: .stretch,
          spacing: DiscoverLayout.collageGap,
          children: [
            for (var first = 0; first < recipes.length; first += _perRow)
              Expanded(
                child: Row(
                  crossAxisAlignment: .stretch,
                  spacing: DiscoverLayout.collageGap,
                  children: [
                    for (final recipe in recipes.skip(first).take(_perRow))
                      Expanded(
                        child: DishPhoto(
                          recipe: recipe,
                          decodeWidth: decodeWidth,
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
