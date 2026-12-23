import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/flags/current_plan.dart';
import 'package:nush/core/flags/feature.dart';
import 'package:nush/core/flags/feature_access.dart';
import 'package:nush/core/flags/feature_flags.dart';
import 'package:nush/core/flags/flag_source.dart';
import 'package:nush/core/flags/user_plan.dart';
import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';

Map<String, Object?> _row({
  String key = 'ordering',
  bool enabled = true,
  String plan = 'free',
}) {
  return {
    'key': key,
    'enabled': enabled,
    'plan_required': plan,
    'min_app_version': null,
  };
}

/// One container is one start of the app, and the shared store is the phone.
void main() {
  late MemoryLocalStore phone;

  setUp(() => phone = MemoryLocalStore());

  ProviderContainer startApp(
    FlagSource server, {
    UserPlan plan = UserPlan.free,
  }) {
    final container = ProviderContainer.test(
      overrides: [
        localStoreProvider.overrideWithValue(phone),
        flagSourceProvider.overrideWithValue(server),
        currentPlanProvider.overrideWithValue(plan),
      ],
    );

    // The first question starts the download.
    return container..read(featureFlagsProvider);
  }

  FeatureAccess ordering(ProviderContainer app) {
    return app.read(featureFlagsProvider).accessTo(Feature.ordering);
  }

  Future<Never> offline() async => throw const SocketException('No internet');

  test('a first start without internet has everything off', () async {
    final app = startApp(offline);
    await pumpEventQueue();

    expect(ordering(app), FeatureAccess.off);
    expect(app.read(featureFlagsProvider).isOn(Feature.ordering), isFalse);
  });

  test("the server's answer is used at once", () async {
    final app = startApp(() async => [_row()]);
    expect(ordering(app), FeatureAccess.off);

    await pumpEventQueue();

    expect(ordering(app), FeatureAccess.on);
  });

  test('the last answer is there at the next start, also offline', () async {
    startApp(() async => [_row()]);
    await pumpEventQueue();

    final app = startApp(offline);
    expect(ordering(app), FeatureAccess.on);

    await pumpEventQueue();
    expect(ordering(app), FeatureAccess.on);
  });

  test('a feature can be switched off again, or lose its row', () async {
    for (final answer in [
      [_row(enabled: false)],
      <Map<String, Object?>>[],
    ]) {
      startApp(() async => [_row()]);
      await pumpEventQueue();

      final app = startApp(() async => answer);
      await pumpEventQueue();

      expect(ordering(app), FeatureAccess.off);
    }
  });

  test("the user's plan opens a Plus feature", () async {
    Future<List<Map<String, Object?>>> server() async => [_row(plan: 'plus')];
    final free = startApp(server);
    final plus = startApp(server, plan: UserPlan.plus);
    await pumpEventQueue();

    expect(ordering(free), FeatureAccess.needsPlus);
    expect(ordering(plus), FeatureAccess.on);
  });

  test("rows this app can't read don't disturb the others", () async {
    final app = startApp(
      () async => [
        _row(key: 'from_a_newer_app'),
        _row(plan: 'gold'),
        {'key': 'broken'},
        _row(),
      ],
    );
    await pumpEventQueue();

    expect(ordering(app), FeatureAccess.on);
  });

  test('a plan this app does not know keeps the feature off', () async {
    final app = startApp(() async => [_row(plan: 'gold')]);
    await pumpEventQueue();

    expect(ordering(app), FeatureAccess.off);
  });

  test('damaged saved switches count as none', () async {
    await phone.write(StoreKey.featureFlags, '{not json');

    expect(ordering(startApp(offline)), FeatureAccess.off);
  });
}
