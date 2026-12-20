import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mise/app/router/routes.dart';

/// Closes a page above Profile. Opened from a link there is nothing to go
/// back to, so Profile opens.
void backToProfile(BuildContext context) {
  if (context.canPop()) return context.pop();

  context.goNamed(AppRoute.profile.name);
}
