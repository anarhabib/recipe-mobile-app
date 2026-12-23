import 'dart:async';
import 'dart:convert';

import 'package:logging/logging.dart';
import 'package:mise/core/storage/local_store.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/core/sync/sync_row.dart';

/// What the server last had in one table, and for which user. Saved on the
/// phone, so changes made without internet are found later.
class SyncedCopy {
  const new({required this.userId, required this.rows});

  /// A copy that can't be read counts as none. Then everything on the phone
  /// looks new, and nothing is lost.
  factory read(LocalStore store, StoreKey key) {
    final text = store.read(key);
    if (text == null || text.isEmpty) return none;

    try {
      if (jsonDecode(text) case {
        'user': final String userId,
        'rows': final List<Object?> rows,
      }) {
        return SyncedCopy(
          userId: userId,
          rows: rows.whereType<SyncRow>().toList(),
        );
      }
    } on FormatException catch (error) {
      _log.warning('Could not read ${key.name}', error);
    }

    return none;
  }

  /// Nothing was synced yet.
  static const SyncedCopy none = SyncedCopy(userId: null, rows: []);

  static final Logger _log = Logger('SyncedCopy');

  static const List<StoreKey> _keys = [
    StoreKey.syncedFavorites,
    StoreKey.syncedPantry,
    StoreKey.syncedBasket,
    StoreKey.syncedOwnItems,
    StoreKey.syncedMeals,
    StoreKey.syncedMealPlan,
    StoreKey.syncedGoals,
    StoreKey.syncedOwnMeals,
    StoreKey.syncedOwnRecipes,
    // A next account has none of them.
    StoreKey.sentOwnPhotos,
  ];

  final String? userId;
  final List<SyncRow> rows;

  void save(LocalStore store, StoreKey key) {
    final text = jsonEncode({'user': userId, 'rows': rows});

    unawaited(store.write(key, text));
  }

  /// Forgets all copies, after the account was deleted. The lists on the
  /// phone stay, and the next account gets them as a first one does.
  static void forgetAll(LocalStore store) {
    for (final key in _keys) {
      unawaited(store.write(key, ''));
    }
  }
}
