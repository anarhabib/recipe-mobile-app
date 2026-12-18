import 'dart:async';

import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'welcome_seen.g.dart';

/// Whether the user has finished Welcome once. Saved on the phone, so the
/// router can skip Welcome on the next start.
@Riverpod(keepAlive: true)
class WelcomeSeen extends _$WelcomeSeen {
  @override
  bool build() {
    return ref.watch(localStoreProvider).read(StoreKey.welcomeSeen) == 'true';
  }

  void markSeen() {
    state = true;
    unawaited(ref.read(localStoreProvider).write(StoreKey.welcomeSeen, 'true'));
  }
}
