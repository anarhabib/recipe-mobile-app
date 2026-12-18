import 'package:mise/core/errors/result.dart';
import 'package:mise/features/basket/data/basket_store.dart';
import 'package:mise/features/basket/data/notify_me.dart';
import 'package:mise/features/basket/domain/entities/basket_item.dart';
import 'package:mise/features/basket/domain/services/shopping_list_builder.dart';
import 'package:mise/features/basket/presentation/providers/basket_state.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'basket_controller.g.dart';

/// Turns the app's basket into a shopping list for the screen.
@riverpod
class BasketController extends _$BasketController {
  @override
  Future<BasketState> build() async {
    final repository = ref.watch(recipeRepositoryProvider);
    final recipes = switch (await repository.recipes()) {
      Ok(:final value) => value,
      // It becomes Riverpod's error state, which the screen shows.
      Err(:final failure) => throw failure,
    };

    // Listens instead of watching: watching would load everything again,
    // and forget the switch, at every tick.
    ref.listen(basketStoreProvider, (_, next) {
      final entries = next.value;
      final current = state.value;
      if (entries == null || current == null) return;

      state = AsyncData(
        current.withGroups(ShoppingListBuilder.groups(entries, recipes)),
      );
    });
    final entries = await ref.read(basketStoreProvider.future);

    return BasketState(
      groups: ShoppingListBuilder.groups(entries, recipes),
      notifyMe: ref.read(notifyMeProvider),
    );
  }

  /// Ticks [item] as bought, or unticks it.
  void toggleBought(BasketItem item) {
    ref
        .read(basketStoreProvider.notifier)
        .toggleBought(
          recipeId: item.recipeId,
          ingredientId: item.ingredient.id,
        );
  }

  void toggleNotifyMe() {
    final current = state.value;
    if (current == null) return;

    ref.read(notifyMeProvider.notifier).toggle();
    state = AsyncData(current.copyWith(notifyMe: ref.read(notifyMeProvider)));
  }
}
