import 'package:mise/core/errors/result.dart';
import 'package:mise/features/basket/data/basket_store.dart';
import 'package:mise/features/basket/data/own_items.dart';
import 'package:mise/features/basket/domain/entities/shopping_item.dart';
import 'package:mise/features/basket/domain/services/shopping_list_builder.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shopping_list.g.dart';

/// The recipes the shopping list takes its amounts from.
@riverpod
Future<List<Recipe>> basketRecipes(Ref ref) async {
  return switch (await ref.watch(recipeRepositoryProvider).recipes()) {
    Ok(:final value) => value,
    // It becomes Riverpod's error state, which the Basket shows.
    Err(:final failure) => throw failure,
  };
}

/// The app's one shopping list, or null until the basket and the recipes are
/// loaded. The Basket shows it and the badges count it, so they always agree.
@riverpod
List<ShoppingItem>? shoppingList(Ref ref) {
  final entries = ref.watch(basketStoreProvider).value;
  final recipes = ref.watch(basketRecipesProvider).value;
  if (entries == null || recipes == null) return null;

  return ShoppingListBuilder.items(entries, recipes);
}

/// How many things are still to buy: the number on the basket icons. An
/// ingredient that three recipes need counts once, and the user's own things
/// count too.
@riverpod
int basketCount(Ref ref) {
  final items = ref.watch(shoppingListProvider);
  final ownItems = ref.watch(ownItemsProvider);
  // Waits for the recipes, so the number doesn't jump.
  if (items == null) return 0;

  return items.where((item) => !item.isBought).length +
      ownItems.where((item) => !item.isBought).length;
}
