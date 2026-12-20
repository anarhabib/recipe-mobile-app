import 'dart:async';

import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'healthy_only.g.dart';

/// Whether Discover and search offer only healthy dishes (`HealthyCheck`).
/// Off until the user turns it on. Saved on the phone.
@Riverpod(keepAlive: true)
class HealthyOnly extends _$HealthyOnly {
  @override
  bool build() {
    return ref.watch(localStoreProvider).read(StoreKey.healthyOnly) == 'true';
  }

  void toggle() {
    state = !state;
    unawaited(
      ref.read(localStoreProvider).write(StoreKey.healthyOnly, '$state'),
    );
  }
}
