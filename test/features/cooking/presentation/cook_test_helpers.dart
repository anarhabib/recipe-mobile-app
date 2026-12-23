import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/app/app.dart';
import 'package:nush/app/router/app_router.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/utils/clock.dart';
import 'package:nush/features/cooking/data/screen_awake.dart';
import 'package:nush/features/cooking/data/timer_alarm.dart';
import 'package:nush/features/cooking/domain/timer_notifier.dart';
import 'package:nush/features/recipes/domain/repositories/recipe_repository.dart';

import '../../../app/open_app.dart';

/// Opens How to make for [id] straight from a link, with animations off.
///
/// The time moves with `tester.pump`, unless [clock] says something else.
Future<void> openCook(
  WidgetTester tester, {
  String id = 'shah-plov',
  String language = 'az',
  RecipeRepository? recipes,
  Clock? clock,
  ScreenAwake? keepAwake,
  TimerAlarm? ring,
  TimerNotifier? notifier,
}) async {
  await openApp(
    tester,
    language: language,
    route: AppRoute.discover,
    recipes: recipes,
    clock: clock ?? tester.binding.clock.now,
    keepAwake: keepAwake,
    ring: ring,
    notifier: notifier,
  );
  goToCook(tester, id);
  await tester.pumpAndSettle();
}

void goToCook(WidgetTester tester, String id) {
  ProviderScope.containerOf(tester.element(find.byType(App)))
      .read(appRouterProvider)
      .goNamed(AppRoute.cook.name, pathParameters: {'id': id});
}
