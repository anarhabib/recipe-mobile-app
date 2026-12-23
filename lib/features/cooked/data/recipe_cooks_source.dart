import 'package:flutter_riverpod/flutter_riverpod.dart'
    show ProviderListenableSelect;
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/flags/feature.dart';
import 'package:mise/core/flags/feature_flags.dart';
import 'package:mise/features/community/data/friend_cards.dart';
import 'package:mise/features/cooked/data/repositories/cooked_repository_provider.dart';
import 'package:mise/features/cooked/domain/entities/recipe_cooks.dart';
import 'package:mise/features/profile/data/account_store.dart';
import 'package:mise/features/recipes/domain/entities/user_recipe_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'recipe_cooks_source.g.dart';

/// Who cooked the recipe with [recipeId]. Null while the community is off.
/// Throws the failure when the server can't be reached.
@riverpod
Future<RecipeCooks?> recipeCooks(Ref ref, String recipeId) async {
  if (!ref.watch(_communityIsOnProvider)) return null;

  // Somebody else sees other photos.
  ref.watch(accountStoreProvider.select((it) => (it.user?.id, it.handle)));
  final result = await ref.watch(cookedRepositoryProvider).cooksOf(recipeId);

  return switch (result) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };
}

/// Whether the user can add a photo to the recipe with [recipeId]: it isn't
/// their own, and its author still shares it.
@riverpod
bool canShareCooked(Ref ref, String recipeId) {
  if (!ref.watch(_communityIsOnProvider)) return false;
  if (!UserRecipeId.isUsers(recipeId)) return true;

  final post = ref.watch(friendPostProvider(recipeId));

  return post != null && !post.recipe.isHidden;
}

/// How often others cooked the recipes of the user with [userId]. Null
/// without an answer.
@riverpod
Future<int?> cookedTotal(Ref ref, String userId) async {
  final result = await ref.watch(cookedRepositoryProvider).totalOf(userId);

  return switch (result) {
    Ok(:final value) => value,
    Err() => null,
  };
}

/// How many dishes the user with [userId] cooked and shared. Null without an
/// answer.
@riverpod
Future<int?> cookedBy(Ref ref, String userId) async {
  final result = await ref.watch(cookedRepositoryProvider).countBy(userId);

  return switch (result) {
    Ok(:final value) => value,
    Err() => null,
  };
}

@riverpod
bool _communityIsOn(Ref ref) {
  return ref.watch(
    featureFlagsProvider.select((flags) => flags.isOn(Feature.community)),
  );
}
