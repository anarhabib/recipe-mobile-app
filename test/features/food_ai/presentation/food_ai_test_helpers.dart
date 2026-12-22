import 'package:flutter_test/flutter_test.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/flags/feature.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/features/food_ai/domain/entities/guessed_line.dart';
import 'package:mise/features/food_ai/domain/entities/meal_idea.dart';
import 'package:mise/features/food_ai/domain/entities/plate_guess.dart';

import '../../../app/fake_food_ai.dart';
import '../../../app/open_app.dart';

const plov = PlateGuess(
  recipeId: 'shah-plov',
  portion: 1.5,
  name: 'Şah plov',
  lines: [GuessedLine(ingredientId: 'butter', grams: 10)],
);
const idea = MealIdea(
  name: 'Tavada toyuq',
  servings: 2,
  lines: [
    GuessedLine(ingredientId: 'eggs', grams: 100),
    GuessedLine(ingredientId: 'butter', grams: 10),
  ],
  steps: ['Yağı qızdır.', 'Yumurtanı tam bişir.'],
);

Future<void> tapText(WidgetTester tester, String text) async {
  await tester.ensureVisible(find.text(text).last);
  await tester.pumpAndSettle();
  await tester.tap(find.text(text).last);
  await tester.pumpAndSettle();
}

Future<void> openWithAi(
  WidgetTester tester,
  AppRoute route,
  FakeFoodAi ai, {
  MemoryLocalStore? store,
  String? language,
}) {
  return openApp(
    tester,
    route: route,
    store: store,
    language: language,
    foodAi: ai,
    takeFoodPhoto: fakeFoodCamera(),
    features: {Feature.platePhoto, Feature.fridgePhoto, Feature.pantryIdea},
  );
}

MemoryLocalStore phoneWithEggs() {
  return MemoryLocalStore({StoreKey.pantry: '["eggs"]'});
}
