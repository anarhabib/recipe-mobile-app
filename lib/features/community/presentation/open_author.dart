import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';

/// Opens the public profile of the user called [handle].
Future<void> openAuthor(BuildContext context, String handle) async {
  await context.pushNamed(
    AppRoute.author.name,
    pathParameters: {'handle': handle},
  );
}
