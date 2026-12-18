import 'package:freezed_annotation/freezed_annotation.dart';

part 'basket_entry.freezed.dart';

/// One recipe in the basket as it is stored: which of its ingredients to
/// buy, for how many people, and which are bought already. The amounts are
/// not stored; they come from the recipe.
@freezed
abstract class BasketEntry with _$BasketEntry {
  const factory({
    required String recipeId,
    required int servings,
    required List<String> ingredientIds,

    /// The ticked ones of [ingredientIds].
    @Default(<String>{}) Set<String> boughtIds,
  }) = _BasketEntry;

  const new _();

  /// How many ingredients are still to buy.
  int get leftCount => ingredientIds.length - boughtIds.length;

  /// Ticks [ingredientId] as bought, or unticks it.
  BasketEntry withToggled(String ingredientId) {
    final bought = {...boughtIds};
    if (!bought.remove(ingredientId)) bought.add(ingredientId);

    return copyWith(boughtIds: bought);
  }
}
