import 'dart:async';
import 'dart:convert';

import 'package:logging/logging.dart';
import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/core/utils/clock.dart';
import 'package:mise/features/pantry/data/pantry_item_json.dart';
import 'package:mise/features/pantry/domain/entities/pantry_item.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pantry_store.g.dart';

/// The ingredients the user has at home, by id, without amounts. Saved on
/// the phone.
///
/// It is in `data/`, not `presentation/`, so other features may use it.
@Riverpod(keepAlive: true)
class PantryStore extends _$PantryStore {
  @override
  Map<String, PantryItem> build() {
    final saved = ref.watch(localStoreProvider).read(StoreKey.pantry);
    if (saved == null) return const {};

    try {
      final json = jsonDecode(saved);
      if (json is! List<Object?>) return const {};

      return {
        for (final item in json.map(PantryItemJson.read).nonNulls)
          item.id: item,
      };
    } on FormatException catch (error) {
      Logger('PantryStore').warning('Could not read the pantry', error);

      return const {};
    }
  }

  /// Puts the ingredient into the pantry, or takes it out.
  void toggle(String ingredientId) {
    state.containsKey(ingredientId)
        ? remove(ingredientId)
        : addAll({ingredientId});
  }

  /// Puts them in. What was running low is full again, and counts as new.
  void addAll(Set<String> ingredientIds) {
    final now = ref.read(clockProvider)().toUtc();

    _save({
      ...state,
      for (final id in ingredientIds)
        if (state[id]?.isLow ?? true)
          id: PantryItem(id: id, addedAt: now, place: state[id]?.place),
    });
  }

  void remove(String ingredientId) {
    _save({...state}..remove(ingredientId));
  }

  void setLow(String ingredientId, {required bool isLow}) {
    final item = state[ingredientId];
    if (item == null) return;

    _save({...state, ingredientId: item.copyWith(isLow: isLow)});
  }

  void setPlace(String ingredientId, PantryPlace place) {
    final item = state[ingredientId];
    if (item == null) return;

    _save({...state, ingredientId: item.copyWith(place: place)});
  }

  /// Takes over the list from the account.
  void replaceAll(Map<String, PantryItem> items) => _save(items);

  void _save(Map<String, PantryItem> items) {
    state = items;
    final json = [for (final item in items.values) PantryItemJson.write(item)];

    unawaited(
      ref.read(localStoreProvider).write(StoreKey.pantry, jsonEncode(json)),
    );
  }
}
