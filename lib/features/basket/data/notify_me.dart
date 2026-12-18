import 'dart:async';

import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notify_me.g.dart';

/// Whether to tell the user when Wolt Market can be used. Saved on the
/// phone. Nothing sends the message yet: ordering is Phase 7.
@Riverpod(keepAlive: true)
class NotifyMe extends _$NotifyMe {
  @override
  bool build() {
    return ref.watch(localStoreProvider).read(StoreKey.notifyMe) == 'true';
  }

  void toggle() {
    state = !state;
    unawaited(ref.read(localStoreProvider).write(StoreKey.notifyMe, '$state'));
  }
}
