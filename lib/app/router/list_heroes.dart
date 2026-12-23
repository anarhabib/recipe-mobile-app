import 'package:flutter/widgets.dart';

/// Lets the photos of a page fly to the page above it and back, but not
/// while this page itself slides in or out.
///
/// It is inside the page: Flutter looks for flying photos below the page's
/// transition, so a [HeroMode] in the transition is never seen.
class ListHeroes extends StatelessWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    // It runs while a page above this one is there, opens or closes.
    final above = ModalRoute.of(context)?.secondaryAnimation;
    if (above == null) return child;

    return AnimatedBuilder(
      animation: above,
      builder: (context, child) => HeroMode(
        enabled: !above.isDismissed,
        child: child ?? const SizedBox(),
      ),
      child: child,
    );
  }
}
