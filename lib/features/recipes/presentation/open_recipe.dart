import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/photos/photo_source.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';

/// Opens Recipe detail for [recipe].
///
/// The card's photo is decoded first, so it can fly into the header and the
/// stand-in color never flashes. On a slow connection the recipe opens
/// without it after a moment.
Future<void> openRecipe(BuildContext context, Recipe recipe) async {
  final image = recipe.image;
  if (image != null) {
    final photoSource = ProviderScope.containerOf(context)
        .read(photoSourceProvider);
    await precacheImage(
      photoSource(image, .card),
      context,
      onError: (error, stackTrace) {},
    ).timeout(AppDurations.photoWait, onTimeout: () {});
  }
  if (!context.mounted) return;

  await context.pushNamed(
    AppRoute.recipe.name,
    pathParameters: {'id': recipe.id},
    extra: recipe,
  );
}
