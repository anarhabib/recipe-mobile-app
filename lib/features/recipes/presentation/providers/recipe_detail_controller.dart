import 'dart:async';

import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/basket/data/basket_store.dart';
import 'package:mise/features/basket/domain/entities/basket_entry.dart';
import 'package:mise/features/nutrition/data/meal_log_store.dart';
import 'package:mise/features/own_recipes/data/recipes_with_own.dart';
import 'package:mise/features/pantry/data/pantry_ids.dart';
import 'package:mise/features/pantry/data/pantry_store.dart';
import 'package:mise/features/recipes/domain/services/recipe_start.dart';
import 'package:mise/features/recipes/presentation/providers/recipe_detail_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'recipe_detail_controller.g.dart';

/// Loads one recipe for Recipe detail and keeps what the user changes on
/// it: servings, ingredients at home, and the basket button.
///
/// One controller per recipe id. It is dropped when the screen closes. The
/// next visit starts from what is saved: the recipe's place in the basket,
/// or else the pantry.
@riverpod
class RecipeDetailController extends _$RecipeDetailController {
  @override
  Future<RecipeDetailState> build(String recipeId) async {
    final repository = ref.watch(recipesWithOwnProvider);
    final recipe = _valueOf(await repository.recipeById(recipeId));
    // Not waited for: How to make then opens at once, also without internet.
    unawaited(repository.recipeSteps(recipeId));
    final kitchens = _valueOf(await repository.kitchens());

    final kitchen = kitchens
        .where((kitchen) => kitchen.id == recipe.kitchenId)
        .firstOrNull;
    if (kitchen == null) {
      throw DataFailure(StateError('No kitchen ${recipe.kitchenId}'));
    }

    // Read, not watched: this screen changes both, and watching would load
    // everything again at every change.
    final entries = await ref.read(basketStoreProvider.future);
    final pantryIds = ref.read(pantryIdsProvider);
    final start = RecipeStart.of(recipe, pantryIds: pantryIds, basket: entries);

    return RecipeDetailState(
      recipe: recipe,
      kitchen: kitchen,
      servings: start.servings,
      haveIds: start.haveIds,
      pantryIds: pantryIds,
      inBasket: start.inBasket,
    );
  }

  void addServing() {
    final current = state.value;
    if (current == null || !current.canAddServing) return;

    state = AsyncData(
      current.copyWith(
        servings: current.servings + 1,
        servingsRose: true,
        inBasket: false,
      ),
    );
  }

  void removeServing() {
    final current = state.value;
    if (current == null || !current.canRemoveServing) return;

    state = AsyncData(
      current.copyWith(
        servings: current.servings - 1,
        servingsRose: false,
        inBasket: false,
      ),
    );
  }

  /// Ticks the ingredient with [ingredientId] as at home, or unticks it.
  void toggleHave(String ingredientId) {
    final current = state.value;
    if (current == null) return;

    final haveIds = {...current.haveIds};
    if (!haveIds.remove(ingredientId)) haveIds.add(ingredientId);

    state = AsyncData(current.copyWith(haveIds: haveIds, inBasket: false));
  }

  /// Keeps the newly ticked ingredients in the pantry, so every recipe
  /// starts with them ticked.
  void keepInPantry() {
    final current = state.value;
    if (current == null) return;

    ref.read(pantryStoreProvider.notifier).addAll(current.newAtHomeIds);
    state = AsyncData(current.copyWith(pantryIds: ref.read(pantryIdsProvider)));
  }

  /// Puts the missing ingredients into the basket, for the picked servings.
  /// Changing anything after that offers to add them again, which replaces
  /// what is in the basket.
  Future<void> addMissingToBasket() async {
    final current = state.value;
    if (current == null || current.missingCount == 0) return;

    state = AsyncData(current.copyWith(inBasket: true));
    await ref
        .read(basketStoreProvider.notifier)
        .add(
          BasketEntry(
            recipeId: current.recipe.id,
            servings: current.servings,
            ingredientIds: [
              for (final line in current.missing) line.ingredient.id,
            ],
          ),
        );
  }

  /// Writes one serving into the diary, whatever the stepper says: that is
  /// how many people it is cooked for, not how much one person eats.
  Future<void> logMeal() async {
    final current = state.value;
    if (current == null || current.inDiary) return;

    state = AsyncData(current.copyWith(inDiary: true));
    await ref.read(mealLogStoreProvider.notifier).logNow(current.recipe.id);
  }

  // A failure becomes Riverpod's error state, which the screen shows.
  static T _valueOf<T>(Result<T> result) {
    return switch (result) {
      Ok(:final value) => value,
      Err(:final failure) => throw failure,
    };
  }
}
