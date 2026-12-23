import 'dart:async';

import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'exact_alarm_asked.g.dart';

/// Whether the app has asked for exact timer alarms. It asks only once.
@Riverpod(keepAlive: true)
class ExactAlarmAsked extends _$ExactAlarmAsked {
  @override
  bool build() {
    final saved = ref.watch(localStoreProvider).read(StoreKey.exactAlarmAsked);

    return saved == 'true';
  }

  void markAsked() {
    state = true;
    unawaited(
      ref.read(localStoreProvider).write(StoreKey.exactAlarmAsked, 'true'),
    );
  }
}
