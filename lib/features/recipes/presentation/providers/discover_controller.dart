import 'dart:async';

import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/features/nutrition/data/today_left.dart';
import 'package:nush/features/pantry/data/pantry_ids.dart';
import 'package:nush/features/pantry/data/pantry_store.dart';
import 'package:nush/features/recipes/data/food_preferences_store.dart';
import 'package:nush/features/recipes/data/healthy_only.dart';
import 'package:nush/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:nush/features/recipes/domain/entities/food_preferences.dart';
import 'package:nush/features/recipes/domain/entities/meal_category.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';
import 'package:nush/features/recipes/presentation/providers/discover_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'discover_controller.g.dart';

/// Loads the kitchens and recipes for Discover and remembers the picked
/// meal category and kitchen.
@riverpod
class DiscoverController extends _$DiscoverController {
  @override
  Future<DiscoverState> build() async {
    // Listened to, not watched: watching would load everything again and
    // forget the picked category at every change.
    ref
      // The store, not pantryIds: a derived provider may recompute during a
      // build, where this state can't be changed.
      ..listen(pantryStoreProvider, (_, items) {
        _usePantry(items.keys.toSet());
      })
      ..listen(healthyOnlyProvider, (_, isOn) => _useHealthyOnly(isOn: isOn))
      ..listen(foodPreferencesStoreProvider, (_, preferences) {
        _usePreferences(preferences);
      })
      // Coming back to Discover brings the news while the screen is being
      // built, and nothing may change then. So it waits until after that.
      ..listen(
        todayLeftProvider,
        (_, left) => unawaited(Future.microtask(() => _useLeft(left.value))),
      );

    final repository = ref.watch(recipeRepositoryProvider);
    final kitchens = _valueOf(await repository.kitchens());
    final recipes = _valueOf(await repository.recipes());

    if (kitchens.isEmpty) {
      throw DataFailure(StateError('The data has no kitchens'));
    }

    return DiscoverState(
      kitchens: kitchens,
      recipes: recipes,
      selectedKitchenId: kitchens.first.id,
      pantryIds: ref.read(pantryIdsProvider),
      healthyOnly: ref.read(healthyOnlyProvider),
      preferences: ref.read(foodPreferencesStoreProvider),
      left: ref.read(todayLeftProvider).value,
    );
  }

  void _usePantry(Set<String> ids) {
    final current = state.value;
    if (current == null) return;

    state = AsyncData(current.copyWith(pantryIds: ids));
  }

  void _useHealthyOnly({required bool isOn}) {
    final current = state.value;
    if (current == null) return;

    _narrow(current.copyWith(healthyOnly: isOn));
  }

  void _usePreferences(FoodPreferences preferences) {
    final current = state.value;
    if (current == null) return;

    _narrow(current.copyWith(preferences: preferences));
  }

  // Closes the picked category when nothing in it is offered any more.
  void _narrow(DiscoverState next) {
    // Sweets, for example, have no healthy dish and leave the row.
    // Friends aren't in this state: the screen adds them.
    final isOffered =
        next.category == .friends ||
        next.offeredCategories.contains(next.category);

    state = AsyncData(isOffered ? next : next.copyWith(category: .bowl));
  }

  void _useLeft(Nutrition? left) {
    if (!ref.mounted) return;

    final current = state.value;
    if (current == null || left == null) return;

    state = AsyncData(current.copyWith(left: left));
  }

  /// Shows the recipes of [category].
  void selectCategory(MealCategory category) {
    final current = state.value;
    if (current == null) return;

    state = AsyncData(current.copyWith(category: category));
  }

  /// Shows the recipes of the kitchen with [kitchenId], under Mətbəxlər.
  void selectKitchen(String kitchenId) {
    final current = state.value;
    if (current == null) return;

    state = AsyncData(current.copyWith(selectedKitchenId: kitchenId));
  }

  // A failure becomes Riverpod's error state, which the screen shows.
  static T _valueOf<T>(Result<T> result) {
    return switch (result) {
      Ok(:final value) => value,
      Err(:final failure) => throw failure,
    };
  }
}
