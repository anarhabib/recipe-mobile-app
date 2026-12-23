import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';

/// Opens the photos of the people who cooked the recipe. The tapped one,
/// [firstPostId], comes first there.
Future<void> openCooks(
  BuildContext context,
  String recipeId, {
  int? firstPostId,
}) async {
  await context.pushNamed(
    AppRoute.cooks.name,
    pathParameters: {'id': recipeId},
    queryParameters: {
      if (firstPostId != null) AppRoute.firstPost: '$firstPostId',
    },
  );
}
