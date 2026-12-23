import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:nush/app/router/stacked_page.dart';
import 'package:nush/core/motion/app_curves.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/presentation/screens/recipe_detail_screen.dart';

/// The page for `/recipe/:id`. Recipe detail fades in while the dish photo
/// flies over from the card (animation 11). The flight lasts as long as the
/// page change, so opening takes [AppDurations.heroEnter].
///
/// On an iPhone the page slides in like every other one ([slidePage]), and the
/// photo flies too. On a swipe back it follows the finger.
Page<void> recipePage(BuildContext context, GoRouterState state) {
  // Discover passes the recipe it already has, so the photo is there on the
  // first frame. A link without it loads the recipe by id.
  final extra = state.extra;
  final recipe = extra is Recipe ? extra : null;

  final screen = RecipeDetailScreen(
    recipeId: state.pathParameters['id'] ?? '',
    initialRecipe: recipe,
  );
  if (isIPhone) return slidePage(state, screen, photosFly: true);

  return CustomTransitionPage<void>(
    key: state.pageKey,
    transitionDuration: ReducedMotion.duration(context, AppDurations.heroEnter),
    reverseTransitionDuration: ReducedMotion.duration(
      context,
      AppDurations.heroReturn,
    ),
    transitionsBuilder: (context, animation, secondaryAnimation, child) =>
        FadeTransition(
          opacity: CurvedAnimation(
            parent: animation,
            curve: AppCurves.smoothOut,
          ),
          child: child,
        ),
    child: screen,
  );
}
