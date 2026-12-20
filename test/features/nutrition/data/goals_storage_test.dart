import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/features/nutrition/data/body_profile_store.dart';
import 'package:mise/features/nutrition/data/daily_goals_store.dart';
import 'package:mise/features/nutrition/data/dtos/goal_rows.dart';
import 'package:mise/features/nutrition/domain/entities/body_profile.dart';
import 'package:mise/features/nutrition/domain/entities/nutrient.dart';

const _body = BodyProfile(
  sex: .male,
  age: 41,
  heightCm: 178,
  weightKg: 82.5,
  activity: .hardWork,
  aim: .gain,
);

/// One container is one run of the app, and the store is the phone.
void main() {
  late MemoryLocalStore phone;

  setUp(() => phone = MemoryLocalStore());

  ProviderContainer startApp() {
    return ProviderContainer.test(
      overrides: [localStoreProvider.overrideWithValue(phone)],
    );
  }

  test('goals are remembered, and so is going back to standard', () {
    startApp().read(dailyGoalsStoreProvider.notifier)
      ..raise(Nutrient.calories)
      ..lower(Nutrient.fiber);
    expect(startApp().read(dailyGoalsStoreProvider).picked, {
      Nutrient.calories: 2050,
      Nutrient.fiber: 28,
    });

    startApp().read(dailyGoalsStoreProvider.notifier).reset();
    expect(startApp().read(dailyGoalsStoreProvider).isStandard, isTrue);
  });

  test('damaged goals are the standard ones', () async {
    for (final damaged in ['{not json', '{}', '[1, {"nutrient": 5}]']) {
      await phone.write(StoreKey.dailyGoals, damaged);

      expect(startApp().read(dailyGoalsStoreProvider).isStandard, isTrue);
    }
  });

  test('goals that this app does not know or allow are skipped', () {
    final goals = GoalRows.read([
      {'nutrient': 'iron', 'amount': 18},
      {'nutrient': 'calories', 'amount': 300},
      {'nutrient': 'protein', 'amount': 90},
    ]);

    expect(goals.picked, {Nutrient.protein: 90});
  });

  test('the body is remembered', () {
    expect(startApp().read(bodyProfileStoreProvider), isNull);

    startApp().read(bodyProfileStoreProvider.notifier).save(_body);

    expect(startApp().read(bodyProfileStoreProvider), _body);
  });

  test('a damaged or impossible body is asked again', () async {
    startApp().read(bodyProfileStoreProvider.notifier).save(_body);
    final saved = phone.read(StoreKey.bodyProfile) ?? '';

    for (final damaged in [
      '{not json',
      '[]',
      saved.replaceAll('"male"', '"robot"'),
      saved.replaceAll('41', '12'),
    ]) {
      await phone.write(StoreKey.bodyProfile, damaged);

      expect(startApp().read(bodyProfileStoreProvider), isNull);
    }
  });
}
