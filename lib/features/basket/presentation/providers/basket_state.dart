import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/basket/domain/entities/shopping_item.dart';

part 'basket_state.freezed.dart';

/// What the Basket shows: the shopping list with its ticks, and the Wolt
/// switch. `BasketStore` and `NotifyMe` save them.
@freezed
abstract class BasketState with _$BasketState {
  const factory({
    required List<ShoppingItem> items,

    /// Ingredient ids the user keeps in the pantry.
    @Default(<String>{}) Set<String> pantryIds,

    /// Whether the count last went up, so its number swaps upward.
    @Default(false) bool leftRose,

    /// Tell the user when Wolt Market can be used.
    @Default(false) bool notifyMe,
  }) = _BasketState;

  const new _();

  /// How many items are still to buy.
  int get leftCount => items.where((item) => !item.isBought).length;

  /// How many recipes the list is for.
  int get recipeCount {
    return items
        .expand((item) => item.recipes)
        .map((it) => it.id)
        .toSet()
        .length;
  }

  /// The bought things the pantry doesn't know yet, which the screen offers
  /// to keep there.
  Set<String> get newAtHomeIds {
    return {
      for (final item in items)
        if (item.isBought) item.ingredient.id,
    }.difference(pantryIds);
  }

  /// The same screen with a changed shopping list.
  BasketState withItems(List<ShoppingItem> items) {
    final changed = copyWith(items: items);

    return changed.copyWith(leftRose: changed.leftCount > leftCount);
  }
}
