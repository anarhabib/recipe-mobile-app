import 'dart:async';
import 'dart:convert';

import 'package:nush/core/errors/result.dart';
import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/core/utils/today.dart';
import 'package:nush/features/nutrition/data/meal_log_store.dart';
import 'package:nush/features/nutrition/data/today_left.dart';
import 'package:nush/features/nutrition/domain/entities/meal_dish.dart';
import 'package:nush/features/pantry/data/pantry_store.dart';
import 'package:nush/features/recipes/data/food_preferences_store.dart';
import 'package:nush/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/services/food_safety.dart';
import 'package:nush/features/today/domain/services/today_picks.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'today_picks.g.dart';

/// A dish eaten in the last so many days isn't suggested.
const _restDays = 3;

/// Today's dishes. They stay the same all day, unless one stops being safe
/// for the user or [another] is called. Empty when none of ours suits.
@riverpod
class TodaysPicks extends _$TodaysPicks {
  @override
  Future<List<Recipe>> build() async {
    final today = ref.watch(todayProvider);
    final preferences = ref.watch(foodPreferencesStoreProvider);
    final all = switch (await ref.watch(recipeRepositoryProvider).recipes()) {
      Ok(:final value) => value,
      Err(:final failure) => throw failure,
    };
    final safe = FoodSafety.offered(all, preferences, canLeaveOut: false);
    final byId = {for (final recipe in safe) recipe.id: recipe};
    final saved = [for (final id in _savedIds(today)) ?byId[id]];
    if (saved.isNotEmpty) return saved;

    return await _pick(safe, today, shown: const {});
  }

  /// Three other dishes. A part of Nush Plus.
  Future<void> another() async {
    final today = ref.read(todayProvider);
    final shown = {for (final recipe in await future) recipe.id};
    final all = await ref.read(recipeRepositoryProvider).recipes();
    if (all case Ok(:final value)) {
      final preferences = ref.read(foodPreferencesStoreProvider);
      final safe = FoodSafety.offered(value, preferences, canLeaveOut: false);
      final picks = await _pick(safe, today, shown: shown);
      // With so few dishes there is nothing else to show.
      if (picks.isNotEmpty) state = AsyncData(picks);
    }
  }

  Future<List<Recipe>> _pick(
    List<Recipe> safe,
    DateTime today, {
    required Set<String> shown,
  }) async {
    final logs = await ref.read(mealLogStoreProvider.future);
    final eatenIds = {
      for (final log in logs)
        if (today.difference(log.date).inDays < _restDays)
          if (log.dish case RecipeDish(:final id)) id,
    };
    final left = await ref.read(todayLeftProvider.future);
    final picks = TodayPicks.ranked(
      safe,
      pantry: ref.read(pantryStoreProvider),
      eatenIds: {...eatenIds, ...shown},
      today: today,
      caloriesLeft: left.calories,
    ).take(TodayPicks.size).toList();
    _save(today, [for (final recipe in picks) recipe.id]);

    return picks;
  }

  List<String> _savedIds(DateTime today) {
    final text = ref.read(localStoreProvider).read(StoreKey.todayPicks);
    if (text == null) return const [];

    final json = jsonDecode(text) as Map<String, Object?>;
    if (json['date'] != today.toIso8601String()) return const [];

    return (json['ids']! as List<Object?>).cast<String>();
  }

  void _save(DateTime today, List<String> ids) {
    final json = {'date': today.toIso8601String(), 'ids': ids};
    unawaited(
      ref.read(localStoreProvider).write(StoreKey.todayPicks, jsonEncode(json)),
    );
  }
}
