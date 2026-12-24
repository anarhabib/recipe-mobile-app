import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/core/utils/clock.dart';
import 'package:nush/features/nutrition/domain/repositories/meal_log_repository.dart';
import 'package:nush/features/recipes/presentation/widgets/choice_pill.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_photo_card.dart';
import 'package:nush/features/recipes/presentation/widgets/section_button.dart';
import 'package:nush/features/recipes/presentation/widgets/section_tile.dart';

import '../../../../app/open_app.dart';

/// Everything for menemen, and all but two ingredients of the herb kuku.
const menemenPantry = [
  'eggs',
  'tomato',
  'green-pepper',
  'olive-oil',
  'salt',
  'pul-biber',
  'spinach',
  'coriander',
  'butter',
];

/// Opens Discover on a phone-sized screen with animations off. [pantry] is
/// the ids of the ingredients at home; [mealLogs] and [clock] give a diary.
Future<void> openDiscover(
  WidgetTester tester, {
  String language = 'az',
  Size size = const Size(390, 844),
  List<String> pantry = const [],
  MealLogRepository? mealLogs,
  Clock? clock,
}) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  final phone = MemoryLocalStore();
  await phone.write(StoreKey.pantry, jsonEncode(pantry));
  await openApp(
    tester,
    language: language,
    route: AppRoute.discover,
    store: phone,
    mealLogs: mealLogs,
    clock: clock,
  );
}

/// A filter pill in Search, found by its screen reader name.
Finder chip(String label) {
  return find.byWidgetPredicate(
    (widget) => widget is ChoicePill && widget.label == label,
  );
}

/// A section or kitchen in the open sheet of Discover.
Finder sectionTile(String label) {
  return find.byWidgetPredicate(
    (widget) => widget is SectionTile && widget.label == label,
  );
}

/// Opens the sheet of sections with the button under Discover's deck.
Future<void> openSections(WidgetTester tester) async {
  await tester.ensureVisible(find.byType(SectionButton));
  await tester.pumpAndSettle();
  await tester.tap(find.byType(SectionButton));
  await tester.pumpAndSettle();
}

/// Taps [finder] after scrolling it into view, and waits.
Future<void> _show(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

/// Picks a filter pill in Search, or a section of Discover.
Future<void> pickChip(WidgetTester tester, String label) async {
  if (find.byType(SectionButton).evaluate().isEmpty ||
      chip(label).evaluate().isNotEmpty) {
    await _show(tester, chip(label));

    return;
  }

  await openSections(tester);
  await _show(tester, sectionTile(label));
}

/// The ids of the dishes in the deck: the top card, then the ones that peek
/// out behind it.
List<String> deckDishes(WidgetTester tester) {
  // The top card is painted last.
  return listedDishes(tester).reversed.toList();
}

/// The ids of the dishes on a list page, from top to bottom.
List<String> listedDishes(WidgetTester tester) {
  return [
    for (final card in tester.widgetList<RecipePhotoCard>(
      find.byType(RecipePhotoCard),
    ))
      card.recipe.id,
  ];
}

/// The card that can be swiped and tapped.
Finder get topCard => find.byType(RecipePhotoCard).last;
