import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/basket/domain/entities/purchase.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';

part 'shopping_item.freezed.dart';

/// One ingredient on the shopping list, for all recipes that need it.
@freezed
abstract class ShoppingItem with _$ShoppingItem {
  const factory({
    required Ingredient ingredient,

    /// What the recipes need together, in the ingredient's unit, rounded for
    /// the cook.
    required double needed,
    required Purchase purchase,
    required List<Recipe> recipes,
    @Default(false) bool isBought,
  }) = _ShoppingItem;
}
