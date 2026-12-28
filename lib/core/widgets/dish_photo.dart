import 'package:flutter/widgets.dart';
import 'package:nush/core/photos/photo_size.dart';
import 'package:nush/core/widgets/catalog_photo.dart';
import 'package:nush/core/widgets/dish_stand_in.dart';
import 'package:nush/core/widgets/no_photo_art.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';

/// A dish's photo filling its whole box, or a [DishStandIn] while the
/// photo loads or when there is none.
///
/// It is hidden from screen readers: the dish's name is next to it.
class DishPhoto extends StatelessWidget {
  const new({
    required this.recipe,
    this.size = .card,
    this.decodeWidth,
    super.key,
  });

  final Recipe recipe;
  final PhotoSize size;

  /// Decodes small photos at fewer pixels, to save memory.
  final int? decodeWidth;

  @override
  Widget build(BuildContext context) {
    if (recipe.hasNoPhoto) return const NoPhotoArt();

    return CatalogPhoto(
      file: recipe.image,
      size: size,
      decodeWidth: decodeWidth,
      standIn: ({required isMissing}) =>
          DishStandIn(recipe: recipe, isMissing: isMissing),
    );
  }
}
