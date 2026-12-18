import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/basket/domain/entities/basket_item.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';

part 'basket_group.freezed.dart';

/// A recipe in the basket with everything to buy for it, ready to show.
@freezed
abstract class BasketGroup with _$BasketGroup {
  const factory({
    required Recipe recipe,
    required int servings,
    required List<BasketItem> items,
  }) = _BasketGroup;
}
