import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:mise/app/router/fade_page.dart';
import 'package:mise/core/motion/page_arrival.dart';

/// A page above the tabs. On an iPhone it slides in from the right and goes
/// back with a swipe from the left edge ([slidePage]). On Android it fades
/// in ([fadePage]).
Page<void> stackedPage(
  BuildContext context,
  GoRouterState state,
  Widget child,
) {
  return isIPhone ? slidePage(state, child) : fadePage(context, state, child);
}

bool get isIPhone => defaultTargetPlatform == TargetPlatform.iOS;

/// The iPhone's own page change, with its times and curves.
///
/// Photos don't fly to or from it: the whole page moves, and it has to
/// follow the finger on a swipe back.
Page<void> slidePage(GoRouterState state, Widget child) {
  return CupertinoPage<void>(
    key: state.pageKey,
    child: HeroMode(enabled: false, child: PageArrival(child: child)),
  );
}
