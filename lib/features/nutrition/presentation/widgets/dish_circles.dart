import 'package:material_ui/material_ui.dart';
import 'package:mise/core/widgets/dish_photo.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';

/// A few dishes as round photos that overlap a little.
class DishCircles extends StatelessWidget {
  const new({required this.dishes, super.key});

  final List<Recipe> dishes;

  static const _size = 44.0;
  static const _step = 34.0;
  static const _ring = 2.0;

  // See MealPhoto: most photos are wider than tall.
  static const _photoShape = 1.5;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;
    final pixels = _size * _photoShape * MediaQuery.devicePixelRatioOf(context);

    return SizedBox(
      height: _size,
      child: Stack(
        children: [
          for (final (index, dish) in dishes.indexed)
            Positioned(
              left: index * _step,
              width: _size,
              height: _size,
              child: DecoratedBox(
                decoration: BoxDecoration(color: surface, shape: .circle),
                child: Padding(
                  padding: const .all(_ring),
                  child: ClipOval(
                    child: DishPhoto(recipe: dish, decodeWidth: pixels.round()),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
