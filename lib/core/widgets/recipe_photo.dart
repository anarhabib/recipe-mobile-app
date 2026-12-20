import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/catalog_photo.dart';
import 'package:mise/core/widgets/dish_mesh.dart';

/// A dish's real photo as a round plate with a light ring
/// (`docs/DESIGN.md` §1d). Photos never spin.
///
/// While the photo loads, or when there is none, a soft mesh in the
/// recipe's [fallbackColors] stands in for it.
class RecipePhoto extends StatelessWidget {
  const new({
    required this.image,
    required this.fallbackColors,
    required this.size,
    this.ringWidth = AppSpacing.photoRing,
    this.shadows = AppShadows.plate,
    this.heroTag,
    this.semanticLabel,
    super.key,
  });

  /// The file name, such as `shah-plov.jpg`.
  final String? image;
  final List<Color> fallbackColors;

  /// The outer size, ring included.
  final double size;
  final double ringWidth;
  final List<BoxShadow> shadows;

  /// Lets the photo fly to the next screen, such as `photo-shah-plov`.
  final Object? heroTag;

  /// What a screen reader says, such as the dish name. Null hides the photo
  /// from screen readers, for when the name is already written next to it.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final photoSize = size - ringWidth * 2;

    // Decoded at the size it is shown, not at the photo's full size.
    final cacheSize = (photoSize * MediaQuery.devicePixelRatioOf(context))
        .round();

    final photo = SizedBox.square(
      dimension: photoSize,
      child: CatalogPhoto(
        file: image,
        decodeWidth: cacheSize,
        standIn: ({required isMissing}) => DishMesh(colors: fallbackColors),
      ),
    );

    final plate = Semantics(
      image: semanticLabel != null,
      label: semanticLabel,
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: .circle,
          color: AppColors.paper,
          boxShadow: shadows,
        ),
        child: Padding(
          padding: .all(ringWidth),
          child: ClipOval(child: photo),
        ),
      ),
    );
    final tag = heroTag;

    return SizedBox.square(
      dimension: size,
      child: tag == null ? plate : Hero(tag: tag, child: plate),
    );
  }
}
