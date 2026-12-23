import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:nush/app/router/fade_page.dart';
import 'package:nush/app/router/list_heroes.dart';
import 'package:nush/core/motion/page_arrival.dart';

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
/// Photos fly to and from it only when [photosFly], as on Recipe detail.
/// Other pages, such as a list, move as a whole.
Page<void> slidePage(
  GoRouterState state,
  Widget child, {
  bool photosFly = false,
}) {
  return CupertinoPage<void>(
    key: state.pageKey,
    child: PageArrival(child: photosFly ? child : ListHeroes(child: child)),
  );
}
