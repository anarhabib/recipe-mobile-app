import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/dish_photo.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/presentation/widgets/arrow_knob.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:mise/features/recipes/presentation/widgets/photo_card_heart.dart';
import 'package:mise/features/recipes/presentation/widgets/photo_card_motion.dart';
import 'package:mise/features/recipes/presentation/widgets/photo_card_pill.dart';
import 'package:mise/features/recipes/presentation/widgets/photo_card_shade.dart';
import 'package:mise/features/recipes/presentation/widgets/photo_card_title.dart';

/// Everything on a photo card: the photo, its shade, the name, the arrow,
/// the numbers and a favorite's heart.
class PhotoCardFace extends StatelessWidget {
  const new({
    required this.recipe,
    required this.title,
    required this.subtitle,
    required this.meta,
    required this.motion,
    required this.isPressed,
    required this.showHeart,
    super.key,
  });

  final Recipe recipe;
  final String title;
  final String? subtitle;
  final String meta;
  final PhotoCardMotion motion;
  final bool isPressed;
  final bool showHeart;

  @override
  Widget build(BuildContext context) {
    final zoom = Tween<double>(begin: DiscoverLayout.photoSettle, end: 1);

    return Stack(
      fit: .expand,
      children: [
        // The photo flies to Recipe detail (animation 11).
        Hero(
          tag: 'photo-${recipe.id}',
          child: ScaleTransition(
            scale: motion.photo.drive(zoom),
            child: DishPhoto(recipe: recipe),
          ),
        ),
        const PhotoCardShade(),
        Positioned(
          left: DiscoverLayout.titleLeft,
          top: DiscoverLayout.titleTop,
          right: DiscoverLayout.titleRight,
          child: PhotoCardTitle(title: title, subtitle: subtitle),
        ),
        Positioned(
          right: DiscoverLayout.knobInset,
          top: DiscoverLayout.knobInset,
          child: ArrowKnob(isPressed: isPressed),
        ),
        Positioned(
          left: DiscoverLayout.pillInset,
          right: DiscoverLayout.pillInset,
          bottom: DiscoverLayout.pillInset,
          child: Row(
            spacing: AppSpacing.gap8,
            children: [
              // Long numbers shrink a little instead of being cut off.
              Expanded(
                child: FittedBox(
                  fit: .scaleDown,
                  alignment: .bottomLeft,
                  child: PhotoCardPill(text: meta, progress: motion.pill),
                ),
              ),
              if (showHeart) const PhotoCardHeart(),
            ],
          ),
        ),
      ],
    );
  }
}
