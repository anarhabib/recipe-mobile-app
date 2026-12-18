import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/basket/domain/entities/basket_group.dart';

part 'basket_state.freezed.dart';

/// What the Basket shows: the shopping list with its ticks, and the Wolt
/// switch. Nothing here is saved yet; Phase 3 stores it.
@freezed
abstract class BasketState with _$BasketState {
  const factory({
    required List<BasketGroup> groups,

    /// Whether the count last went up, so its number swaps upward.
    @Default(false) bool leftRose,

    /// Tell the user when Wolt Market can be used.
    @Default(false) bool notifyMe,
  }) = _BasketState;

  const new _();

  /// How many items are still to buy.
  int get leftCount {
    return groups
        .expand((group) => group.items)
        .where((item) => !item.isBought)
        .length;
  }

  /// The same screen with a changed shopping list.
  BasketState withGroups(List<BasketGroup> groups) {
    final changed = copyWith(groups: groups);

    return changed.copyWith(leftRose: changed.leftCount > leftCount);
  }
}
