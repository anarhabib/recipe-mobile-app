import 'dart:async';

import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'swipe_learned.g.dart';

/// Whether the user has swiped a recipe card once. Until then, the card
/// nudges to show that it can be swiped. Saved on the phone.
@Riverpod(keepAlive: true)
class SwipeLearned extends _$SwipeLearned {
  @override
  bool build() {
    return ref.watch(localStoreProvider).read(StoreKey.swipeLearned) == 'true';
  }

  void markLearned() {
    if (state) return;

    state = true;
    unawaited(
      ref.read(localStoreProvider).write(StoreKey.swipeLearned, 'true'),
    );
  }
}
