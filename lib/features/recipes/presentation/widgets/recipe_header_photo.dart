import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/widgets/dish_photo.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// The dish's photo across the whole top of Recipe detail
/// (`docs/DESIGN.md` §1d), with a soft dark shade at the top so the round
/// buttons stay readable.
///
/// Coming from Discover, the card's photo flies here and its round corners
/// open into this rectangle (animation 11). Opened from a link, the photo
/// fades in instead.
class RecipeHeaderPhoto extends StatelessWidget {
  const new({
    required this.recipe,
    required this.languageCode,
    this.isBesidePage = false,
    super.key,
  });

  final Recipe recipe;
  final String languageCode;

  /// On a wide screen the photo is at the left of the page. The status bar
  /// then lies over both, with the page's icon color.
  final bool isBesidePage;

  @override
  Widget build(BuildContext context) {
    final photo = DishPhoto(recipe: recipe, size: .full);

    return Semantics(
      image: true,
      label: recipe.title.resolve(languageCode),
      excludeSemantics: true,
      // Around the Hero, so it has ended when a flying photo lands.
      child: RiseIn(
        distance: 0,
        child: Hero(
          tag: 'photo-${recipe.id}',
          flightShuttleBuilder: (context, animation, direction, from, to) =>
              _RoundingPhoto(animation: animation, child: photo),
          child: Stack(
            fit: .expand,
            children: [
              photo,
              _TopShade(isLight: isBesidePage),
            ],
          ),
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

/// A shade fading down from the top edge.
class _TopShade extends StatelessWidget {
  const new({required this.isLight});

  /// In the page's color, for status bar icons that fit the page.
  final bool isLight;

  @override
  Widget build(BuildContext context) {
    // Else the shade is dark in both modes, under light buttons.
    final color = isLight ? AppPalette.of(context).meshBase : AppColors.ink;
    final alpha = isLight
        ? RecipeDetailLayout.lightShadeAlpha
        : RecipeDetailLayout.shadeAlpha;
    final height = isLight
        ? MediaQuery.paddingOf(context).top * 2
        : RecipeDetailLayout.shadeHeight;

    return Align(
      alignment: .topCenter,
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: .topCenter,
              end: .bottomCenter,
              colors: [
                color.withValues(alpha: alpha),
                color.withValues(alpha: 0),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
