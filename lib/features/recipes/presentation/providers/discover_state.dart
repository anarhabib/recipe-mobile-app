import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/services/tonight_recipe.dart';

part 'discover_state.freezed.dart';

/// What Discover shows: every kitchen, every recipe, and which kitchen is
/// picked.
@freezed
abstract class DiscoverState with _$DiscoverState {
  const factory({
    required List<Kitchen> kitchens,
    required List<Recipe> recipes,
    required String selectedKitchenId,
  }) = _DiscoverState;

  const new _();

  /// The position of the picked kitchen in [kitchens].
  int get selectedIndex {
    final index = kitchens.indexWhere(
      (kitchen) => kitchen.id == selectedKitchenId,
    );

    return index < 0 ? 0 : index;
  }

  Kitchen get selectedKitchen => kitchens[selectedIndex];

  /// Tonight's recipe from the picked kitchen, or null when it has none.
  Recipe? get tonight => recipeFor(selectedKitchenId);

  /// Tonight's recipe from the kitchen with [kitchenId].
  Recipe? recipeFor(String kitchenId) => TonightRecipe.pick(recipes, kitchenId);
}
