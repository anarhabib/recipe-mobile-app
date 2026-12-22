import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/widgets/light_theme_scope.dart';
import 'package:mise/features/cooking/presentation/cook_mode_screen.dart';

/// The page for `/recipe/:id/cook`. How to make slides up over the recipe.
Page<void> cookPage(BuildContext context, GoRouterState state) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    transitionDuration: ReducedMotion.duration(context, AppDurations.cookEnter),
    reverseTransitionDuration: ReducedMotion.duration(
      context,
      AppDurations.cookReturn,
    ),
    transitionsBuilder: (context, animation, secondaryAnimation, child) =>
        SlideTransition(
          position: animation.drive(
            Tween(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).chain(CurveTween(curve: AppCurves.smoothOut)),
          ),
          child: child,
        ),
    // Cook mode is dark in both modes.
    child: LightThemeScope(
      child: CookModeScreen(recipeId: state.pathParameters['id'] ?? ''),
    ),
  );
}
