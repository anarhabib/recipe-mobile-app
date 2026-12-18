import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';

/// Opens Recipe detail for [recipe].
///
/// The photo is decoded first, so the header is ready when the card's photo
/// flies into it and the stand-in color never flashes.
Future<void> openRecipe(BuildContext context, Recipe recipe) async {
  final image = recipe.image;
  if (image != null) await precacheImage(AssetImage(image), context);
  if (!context.mounted) return;

  await context.pushNamed(
    AppRoute.recipe.name,
    pathParameters: {'id': recipe.id},
    extra: recipe,
  );
}
