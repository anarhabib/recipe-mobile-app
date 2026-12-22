import 'dart:async';

import 'package:mise/core/errors/result.dart';
import 'package:mise/core/utils/clock.dart';
import 'package:mise/core/utils/today.dart';
import 'package:mise/features/nutrition/data/repositories/meal_log_repository_provider.dart';
import 'package:mise/features/nutrition/domain/entities/meal_dish.dart';
import 'package:mise/features/nutrition/domain/entities/meal_log.dart';
import 'package:mise/features/nutrition/domain/services/meal_slot_picker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'meal_log_store.g.dart';

/// Every meal in the diary. Recipe detail, How to make and own meals add to
/// it, and the Diary shows it.
///
/// It is in `data/`, not `presentation/`, so other features may use it.
/// Every change is saved on the phone.
@Riverpod(keepAlive: true)
class MealLogStore extends _$MealLogStore {
  @override
  Future<List<MealLog>> build() async {
    final result = await ref.watch(mealLogRepositoryProvider).logs();

    return switch (result) {
      Ok(:final value) => value,
      Err(:final failure) => throw failure,
    };
  }

  /// Writes down a recipe as eaten now, one serving if nothing else is
  /// said. The hour decides whether it is breakfast, lunch, dinner or a
  /// snack.
  Future<void> logNow(String recipeId, {double servings = 1}) {
    return _logNow(MealDish.recipe(recipeId), servings);
  }

  /// The same for the user's own meal with [ownMealId].
  Future<void> logOwnNow(String ownMealId, {double servings = 1}) {
    return _logNow(MealDish.own(ownMealId), servings);
  }

  Future<void> _logNow(MealDish dish, double servings) async {
    final now = ref.read(clockProvider)();
    // The app may have been open since yesterday.
    ref.invalidate(todayProvider);

    final log = MealLog(
      date: DateTime(now.year, now.month, now.day),
      slot: MealSlotPicker.at(now),
      dish: dish,
      servings: servings,
    );
    _update([...await future, log]);
  }

  /// Takes [log] out. Of two equal meals, only one goes.
  void remove(MealLog log) {
    final logs = state.value;
    if (logs == null) return;

    _update([...logs]..remove(log));
  }

  /// Takes over the list from the account.
  void replaceAll(List<MealLog> logs) => _update(logs);

  /// Shows [logs] at once and saves them in the background. The repository
  /// logs a save that fails.
  void _update(List<MealLog> logs) {
    state = AsyncData(logs);
    unawaited(ref.read(mealLogRepositoryProvider).save(logs));
  }
}
