import 'dart:async';
import 'dart:convert';

import 'package:logging/logging.dart';
import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pantry_store.g.dart';

/// The ids of the ingredients the user has at home, without amounts. Saved
/// on the phone.
///
/// It is in `data/`, not `presentation/`, so other features may use it.
@Riverpod(keepAlive: true)
class PantryStore extends _$PantryStore {
  @override
  Set<String> build() {
    final saved = ref.watch(localStoreProvider).read(StoreKey.pantry);
    if (saved == null) return const {};

    try {
      final ids = jsonDecode(saved);

      return ids is List<Object?> ? ids.whereType<String>().toSet() : const {};
    } on FormatException catch (error) {
      Logger('PantryStore').warning('Could not read the pantry', error);

      return const {};
    }
  }

  /// Puts the ingredient into the pantry, or takes it out.
  void toggle(String ingredientId) {
    final ids = {...state};
    if (!ids.remove(ingredientId)) ids.add(ingredientId);

    _save(ids);
  }

  void addAll(Set<String> ingredientIds) {
    _save({...state, ...ingredientIds});
  }

  /// Takes over the list from the account.
  void replaceAll(Set<String> ingredientIds) => _save(ingredientIds);

  void _save(Set<String> ids) {
    state = ids;
    unawaited(
      ref
          .read(localStoreProvider)
          .write(StoreKey.pantry, jsonEncode(ids.toList())),
    );
  }
}
