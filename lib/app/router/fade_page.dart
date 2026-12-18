import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';

/// A page above the tabs that fades in. It has the tabs' background, so only
/// the content seems to change.
Page<void> fadePage(BuildContext context, GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    transitionDuration: ReducedMotion.duration(
      context,
      AppDurations.pageFadeIn,
    ),
    reverseTransitionDuration: ReducedMotion.duration(
      context,
      AppDurations.pageFadeOut,
    ),
    transitionsBuilder: (context, animation, secondaryAnimation, child) =>
        FadeTransition(
          opacity: animation.drive(CurveTween(curve: AppCurves.smoothOut)),
          // Photos don't fly between a tab's cards and this page's list,
          // only from the open list to Recipe detail.
          child: AnimatedBuilder(
            animation: animation,
            builder: (context, child) => HeroMode(
              enabled: animation.isCompleted,
              child: child ?? const SizedBox(),
            ),
            child: child,
          ),
        ),
    child: child,
  );
}
