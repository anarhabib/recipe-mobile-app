import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/utils/clock.dart';
import 'package:nush/features/nutrition/data/daily_goals_store.dart';
import 'package:nush/features/nutrition/data/goal_notices.dart';
import 'package:nush/features/nutrition/data/goal_notices_on.dart';
import 'package:nush/features/nutrition/data/goal_notifier_provider.dart';
import 'package:nush/features/nutrition/data/meal_log_store.dart';
import 'package:nush/features/nutrition/domain/entities/daily_goals.dart';
import 'package:nush/features/recipes/data/repositories/recipe_repository_provider.dart';

import '../../../app/fake_goal_notifier.dart';
import '../../../app/seeded_recipe_repository.dart';

void main() {
  late FakeGoalNotifier phone;
  late DateTime now;

  setUp(() {
    phone = FakeGoalNotifier();
    now = DateTime(2026, 12, 20, 13);
  });

  /// The app with a goal of [goal] kcal and the notices on.
  Future<ProviderContainer> start({int? goal = 2000}) async {
    final app = ProviderContainer.test(
      retry: (_, _) => null,
      overrides: [
        localStoreProvider.overrideWithValue(MemoryLocalStore()),
        deviceLocalesProvider.overrideWithValue(const [Locale('az', 'AZ')]),
        phoneGoalNoticesProvider.overrideWithValue(phone),
        recipeRepositoryProvider.overrideWithValue(seededRecipeRepository()),
        clockProvider.overrideWithValue(() => now),
      ],
    )..listen(goalNoticesProvider, (_, _) {});
    if (goal != null) {
      app
          .read(dailyGoalsStoreProvider.notifier)
          .replace(DailyGoals(picked: {.calories: goal}));
    }
    await app.read(goalNoticesOnProvider.notifier).turnOnFirstTime();
    await pumpEventQueue();

    return app;
  }

  /// A serving has about 950 kcal.
  Future<void> eatPlov(ProviderContainer app) async {
    await app.read(mealLogStoreProvider.notifier).logNow('shah-plov');
    await pumpEventQueue();
  }

  List<DateTime> evenings() => [for (final it in phone.planned) it.at];

  test('an empty day is reminded tonight and tomorrow', () async {
    await start();

    expect(evenings(), [
      DateTime(2026, 12, 20, 20, 30),
      DateTime(2026, 12, 21, 20, 30),
    ]);
    expect(phone.planned.first.notice.title, 'Bu gün nə yedin?');
  });

  test('under the goal, the evening says how much is left', () async {
    await eatPlov(await start());

    expect(phone.planned.first.notice.title, startsWith('Hədəfinə 1.0'));
    expect(phone.shown, isEmpty);
  });

  test('a day that is nearly full is not reminded', () async {
    await eatPlov(await start(goal: 1000));

    expect(evenings(), [DateTime(2026, 12, 21, 20, 30)]);
  });

  test('passing the goal is told once', () async {
    final app = await start(goal: 1200);
    await eatPlov(app);
    expect(phone.shown, isEmpty);

    await eatPlov(app);
    await eatPlov(app);

    expect(phone.shown, hasLength(1));
    expect(phone.shown.single.body, contains('1.200'));
    expect(evenings(), [DateTime(2026, 12, 21, 20, 30)]);
  });

  test('a lower goal is no reason to tell', () async {
    final app = await start();
    await eatPlov(app);
    await eatPlov(app);
    app
        .read(dailyGoalsStoreProvider.notifier)
        .replace(const DailyGoals(picked: {.calories: 1500}));
    await pumpEventQueue();

    expect(phone.shown, isEmpty);
  });

  test('after the evening only tomorrow is planned', () async {
    now = DateTime(2026, 12, 20, 22);
    await start();

    expect(evenings(), [DateTime(2026, 12, 21, 20, 30)]);
  });

  test('standard goals plan nothing, and going back to them clears', () async {
    final app = await start(goal: null);
    expect(phone.planned, isEmpty);

    app.read(dailyGoalsStoreProvider.notifier).raise(.calories);
    await pumpEventQueue();
    expect(phone.planned, isNotEmpty);

    app.read(dailyGoalsStoreProvider.notifier).reset();
    await pumpEventQueue();
    expect(phone.planned, isEmpty);
  });

  test('without permission the switch stays off', () async {
    phone.isAllowed = false;
    final app = await start();
    expect(app.read(goalNoticesOnProvider), isFalse);
    expect(phone.planned, isEmpty);

    // Asked only once by itself.
    await app.read(goalNoticesOnProvider.notifier).turnOnFirstTime();
    expect(phone.asked, 1);
  });

  test('switched off, the plans go away', () async {
    final app = await start();
    await app.read(goalNoticesOnProvider.notifier).toggle();
    await pumpEventQueue();

    expect(phone.planned, isEmpty);
  });
}
