import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';

part 'basket_item.freezed.dart';

/// One thing to buy for one recipe.
@freezed
abstract class BasketItem with _$BasketItem {
  const factory({
    required String recipeId,
    required Ingredient ingredient,

    /// In the ingredient's unit, for the servings in the basket.
    required double amount,
    @Default(false) bool isBought,
  }) = _BasketItem;
}
