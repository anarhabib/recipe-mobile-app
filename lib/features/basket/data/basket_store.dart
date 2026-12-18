import 'dart:async';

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
/// Every change is saved on the phone.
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
  /// again with other servings doesn't list it twice. What was bought stays
  /// ticked where that is still right.
  Future<void> add(BasketEntry entry) async {
    final entries = await future;
    final isNew = entries.every((old) => old.recipeId != entry.recipeId);

    _update([
      for (final old in entries)
        if (old.recipeId == entry.recipeId) entry.keepingBoughtOf(old) else old,
      if (isNew) entry,
    ]);
  }

  /// Ticks one ingredient of one recipe as bought, or unticks it.
  void toggleBought({required String recipeId, required String ingredientId}) {
    final entries = state.value;
    if (entries == null) return;

    _update([
      for (final entry in entries)
        if (entry.recipeId == recipeId)
          entry.withToggled(ingredientId)
        else
          entry,
    ]);
  }

  /// Shows [entries] at once and saves them in the background. The
  /// repository logs a save that fails.
  void _update(List<BasketEntry> entries) {
    state = AsyncData(entries);
    unawaited(ref.read(basketRepositoryProvider).save(entries));
  }
}

/// How many things are still to buy: the number on the basket icons.
@riverpod
int basketCount(Ref ref) {
  final entries = ref.watch(basketStoreProvider).value ?? const [];

  return entries.fold(0, (count, entry) => count + entry.leftCount);
}
