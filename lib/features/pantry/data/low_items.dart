import 'package:mise/core/errors/result.dart';
import 'package:mise/features/basket/data/own_items.dart';
import 'package:mise/features/pantry/data/pantry_store.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'low_items.g.dart';

/// What is running low goes to the shopping list under its name, and comes
/// back to the pantry when it is ticked there.
@Riverpod(keepAlive: true)
LowItems lowItems(Ref ref) => LowItems(ref);

class LowItems {
  const new(this._ref);

  final Ref _ref;

  void mark(String ingredientId, String name) {
    _ref.read(pantryStoreProvider.notifier).setLow(ingredientId, isLow: true);
    _ref.read(ownItemsProvider.notifier).add(name);
  }

  /// Takes it off the list again, unless it was bought there already.
  void unmark(String ingredientId, String name) {
    _ref.read(pantryStoreProvider.notifier).setLow(ingredientId, isLow: false);
    for (final item in _ref.read(ownItemsProvider)) {
      if (item.isNamed(name) && !item.isBought) {
        _ref.read(ownItemsProvider.notifier).remove(item);
      }
    }
  }

  /// Fills up what is running low and is called [name] in any language.
  Future<void> restockNamed(String name) async {
    final result = await _ref.read(recipeRepositoryProvider).ingredients();
    if (result case Ok(:final value)) {
      final pantry = _ref.read(pantryStoreProvider);
      final ids = {
        for (final ingredient in value)
          if ((pantry[ingredient.id]?.isLow ?? false) &&
              _isNamed(ingredient, name))
            ingredient.id,
      };

      if (ids.isNotEmpty) _ref.read(pantryStoreProvider.notifier).addAll(ids);
    }
  }

  static bool _isNamed(Ingredient ingredient, String name) {
    return ['az', 'ru', 'en'].any(
      (code) =>
          ingredient.name.resolve(code).toLowerCase() == name.toLowerCase(),
    );
  }
}
