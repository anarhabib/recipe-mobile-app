import 'dart:async';

import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'remove_learned.g.dart';

/// Whether the user has swiped a row to the left once. Until then, the first
/// row of a list shows how (`SwipeToRemove`). Saved on the phone.
@Riverpod(keepAlive: true)
class RemoveLearned extends _$RemoveLearned {
  @override
  bool build() {
    return ref.watch(localStoreProvider).read(StoreKey.removeLearned) == 'true';
  }

  void markLearned() {
    if (state) return;

    state = true;
    unawaited(
      ref.read(localStoreProvider).write(StoreKey.removeLearned, 'true'),
    );
  }
}
