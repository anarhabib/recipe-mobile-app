import 'dart:async';

import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/core/utils/swipe_lessons.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'remove_learned.g.dart';

/// Whether the user has swiped rows to the left often enough. Until then, the
/// first row of a list shows how (`SwipeToRemove`). Saved on the phone.
@Riverpod(keepAlive: true)
class RemoveLearned extends _$RemoveLearned {
  @override
  bool build() => _count >= SwipeLessons.needed;

  int get _count {
    final saved = ref.read(localStoreProvider).read(StoreKey.removeLearned);

    return SwipeLessons.countIn(saved);
  }

  /// Counts one swipe made with the finger.
  void countSwipe() {
    if (state) return;

    final count = _count + 1;
    unawaited(
      ref.read(localStoreProvider).write(StoreKey.removeLearned, '$count'),
    );
    state = count >= SwipeLessons.needed;
  }
}
