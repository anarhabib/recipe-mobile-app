import 'package:flutter/widgets.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/dish_photo.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/presentation/widgets/arrow_knob.dart';
import 'package:nush/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:nush/features/recipes/presentation/widgets/photo_card_pill.dart';
import 'package:nush/features/recipes/presentation/widgets/photo_card_shade.dart';
import 'package:nush/features/recipes/presentation/widgets/photo_card_title.dart';

/// Everything on a photo card: the photo, its shade, the name, the arrow
/// and the numbers.
class PhotoCardFace extends StatelessWidget {
  const new({
    required this.recipe,
    required this.title,
    required this.subtitle,
    required this.meta,
    required this.isPressed,
    required this.hasHeart,
    super.key,
  });

  final Recipe recipe;
  final String title;
  final String? subtitle;
  final String meta;
  final bool isPressed;

  /// Keeps the bottom right corner free for the card's heart button.
  final bool hasHeart;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: .expand,
      children: [
        // The photo flies to Recipe detail (animation 11).
        Hero(
          tag: 'photo-${recipe.id}',
          transitionOnUserGestures: true,
          // The card keeps its photo while a copy flies. Flutter would leave
          // an empty box, and it stays empty when the way back has no flight.
          placeholderBuilder: (context, size, photo) => photo,
          child: DishPhoto(recipe: recipe),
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
                  child: PhotoCardPill(text: meta),
                ),
              ),
              if (hasHeart)
                const SizedBox.square(dimension: DiscoverLayout.pillHeight),
            ],
          ),
        ),
      ],
    );
  }
}
