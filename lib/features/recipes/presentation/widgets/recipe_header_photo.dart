import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/animate_once.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/widgets/dish_photo.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// The dish's photo across the whole top of Recipe detail
/// (`docs/DESIGN.md` §1d), with a soft dark shade at the top so the round
/// buttons stay readable.
///
/// Coming from Discover, the card's photo flies here and its round corners
/// open into this rectangle (animation 11). Opened from a link, the photo
/// settles from a slight zoom and fades in instead.
class RecipeHeaderPhoto extends StatelessWidget {
  const new({required this.recipe, required this.languageCode, super.key});

  final Recipe recipe;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final photo = DishPhoto(recipe: recipe, size: .full);

    return Semantics(
      image: true,
      label: recipe.title.resolve(languageCode),
      excludeSemantics: true,
      child: Hero(
        tag: 'photo-${recipe.id}',
        flightShuttleBuilder: (context, animation, direction, from, to) =>
            _RoundingPhoto(animation: animation, child: photo),
        child: Stack(
          fit: .expand,
          children: [
            photo
                .animateOnce(context)
                .fadeIn(
                  duration: AppDurations.heroEnter,
                  curve: AppCurves.smoothOut,
                )
                .scale(
                  begin: const Offset(
                    RecipeDetailLayout.photoSettle,
                    RecipeDetailLayout.photoSettle,
                  ),
                  end: const Offset(1, 1),
                  duration: AppDurations.heroEnter,
                  curve: AppCurves.smoothOut,
                ),
            const _TopShade(),
          ],
        ),
      ),
    );
  }
}

/// The flying photo: the Discover card's round corners at the start of the
/// flight, square corners at the end (this header).
class _RoundingPhoto extends StatelessWidget {
  const new({required this.animation, required this.child});

  final Animation<double> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      child: child,
      builder: (context, photo) => ClipRRect(
        borderRadius: DiscoverLayout.cardRadius * (1 - animation.value),
        child: photo,
      ),
    );
  }
}

/// A dark shade fading down from the top edge.
class _TopShade extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    // The shade is dark in both modes, under light buttons.
    const ink = AppColors.ink;

    return Align(
      alignment: .topCenter,
      child: SizedBox(
        height: RecipeDetailLayout.shadeHeight,
        width: double.infinity,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: .topCenter,
              end: .bottomCenter,
              colors: [
                ink.withValues(alpha: RecipeDetailLayout.shadeAlpha),
                ink.withValues(alpha: 0),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
