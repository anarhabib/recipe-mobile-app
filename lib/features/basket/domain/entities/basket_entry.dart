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

  /// Whether everything is bought, so this shopping is over.
  bool get isFinished => leftCount == 0;

  /// This entry with the ticks of [old], the same recipe's entry it
  /// replaces, so changing the list doesn't forget what was bought.
  ///
  /// Nothing is kept when the shopping was over or when it is now for more
  /// people: then more of everything has to be bought.
  BasketEntry keepingBoughtOf(BasketEntry old) {
    if (old.isFinished || servings > old.servings) return this;

    return copyWith(
      boughtIds: old.boughtIds.intersection(ingredientIds.toSet()),
    );
  }

  /// This entry without [ingredientId], which is no longer to be bought.
  BasketEntry without(String ingredientId) {
    if (!ingredientIds.contains(ingredientId)) return this;

    return copyWith(
      ingredientIds: [
        for (final id in ingredientIds)
          if (id != ingredientId) id,
      ],
      boughtIds: boughtIds.difference({ingredientId}),
    );
  }

  /// Ticks [ingredientId] as bought, or unticks it. Nothing changes when
  /// this recipe doesn't need it.
  BasketEntry withBought(String ingredientId, {required bool isBought}) {
    if (!ingredientIds.contains(ingredientId)) return this;

    final others = boughtIds.difference({ingredientId});

    return copyWith(boughtIds: isBought ? {...others, ingredientId} : others);
  }
}
