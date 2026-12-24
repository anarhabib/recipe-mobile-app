import 'dart:async';

import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/core/utils/swipe_lessons.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'swipe_learned.g.dart';

/// Whether the user has swiped recipe cards often enough. Until then, the card
/// nudges to show that it can be swiped. Saved on the phone.
@Riverpod(keepAlive: true)
class SwipeLearned extends _$SwipeLearned {
  @override
  bool build() => _count >= SwipeLessons.needed;

  int get _count {
    final saved = ref.read(localStoreProvider).read(StoreKey.swipeLearned);

    return SwipeLessons.countIn(saved);
  }

  /// Counts one swipe made with the finger.
  void countSwipe() {
    if (state) return;

    final count = _count + 1;
    unawaited(
      ref.read(localStoreProvider).write(StoreKey.swipeLearned, '$count'),
    );
    state = count >= SwipeLessons.needed;
  }
}
