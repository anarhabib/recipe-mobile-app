import 'dart:async';
import 'dart:convert';

import 'package:logging/logging.dart';
import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'favorite_recipes.g.dart';

/// The ids of the favorite recipes, newest first. Saved on the phone.
@Riverpod(keepAlive: true)
class FavoriteRecipes extends _$FavoriteRecipes {
  @override
  List<String> build() {
    final saved = ref.watch(localStoreProvider).read(StoreKey.favorites);
    if (saved == null) return const [];

    try {
      final ids = jsonDecode(saved);

      return ids is List<Object?> ? ids.whereType<String>().toList() : const [];
    } on FormatException catch (error) {
      Logger('FavoriteRecipes').warning('Could not read favorites', error);

      return const [];
    }
  }

  /// Puts the recipe first. One that is already a favorite stays in place.
  void add(String recipeId) {
    if (state.contains(recipeId)) return;

    _save([recipeId, ...state]);
  }

  void toggle(String recipeId) {
    if (!state.contains(recipeId)) return add(recipeId);

    _save([
      for (final id in state)
        if (id != recipeId) id,
    ]);
  }

  /// Takes over the list from the account.
  void replaceAll(List<String> recipeIds) => _save(recipeIds);

  void _save(List<String> ids) {
    state = ids;
    unawaited(
      ref.read(localStoreProvider).write(StoreKey.favorites, jsonEncode(ids)),
    );
  }
}
