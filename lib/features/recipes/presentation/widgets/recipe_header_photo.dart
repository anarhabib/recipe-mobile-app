import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/widgets/dish_photo.dart';
import 'package:nush/core/widgets/mesh_background.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/presentation/widgets/flying_photo.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// The dish's photo across the whole top of Recipe detail
/// (`docs/DESIGN.md` §1d), with a soft dark shade at the top so the round
/// buttons stay readable.
///
/// Coming from a card, the card's photo flies here, and back again when the
/// page closes ([FlyingPhoto]). Opened from a link, the photo fades in.
class RecipeHeaderPhoto extends StatelessWidget {
  const new({
    required this.recipe,
    required this.languageCode,
    required this.covered,
    this.isBesidePage = false,
    super.key,
  });

  final Recipe recipe;
  final String languageCode;

  /// The height the sheet covers at the photo's bottom right now.
  final ValueGetter<double> covered;

  /// On a wide screen the photo is at the left of the page. The status bar
  /// then lies over both, with the page's icon color.
  final bool isBesidePage;

  @override
  Widget build(BuildContext context) {
    final photo = DishPhoto(recipe: recipe, size: .full);
    final shade = _TopShade(isLight: isBesidePage);

    return Semantics(
      image: true,
      label: recipe.title.resolve(languageCode),
      excludeSemantics: true,
      // Around the Hero, so it has ended when a flying photo lands.
      child: RiseIn(
        distance: 0,
        child: Hero(
          tag: 'photo-${recipe.id}',
          // An iPhone's swipe back takes the photo along.
          transitionOnUserGestures: true,
          flightShuttleBuilder: (context, animation, direction, from, to) =>
              FlyingPhoto(
                animation: animation,
                covered: covered(),
                photo: photo,
                shade: shade,
              ),
          // The page goes on with the sheet's background while it is away.
          placeholderBuilder: (context, size, photo) => const MeshBackground(),
          child: Stack(fit: .expand, children: [photo, shade]),
        ),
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
