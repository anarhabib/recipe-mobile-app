import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/food_plate.dart';

/// A dish's real photo as a round plate with a light ring
/// (`docs/DESIGN.md` §1d). Photos never spin.
///
/// While the photo loads, or when there is none, a drawn plate in the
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

  /// The asset path, such as `assets/images/recipes/shah-plov.jpg`.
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
    final fallback = FoodPlate(size: photoSize, colors: fallbackColors);
    final path = image;

    // Decoded at the size it is shown, not the photo's full 960 px.
    final cacheSize = (photoSize * MediaQuery.devicePixelRatioOf(context))
        .round();

    final photo = path == null
        ? fallback
        : Image.asset(
            path,
            width: photoSize,
            height: photoSize,
            fit: .cover,
            cacheWidth: cacheSize,
            gaplessPlayback: true,
            excludeFromSemantics: true,
            frameBuilder: (context, child, frame, wasSynchronouslyLoaded) =>
                frame == null && !wasSynchronouslyLoaded ? fallback : child,
            errorBuilder: (context, error, stackTrace) => fallback,
          );

    final plate = Semantics(
      image: semanticLabel != null,
      label: semanticLabel,
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: .circle,
          color: AppColors.surface,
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
