import 'dart:async';

import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/nutrition/data/today_left.dart';
import 'package:mise/features/pantry/data/pantry_ids.dart';
import 'package:mise/features/pantry/data/pantry_store.dart';
import 'package:mise/features/recipes/data/healthy_only.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:mise/features/recipes/domain/entities/meal_category.dart';
import 'package:mise/features/recipes/domain/entities/nutrition.dart';
import 'package:mise/features/recipes/presentation/providers/discover_state.dart';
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

    final next = current.copyWith(healthyOnly: isOn);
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
