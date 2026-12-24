import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/utils/clock.dart';
import 'package:nush/core/utils/today.dart';
import 'package:nush/features/nutrition/data/daily_goals_store.dart';
import 'package:nush/features/nutrition/data/food_joke_notices.dart';
import 'package:nush/features/nutrition/data/food_joke_today.dart';
import 'package:nush/features/nutrition/data/goal_notices_on.dart';
import 'package:nush/features/nutrition/data/goal_notifier_provider.dart';
import 'package:nush/features/nutrition/data/meal_log_store.dart';
import 'package:nush/features/nutrition/domain/entities/daily_goals.dart';
import 'package:nush/features/recipes/data/repositories/recipe_repository_provider.dart';

import '../../../app/fake_goal_notifier.dart';
import '../../../app/seeded_recipe_repository.dart';

/// It has too much saturated fat, and about 950 kcal.
const _plov = 'shah-plov';
const _healthy = 'choban-salad';

void main() {
  late FakeGoalNotifier phone;
  late DateTime now;

  setUp(() {
    phone = FakeGoalNotifier();
    now = DateTime(2026, 12, 20, 13);
  });

  /// The app with a goal of [goal] kcal and the notifications allowed.
  Future<ProviderContainer> start({int? goal = 3000}) async {
    final app = ProviderContainer.test(
      retry: (_, _) => null,
      overrides: [
        localStoreProvider.overrideWithValue(MemoryLocalStore()),
        deviceLocalesProvider.overrideWithValue(const [Locale('az', 'AZ')]),
        phoneGoalNoticesProvider.overrideWithValue(phone),
        recipeRepositoryProvider.overrideWithValue(seededRecipeRepository()),
        clockProvider.overrideWithValue(() => now),
      ],
    )..listen(foodJokeNoticesProvider, (_, _) {});
    if (goal != null) {
      app
          .read(dailyGoalsStoreProvider.notifier)
          .replace(DailyGoals(picked: {.calories: goal}));
    }
    await app.read(goalNoticesOnProvider.notifier).turnOnFirstTime();
    await pumpEventQueue();

    return app;
  }

  Future<void> eat(ProviderContainer app, String recipeId) async {
    await app.read(mealLogStoreProvider.notifier).logNow(recipeId);
    await pumpEventQueue();
  }

  test('a healthy dish is no reason to joke', () async {
    final app = await start();
    await eat(app, _healthy);

    expect(phone.jokes, isEmpty);
    expect(await app.read(foodJokeTodayProvider.future), isNull);
  });

  test('the first unhealthy dish of the day is told, once', () async {
    final app = await start();
    await eat(app, _healthy);
    await eat(app, _plov);
    await eat(app, _plov);

    expect(phone.jokes, hasLength(1));
    expect(
      phone.jokes.single.title,
      anyOf('Dadlı idi, hə? 😋', 'Şah plov 1 : 0 Salat ⚽'),
    );
  });

  test('taking the meal out and eating again tells nothing new', () async {
    final app = await start();
    await eat(app, _plov);
    final log = app.read(mealLogStoreProvider).value!.single;
    app.read(mealLogStoreProvider.notifier).remove(log);
    await pumpEventQueue();
    await eat(app, _plov);

    expect(phone.jokes, hasLength(1));
  });

  test('the next day has another joke', () async {
    final app = await start();
    await eat(app, _plov);

    now = DateTime(2026, 12, 21, 13);
    app.invalidate(todayProvider);
    await pumpEventQueue();
    await eat(app, _plov);

    expect(phone.jokes, hasLength(2));
    expect(phone.jokes.first.title, isNot(phone.jokes.last.title));
  });

  test('over the calorie goal only the Diary jokes', () async {
    final app = await start(goal: 900);
    await eat(app, _plov);

    expect(phone.jokes, isEmpty);
    expect(await app.read(foodJokeTodayProvider.future), isNotNull);
  });

  test('without own goals nobody is judged', () async {
    final app = await start(goal: null);
    await eat(app, _plov);

    expect(phone.jokes, isEmpty);
    expect(await app.read(foodJokeTodayProvider.future), isNull);
  });

  test('switched off it stays quiet, also when switched on later', () async {
    final app = await start();
    await app.read(goalNoticesOnProvider.notifier).toggle();
    await pumpEventQueue();
    await eat(app, _plov);
    await app.read(goalNoticesOnProvider.notifier).toggle();
    await pumpEventQueue();

    expect(phone.jokes, isEmpty);
  });

  test('without the goal notifications the phone stays quiet', () async {
    phone.isAllowed = false;
    await eat(await start(), _plov);

    expect(phone.jokes, isEmpty);
  });
}
