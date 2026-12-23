import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/app/router/stacked_page.dart';

/// A page above the tabs, as `stackedPage` brings it in.
GoRoute pageAbove(AppRoute route, Widget screen) {
  return GoRoute(
    path: route.path,
    name: route.name,
    pageBuilder: (context, state) => stackedPage(context, state, screen),
  );
}
