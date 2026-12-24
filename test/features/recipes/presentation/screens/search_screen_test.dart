import 'dart:ui' show Tristate;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/nav_search.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/features/nutrition/presentation/screens/diary_screen.dart';
import 'package:nush/features/recipes/presentation/screens/discover_screen.dart';
import 'package:nush/features/recipes/presentation/screens/recipe_detail_screen.dart';
import 'package:nush/features/recipes/presentation/screens/search_screen.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_photo_card.dart';
import 'package:nush/features/recipes/presentation/widgets/search_facet_pill.dart';

import '../../../../app/open_app.dart';
import 'discover_test_helpers.dart';

Future<void> _openSearch(WidgetTester tester) async {
  await tester.tap(find.byType(NavSearch));
  await tester.pumpAndSettle();
}

Future<void> _type(WidgetTester tester, String text) async {
  await tester.enterText(find.byType(TextField), text);
  await tester.pumpAndSettle();
}

/// For screens with loops, where `pumpAndSettle` never ends.
Future<void> _pumpFor(WidgetTester tester, Duration time) async {
  const frame = Duration(milliseconds: 50);
  for (var passed = Duration.zero; passed < time; passed += frame) {
    await tester.pump(frame);
  }
}

void main() {
  testWidgets('starts with every recipe, and typing narrows them', (
    tester,
  ) async {
    await openDiscover(tester);
    await _openSearch(tester);

    expect(find.byType(SearchScreen), findsOneWidget);
    expect(find.text('10 resept'), findsOneWidget);

    await _type(tester, 'reyhan');
    expect(find.text('1 resept'), findsOneWidget);
    expect(listedDishes(tester), ['pesto-gnocchi']);

    await _type(tester, 'xyz');
    expect(find.text('Uyğun resept tapılmadı.'), findsOneWidget);
  });

  testWidgets('filters open, narrow the list and are removed', (tester) async {
    await openDiscover(tester);
    await _openSearch(tester);

    await pickChip(tester, 'Pəhriz');
    await pickChip(tester, 'Vegetarian');
    await pickChip(tester, 'Qlütensiz');
    // Lentils may have wheat in them, so the lentil soup isn't gluten-free.
    expect(find.text('3 resept'), findsOneWidget);
    // The filter says what is picked in it.
    expect(find.text('Vegetarian, Qlütensiz'), findsOneWidget);

    // Opening another filter closes the first one's choices.
    await pickChip(tester, 'Mətbəx');
    expect(chip('Vegetarian'), findsNothing);
    await pickChip(tester, 'Türkiyə');
    expect(listedDishes(tester), ['menemen']);

    await pickChip(tester, 'Türkiyə');
    expect(find.text('3 resept'), findsOneWidget);

    await tester.tap(find.text('Filtrləri sil'));
    await tester.pumpAndSettle();
    expect(find.text('10 resept'), findsOneWidget);
    expect(find.text('Filtrləri sil'), findsNothing);
  });

  testWidgets('a result opens its recipe, and Back returns to the search', (
    tester,
  ) async {
    await openDiscover(tester);
    // The poke is also in Discover's deck, under the search page.
    expect(deckDishes(tester), contains('salmon-poke-bowl'));
    await _openSearch(tester);
    await _type(tester, 'poke');

    await tester.tap(find.byType(RecipePhotoCard));
    await tester.pumpAndSettle();
    expect(find.byType(RecipeDetailScreen), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(SearchScreen), findsOneWidget);
    expect(listedDishes(tester), ['salmon-poke-bowl']);
    expect(find.text('poke'), findsOneWidget);
    expect(tester.testTextInput.isVisible, isFalse);
  });

  testWidgets("Android's Back closes search, and the next one starts new", (
    tester,
  ) async {
    await openDiscover(tester);
    await _openSearch(tester);
    await _type(tester, 'plov');

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(SearchScreen), findsNothing);
    expect(find.byType(DiscoverScreen), findsOneWidget);

    await _openSearch(tester);
    expect(find.text('plov'), findsNothing);
    expect(find.text('10 resept'), findsOneWidget);
  });

  testWidgets('going to the tab under it closes search', (tester) async {
    await openApp(tester, route: AppRoute.diary);
    await _openSearch(tester);
    expect(find.byType(SearchScreen), findsOneWidget);

    goTo(tester, AppRoute.diary);
    await tester.pumpAndSettle();
    expect(find.byType(SearchScreen), findsNothing);
    expect(find.byType(DiaryScreen), findsOneWidget);
  });

  testWidgets('scrolling the results puts the keyboard away', (tester) async {
    await openDiscover(tester);
    await _openSearch(tester);
    expect(tester.testTextInput.isVisible, isTrue);

    await tester.drag(
      find.byType(RecipePhotoCard).first,
      const Offset(0, -200),
    );
    await tester.pumpAndSettle();

    expect(tester.testTextInput.isVisible, isFalse);
  });

  testWidgets('the keyboard stays open while the page fades in', (
    tester,
  ) async {
    await tester.pumpWidget(testApp());
    goTo(tester, AppRoute.diary);
    // Welcome's entrance timers run out first.
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    await _openSearch(tester);

    expect(tester.testTextInput.isVisible, isTrue);
    await tester.pumpWidget(const SizedBox());
  });

  for (final tab in [AppRoute.discover, AppRoute.diary]) {
    testWidgets('a photo flies to its recipe and back, over ${tab.name}', (
      tester,
    ) async {
      tester.view
        ..physicalSize = const Size(390, 844)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(testApp());
      // Discover's deck has the poke too, and stays alive behind other tabs.
      goTo(tester, AppRoute.discover);
      await _pumpFor(tester, const Duration(seconds: 4));
      goTo(tester, tab);
      await _pumpFor(tester, const Duration(seconds: 2));
      await tester.tap(find.byType(NavSearch));
      await _pumpFor(tester, const Duration(seconds: 1));
      await tester.enterText(find.byType(TextField), 'poke');
      await _pumpFor(tester, const Duration(seconds: 2));

      await tester.tap(find.byType(RecipePhotoCard));
      // The photo is decoded in real time before the recipe opens.
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 500)),
      );
      await _pumpFor(tester, const Duration(seconds: 3));
      expect(tester.takeException(), isNull);
      expect(find.byType(RecipeDetailScreen), findsOneWidget);

      await tester.binding.handlePopRoute();
      await _pumpFor(tester, const Duration(seconds: 2));
      expect(tester.takeException(), isNull);
      expect(listedDishes(tester), ['salmon-poke-bowl']);

      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('a filter says whether it is open', (tester) async {
    await openDiscover(tester);
    await _openSearch(tester);
    await pickChip(tester, 'Kalori');

    final node = tester.getSemantics(find.byType(SearchFacetPill).at(2));
    expect(node.flagsCollection.isExpanded, Tristate.isTrue);
  });

  for (final language in ['az', 'ru', 'en']) {
    for (final size in const [Size(360, 640), Size(390, 844)]) {
      testWidgets('fits a ${size.width.toInt()} px phone in $language, also '
          'with large text', (tester) async {
        await openDiscover(tester, language: language, size: size);
        await _openSearch(tester);
        await tester.tap(find.byType(SearchFacetPill).first);
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        // Narrower phones shrink the whole tab bar, so its field is under
        // 48 px there.
        if (size.width >= 390) {
          await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        }

        tester.platformDispatcher.textScaleFactorTestValue = 1.6;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
