import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mise/app/router/routes.dart';

/// Opens the form for the own recipe with [id]. Gives true when the user
/// deleted it there.
Future<bool> openOwnRecipe(BuildContext context, String id) async {
  final isDeleted = await context.pushNamed<bool>(
    AppRoute.ownRecipe.name,
    queryParameters: {AppRoute.ownRecipeId: id},
  );

  return isDeleted ?? false;
}
