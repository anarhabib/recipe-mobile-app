import 'package:material_ui/material_ui.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';

/// A dish's photo filling its whole box, or the recipe's first plate color
/// while the photo loads or when there is none.
///
/// It is hidden from screen readers: the dish's name is next to it.
class DishPhoto extends StatelessWidget {
  const new({required this.recipe, this.decodeWidth, super.key});

  final Recipe recipe;

  /// Decodes small photos at fewer pixels, to save memory. Null decodes the
  /// full photo (960 px), which fits a phone's width. The Discover card and
  /// Recipe detail both use null, so they share one decoded photo.
  final int? decodeWidth;

  @override
  Widget build(BuildContext context) {
    final colors = recipe.plateColors;
    final color = ColoredBox(
      color: colors.isEmpty
          ? Theme.of(context).colorScheme.primary
          : Color(colors.first),
    );
    final path = recipe.image;
    if (path == null) return color;

    return Image.asset(
      path,
      fit: .cover,
      cacheWidth: decodeWidth,
      gaplessPlayback: true,
      excludeFromSemantics: true,
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) =>
          frame == null && !wasSynchronouslyLoaded ? color : child,
      errorBuilder: (context, error, stackTrace) => color,
    );
  }
}
