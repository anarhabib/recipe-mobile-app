import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/features/nutrition/data/goal_notifier_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'goal_notices_on.g.dart';

/// Whether the phone tells about the calorie goal. Saved on the phone.
@Riverpod(keepAlive: true)
class GoalNoticesOn extends _$GoalNoticesOn {
  @override
  bool build() => _saved == 'true';

  String? get _saved {
    return ref.read(localStoreProvider).read(StoreKey.goalNotices);
  }

  /// Turns the notices on with the first own goals. Someone who turned them
  /// off isn't asked again.
  Future<void> turnOnFirstTime() async {
    if (_saved == null) await toggle();
  }

  /// Turning on asks for permission, and stays off without it.
  Future<void> toggle() async {
    final isOn =
        !state && await ref.read(phoneGoalNoticesProvider).askPermission();

    state = isOn;
    await ref.read(localStoreProvider).write(StoreKey.goalNotices, '$isOn');
  }
}
