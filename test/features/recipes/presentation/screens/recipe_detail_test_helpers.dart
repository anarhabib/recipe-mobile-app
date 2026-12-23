import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/app.dart';
import 'package:mise/app/router/app_router.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/utils/clock.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/repositories/recipe_feedback_repository.dart';
import 'package:mise/features/recipes/domain/repositories/recipe_repository.dart';

import '../../../../app/open_app.dart';
import '../../../../app/seeded_recipe_repository.dart';

/// Opens Recipe detail for [id] straight from a link, with animations off.
Future<void> openRecipe(
  WidgetTester tester, {
  String id = 'shah-plov',
  String language = 'az',
  RecipeRepository? recipes,
  Clock? clock,
  RecipeFeedbackRepository? feedback,
}) async {
  await openApp(
    tester,
    language: language,
    route: AppRoute.discover,
    recipes: recipes,
    clock: clock,
    feedback: feedback,
  );
  await reopenRecipe(tester, id: id);
}

/// Opens Recipe detail for [id] in the app that is already open.
Future<void> reopenRecipe(
  WidgetTester tester, {
  String id = 'shah-plov',
}) async {
  ProviderScope.containerOf(tester.element(find.byType(App)))
      .read(appRouterProvider)
      .goNamed(AppRoute.recipe.name, pathParameters: {'id': id});
  await tester.pumpAndSettle();
}

/// A recipe from the seed, read the way the app reads it.
Future<Recipe> seedRecipe(String id) async {
  final result = await seededRecipeRepository().recipeById(id);

  return switch (result) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };
}

/// A button found by its screen reader name.
Finder buttonNamed(String label) {
  return find.byWidgetPredicate(
    (widget) =>
        widget is Semantics &&
        widget.properties.button == true &&
        widget.properties.label == label,
  );
}

void setScreen(WidgetTester tester, Size size) {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}
