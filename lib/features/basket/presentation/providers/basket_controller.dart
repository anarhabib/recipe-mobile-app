import 'dart:async';

import 'package:nush/features/basket/data/basket_store.dart';
import 'package:nush/features/basket/data/own_items.dart';
import 'package:nush/features/basket/data/shopping_list.dart';
import 'package:nush/features/basket/domain/entities/own_item.dart';
import 'package:nush/features/basket/domain/entities/shopping_item.dart';
import 'package:nush/features/basket/presentation/providers/basket_state.dart';
import 'package:nush/features/pantry/data/low_items.dart';
import 'package:nush/features/pantry/data/pantry_ids.dart';
import 'package:nush/features/pantry/data/pantry_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'basket_controller.g.dart';

/// Shows the app's shopping list, and what to do with it.
@riverpod
class BasketController extends _$BasketController {
  @override
  Future<BasketState> build() async {
    // Listens instead of watching: watching would load everything again,
    // and forget the last change, at every tick.
    ref
      ..listen(shoppingListProvider, (_, items) {
        final current = state.value;
        if (items == null || current == null) return;

        state = AsyncData(current.withItems(items: items));
      })
      ..listen(ownItemsProvider, (_, ownItems) {
        final current = state.value;
        if (current == null) return;

        state = AsyncData(current.withItems(ownItems: ownItems));
      })
      // The store, not pantryIds, as in `DiscoverController`.
      ..listen(pantryStoreProvider, (_, items) {
        final current = state.value;
        if (current == null) return;

        state = AsyncData(current.copyWith(pantryIds: items.keys.toSet()));
      });

    await ref.watch(basketRecipesProvider.future);
    await ref.read(basketStoreProvider.future);

    return BasketState(
      items: ref.read(shoppingListProvider) ?? const [],
      ownItems: ref.read(ownItemsProvider),
      pantryIds: ref.read(pantryIdsProvider),
    );
  }

  /// Ticks [item] as bought, or unticks it.
  void toggleBought(ShoppingItem item) {
    ref
        .read(basketStoreProvider.notifier)
        .setBought(item.ingredient.id, isBought: !item.isBought);
  }

  /// Takes [item] off the list.
  void remove(ShoppingItem item) {
    ref.read(basketStoreProvider.notifier).removeIngredient(item.ingredient.id);
  }

  /// Empties the whole list: the recipes' things and the user's own. The
  /// pantry is not touched.
  void clear() {
    ref.read(basketStoreProvider.notifier).clear();
    ref.read(ownItemsProvider.notifier).clear();
  }

  /// Puts something the user typed on the list.
  void addOwn(String text) => ref.read(ownItemsProvider.notifier).add(text);

  /// Ticks one of the user's own things as bought, or unticks it.
  /// Buying what was running low at home fills it up.
  void toggleOwn(OwnItem item) {
    ref.read(ownItemsProvider.notifier).toggle(item);
    if (!item.isBought) {
      unawaited(ref.read(lowItemsProvider).restockNamed(item.name));
    }
  }

  void removeOwn(OwnItem item) {
    ref.read(ownItemsProvider.notifier).remove(item);
  }

  /// Keeps what was bought in the pantry, so the next recipes start with it
  /// ticked as at home.
  void keepBoughtAtHome() {
    final current = state.value;
    if (current == null) return;

    ref.read(pantryStoreProvider.notifier).addAll(current.newAtHomeIds);
  }
}
