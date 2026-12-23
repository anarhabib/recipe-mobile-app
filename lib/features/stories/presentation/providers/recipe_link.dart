import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mise/core/flags/feature.dart';
import 'package:mise/core/flags/feature_flags.dart';
import 'package:mise/core/links/nush_site.dart';
import 'package:mise/features/recipes/domain/entities/user_recipe_id.dart';

/// The web page of the recipe, or null when it has none: a user's recipe, or
/// while the site isn't online.
Uri? recipeLinkOf(WidgetRef ref, String recipeId) {
  final isOnline = ref.watch(featureFlagsProvider).isOn(Feature.webLinks);
  if (!isOnline || UserRecipeId.isUsers(recipeId)) return null;

  return NushSite.recipe(recipeId);
}
