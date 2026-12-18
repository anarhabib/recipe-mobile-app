import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/app/app.dart';
import 'package:mise/app/router/app_router.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/utils/clock.dart';
import 'package:mise/features/recipes/domain/repositories/recipe_repository.dart';

import '../../../app/open_app.dart';

/// Opens How to make for [id] straight from a link, with animations off.
Future<void> openCook(
  WidgetTester tester, {
  String id = 'shah-plov',
  String language = 'az',
  RecipeRepository? recipes,
  Clock? clock,
}) async {
  await openApp(
    tester,
    language: language,
    route: AppRoute.discover,
    recipes: recipes,
    clock: clock,
  );
  goToCook(tester, id);
  await tester.pumpAndSettle();
}

void goToCook(WidgetTester tester, String id) {
  ProviderScope.containerOf(tester.element(find.byType(App)))
      .read(appRouterProvider)
      .goNamed(AppRoute.cook.name, pathParameters: {'id': id});
}
