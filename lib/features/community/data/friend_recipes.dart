import 'dart:async';
import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:logging/logging.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/features/basket/data/basket_store.dart';
import 'package:nush/features/community/data/dtos/friend_recipe_dto.dart';
import 'package:nush/features/community/data/repositories/community_repository_provider.dart';
import 'package:nush/features/community/domain/entities/friend_recipe.dart';
import 'package:nush/features/community/domain/services/friend_merge.dart';
import 'package:nush/features/nutrition/data/meal_log_store.dart';
import 'package:nush/features/nutrition/domain/entities/meal_dish.dart';
import 'package:nush/features/nutrition/domain/entities/meal_log.dart';
import 'package:nush/features/planner/data/meal_plan_store.dart';
import 'package:nush/features/recipes/data/favorite_recipes.dart';
import 'package:nush/features/recipes/domain/entities/user_recipe_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'friend_recipes.g.dart';

/// What the people the user follows and the family have shared, the newest
/// first. Saved on
/// the phone, so a friend's dish can be cooked without internet. The server
/// sends at most 200, and the ones the user keeps somewhere.
///
/// `FriendSync` decides when it is loaded.
@Riverpod(keepAlive: true)
class FriendRecipes extends _$FriendRecipes {
  static final _log = Logger('FriendRecipes');

  @override
  List<FriendRecipe> build() {
    final saved = ref.watch(localStoreProvider).read(StoreKey.friendRecipes);
    if (saved == null) return const [];

    try {
      final json = jsonDecode(saved);
      if (json is! List<Object?>) return const [];

      return [
        for (final item in json.whereType<Map<String, Object?>>())
          FriendRecipeDto.fromJson(item).toEntity(),
      ];
    } on FormatException catch (error) {
      _log.warning("Could not read the friends' recipes", error);
    } on CheckedFromJsonException catch (error) {
      _log.warning("Could not read the friends' recipes", error);
    }

    return const [];
  }

  /// Asks the server. Without an answer everything stays as it was. Gives
  /// true when it answered.
  Future<bool> refresh() async {
    final countedIds = await _countedIds();
    if (!ref.mounted) return false;

    final favoriteIds = _friendsOnly(ref.read(favoriteRecipesProvider));
    final result = await ref.read(communityRepositoryProvider).friendRecipes({
      ...favoriteIds,
      ...countedIds,
    });
    if (!ref.mounted || result is! Ok<List<FriendRecipe>>) return false;

    final shared = result.value;
    _save(
      FriendMerge.merge(saved: state, shared: shared, countedIds: countedIds),
    );
    _forgetFavorites(favoriteIds, shared);

    return true;
  }

  /// A recipe that is no longer shared can't stay a favorite.
  void _forgetFavorites(Set<String> asked, List<FriendRecipe> shared) {
    final gone = asked.difference({for (final post in shared) post.recipeId});
    final favorites = ref.read(favoriteRecipesProvider.notifier);

    for (final id in gone) {
      if (ref.read(favoriteRecipesProvider).contains(id)) favorites.toggle(id);
    }
  }

  /// The friends' recipes whose numbers something still counts with.
  Future<Set<String>> _countedIds() async {
    final logs = await ref.read(mealLogStoreProvider.future);
    final entries = await ref.read(basketStoreProvider.future);
    if (!ref.mounted) return const {};

    return _friendsOnly([
      ..._recipeIdsIn(logs),
      ..._recipeIdsIn(ref.read(mealPlanStoreProvider)),
      for (final entry in entries) entry.recipeId,
    ]);
  }

  static Iterable<String> _recipeIdsIn(List<MealLog> meals) sync* {
    for (final meal in meals) {
      if (meal.dish case RecipeDish(:final id)) yield id;
    }
  }

  static Set<String> _friendsOnly(Iterable<String> ids) {
    return ids.where(UserRecipeId.isFriends).toSet();
  }

  void _save(List<FriendRecipe> posts) {
    state = posts;
    final dtos = [for (final post in posts) FriendRecipeDto.fromEntity(post)];

    unawaited(
      ref
          .read(localStoreProvider)
          .write(StoreKey.friendRecipes, jsonEncode(dtos)),
    );
  }
}
