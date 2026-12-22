import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';

/// A page that fades in over a tab: Search, and on Android every page above
/// the tabs. It has the tabs' background, so only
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
          child: child,
        ),
    child: _QuietHeroes(child: child),
  );
}

/// Keeps photos from flying between a tab's cards and this page's list. They
/// only fly from the open list to Recipe detail.
///
/// It is inside the page: Flutter looks for flying photos below the page's
/// transition, so a [HeroMode] in the transition is never seen.
class _QuietHeroes extends StatelessWidget {
  const new({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final route = ModalRoute.of(context);
    final animation = route?.animation;
    if (route == null || animation == null) return child;

    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) => HeroMode(
        // While Flutter looks for them this page is offstage, and its
        // animation then says that it has ended.
        enabled: animation.isCompleted && !route.offstage,
        child: child ?? const SizedBox(),
      ),
      child: child,
    );
  }
}
