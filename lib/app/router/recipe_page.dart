import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/presentation/screens/recipe_detail_screen.dart';

/// The page for `/recipe/:id`. Recipe detail fades in while the dish photo
/// flies over from the card (animation 11). The flight lasts as long as the
/// page change, so opening takes [AppDurations.heroEnter].
Page<void> recipePage(BuildContext context, GoRouterState state) {
  // Discover passes the recipe it already has, so the photo is there on the
  // first frame. A link without it loads the recipe by id.
  final extra = state.extra;
  final recipe = extra is Recipe ? extra : null;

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
    child: RecipeDetailScreen(
      recipeId: state.pathParameters['id'] ?? '',
      initialRecipe: recipe,
    ),
  );
}
