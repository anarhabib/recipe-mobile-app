import 'dart:async';

import 'package:nush/core/errors/result.dart';
import 'package:nush/core/utils/clock.dart';
import 'package:nush/core/utils/today.dart';
import 'package:nush/features/nutrition/data/repositories/meal_log_repository_provider.dart';
import 'package:nush/features/nutrition/domain/entities/meal_dish.dart';
import 'package:nush/features/nutrition/domain/entities/meal_log.dart';
import 'package:nush/features/nutrition/domain/entities/meal_slot.dart';
import 'package:nush/features/nutrition/domain/services/meal_slot_picker.dart';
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

  /// Writes down [amount] of a single food, in its own unit. It is eaten
  /// between meals, so it is a snack at any hour.
  Future<void> logFoodNow(String ingredientId, double amount) {
    return _logNow(MealDish.food(ingredientId), amount, slot: MealSlot.snack);
  }

  /// Puts [changed] in [log]'s place.
  void change(MealLog log, MealLog changed) {
    final logs = state.value;
    final index = logs?.indexOf(log) ?? -1;
    if (logs == null || index < 0) return;

    _update([...logs]..[index] = changed);
  }

  Future<void> _logNow(MealDish dish, double servings, {MealSlot? slot}) async {
    final now = ref.read(clockProvider)();
    // The app may have been open since yesterday.
    ref.invalidate(todayProvider);

    final log = MealLog(
      date: DateTime(now.year, now.month, now.day),
      slot: slot ?? MealSlotPicker.at(now),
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
