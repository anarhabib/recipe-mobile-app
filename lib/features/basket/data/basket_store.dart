import 'package:mise/core/errors/result.dart';
import 'package:mise/features/basket/data/repositories/basket_repository_provider.dart';
import 'package:mise/features/basket/domain/entities/basket_entry.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'basket_store.g.dart';

/// The one basket of the app. Recipe detail adds to it, the Basket shows
/// it, and the tab bar counts it.
///
/// It is in `data/`, not `presentation/`, so other features may use it.
/// keepAlive, because it must not be forgotten when no screen shows it.
/// Phase 3 also saves every change here.
@Riverpod(keepAlive: true)
class BasketStore extends _$BasketStore {
  @override
  Future<List<BasketEntry>> build() async {
    final result = await ref.watch(basketRepositoryProvider).entries();

    return switch (result) {
      Ok(:final value) => value,
      Err(:final failure) => throw failure,
    };
  }

  /// Adds [entry]. A recipe that is already there is replaced, so adding it
  /// again with other servings doesn't list it twice.
  Future<void> add(BasketEntry entry) async {
    final entries = await future;
    final isNew = entries.every((old) => old.recipeId != entry.recipeId);

    state = AsyncData([
      for (final old in entries)
        if (old.recipeId == entry.recipeId) entry else old,
      if (isNew) entry,
    ]);
  }

  /// Ticks one ingredient of one recipe as bought, or unticks it.
  void toggleBought({required String recipeId, required String ingredientId}) {
    final entries = state.value;
    if (entries == null) return;

    state = AsyncData([
      for (final entry in entries)
        if (entry.recipeId == recipeId)
          entry.withToggled(ingredientId)
        else
          entry,
    ]);
  }
}

/// How many things are still to buy: the number on the basket icons.
@riverpod
int basketCount(Ref ref) {
  final entries = ref.watch(basketStoreProvider).value ?? const [];

  return entries.fold(0, (count, entry) => count + entry.leftCount);
}
