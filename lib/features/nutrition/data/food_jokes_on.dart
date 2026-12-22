import 'dart:async';

import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'food_jokes_on.g.dart';

/// Whether the app jokes about a meal that isn't healthy. On until the user
/// turns it off. Saved on the phone.
///
/// It never asks for permission: the phone jokes only when `GoalNoticesOn`
/// is on too.
@Riverpod(keepAlive: true)
class FoodJokesOn extends _$FoodJokesOn {
  @override
  bool build() {
    return ref.watch(localStoreProvider).read(StoreKey.foodJokes) != 'false';
  }

  void toggle() {
    state = !state;
    unawaited(ref.read(localStoreProvider).write(StoreKey.foodJokes, '$state'));
  }
}
