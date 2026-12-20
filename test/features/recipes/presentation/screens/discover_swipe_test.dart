import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/app.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/core/widgets/mesh_background.dart';
import 'package:mise/features/recipes/data/favorite_recipes.dart';
import 'package:mise/features/recipes/presentation/widgets/like_button.dart';
import 'package:mise/features/recipes/presentation/widgets/photo_card_heart.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_photo_card.dart';
import 'package:mise/features/recipes/presentation/widgets/swipe_layer.dart';

import '../../../../app/open_app.dart';
import 'discover_test_helpers.dart';

List<String> _favorites(WidgetTester tester) {
  return ProviderScope.containerOf(tester.element(find.byType(App)))
      .read(favoriteRecipesProvider);
}

Finder get _skip => find.bySemanticsLabel('Növbəti resept');

Future<void> _drag(WidgetTester tester, double distance) async {
  await tester.drag(topCard, Offset(distance, 0));
  await tester.pumpAndSettle();
}

// How far the top card is from its place.
double _offset(WidgetTester tester) {
  final transform = find.descendant(
    of: find.byType(SwipeLayer).last,
    matching: find.byType(Transform),
  );

  return tester.widget<Transform>(transform.first).transform.getTranslation().x;
}

void main() {
  testWidgets('a swipe to the right saves the recipe', (tester) async {
    await openDiscover(tester);

    await _drag(tester, 200);

    expect(_favorites(tester), ['salmon-poke-bowl']);
    expect(deckDishes(tester), ['black-bean-bowl', 'salmon-poke-bowl']);
  });

  testWidgets('a swipe to the left only shows the next one', (tester) async {
    await openDiscover(tester);

    await _drag(tester, -200);

    expect(_favorites(tester), isEmpty);
    expect(deckDishes(tester).first, 'black-bean-bowl');
  });

  testWidgets('a short swipe changes nothing', (tester) async {
    await openDiscover(tester);

    await _drag(tester, 60);

    expect(_favorites(tester), isEmpty);
    expect(deckDishes(tester).first, 'salmon-poke-bowl');
    expect(_offset(tester), 0);
  });

  testWidgets('the card says what letting go will do', (tester) async {
    await openDiscover(tester);

    final finger = await tester.startGesture(tester.getCenter(topCard));
    await finger.moveBy(const Offset(40, 0));
    await finger.moveBy(const Offset(120, 0));
    await tester.pump();
    expect(find.text('Sevimli'), findsOneWidget);

    await finger.moveBy(const Offset(-320, 0));
    await tester.pump();
    expect(find.text('Keç'), findsOneWidget);

    await finger.moveBy(const Offset(160, 0));
    await finger.up();
    await tester.pumpAndSettle();
  });

  testWidgets('the buttons do the same as swiping', (tester) async {
    await openDiscover(tester);

    await tester.tap(_skip);
    await tester.pumpAndSettle();
    expect(deckDishes(tester).first, 'black-bean-bowl');

    await tester.tap(find.byType(LikeButton));
    await tester.pumpAndSettle();
    expect(_favorites(tester), ['black-bean-bowl']);

    // Round again: the saved one has a full heart, which takes it out.
    await tester.tap(_skip);
    await tester.pumpAndSettle();
    expect(deckDishes(tester).first, 'black-bean-bowl');
    await tester.tap(find.byType(LikeButton));
    await tester.pumpAndSettle();
    expect(_favorites(tester), isEmpty);
    expect(deckDishes(tester).first, 'black-bean-bowl');
  });

  testWidgets('a kitchen with one recipe can be swiped again and again', (
    tester,
  ) async {
    await openDiscover(tester);
    await pickChip(tester, 'Mətbəxlər');
    await pickChip(tester, 'İtaliya');
    expect(deckDishes(tester), ['pesto-gnocchi']);

    await _drag(tester, -200);
    await _drag(tester, -200);

    expect(deckDishes(tester), ['pesto-gnocchi']);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the card nudges until the first swipe ever', (tester) async {
    final phone = MemoryLocalStore();
    await phone.write(StoreKey.welcomeSeen, 'true');

    Future<double> furthest() async {
      await tester.pumpWidget(testApp(store: phone));
      var most = 0.0;
      for (var frame = 0; frame < 40; frame++) {
        await tester.pump(const Duration(milliseconds: 100));
        if (_offset(tester) > most) most = _offset(tester);
      }

      return most;
    }

    expect(await furthest(), greaterThan(20));

    await tester.fling(topCard, const Offset(-200, 0), 1000);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(seconds: 2));
    expect(deckDishes(tester).first, 'black-bean-bowl');
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox());
    expect(await furthest(), 0);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('See all lists every recipe of the category', (tester) async {
    await openDiscover(tester);
    await pickChip(tester, 'Doyumlu');

    await tester.tap(find.text('Hamısına bax'));
    await tester.pumpAndSettle();

    expect(listedDishes(tester), [
      'shah-plov',
      'lamb-dolma',
      'lula-kebab',
      'pesto-gnocchi',
    ]);
  });

  testWidgets('the heart on a listed card adds and removes it', (tester) async {
    await openDiscover(tester);
    await pickChip(tester, 'Doyumlu');
    expect(find.byType(PhotoCardHeart), findsNothing);

    await tester.tap(find.text('Hamısına bax'));
    await tester.pumpAndSettle();

    final heart = find.bySemanticsLabel(RegExp('Şah plov.*Sevimlilərdə'));
    await tester.tap(heart);
    await tester.pumpAndSettle();
    expect(_favorites(tester), ['shah-plov']);

    // Still the list: the tap didn't open the recipe.
    await tester.tap(heart);
    await tester.pumpAndSettle();
    expect(_favorites(tester), isEmpty);
  });

  testWidgets('See all lists the picked kitchen', (tester) async {
    await openDiscover(tester);
    await pickChip(tester, 'Mətbəxlər');
    await pickChip(tester, 'Türkiyə');

    await tester.ensureVisible(find.text('Hamısına bax'));
    await tester.tap(find.text('Hamısına bax'));
    await tester.pumpAndSettle();

    expect(listedDishes(tester), ['red-lentil-soup', 'menemen']);
    expect(find.text('Türk mətbəxi'), findsNWidgets(3));
  });

  testWidgets('Favorites opens from Profile, and the heart on a recipe '
      'removes it', (tester) async {
    final phone = MemoryLocalStore();
    await phone.write(StoreKey.favorites, '["menemen","shah-plov"]');
    await openApp(tester, route: AppRoute.profile, store: phone);
    expect(find.text('2 resept'), findsOneWidget);

    await tester.tap(find.text('Sevimlilər'));
    await tester.pumpAndSettle();
    expect(listedDishes(tester), ['menemen', 'shah-plov']);

    // Removed by mistake: the card stays, and the heart brings it back.
    final heart = find.byType(PhotoCardHeart).first;
    await tester.tap(heart);
    await tester.pumpAndSettle();
    expect(_favorites(tester), ['shah-plov']);
    expect(listedDishes(tester), ['menemen', 'shah-plov']);
    await tester.tap(heart);
    await tester.pumpAndSettle();
    expect(_favorites(tester), ['menemen', 'shah-plov']);

    // The card decodes its photo before it opens the recipe, and the file is
    // read in real time, which the test's fake clock never passes. Decoding
    // it here first makes the tap open the recipe every time.
    final firstCard = find.byType(RecipePhotoCard).first;
    await tester.runAsync(
      () => precacheImage(
        const AssetImage('assets/images/recipes/menemen.jpg'),
        tester.element(firstCard),
      ),
    );
    await tester.tap(firstCard);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.favorite_rounded).last);
    await tester.pumpAndSettle();
    expect(_favorites(tester), ['shah-plov']);
  });

  testWidgets('empty Favorites says how to add one', (tester) async {
    await openApp(tester, route: AppRoute.favorites);

    expect(find.textContaining('kartı sağa sürüşdür'), findsOneWidget);
    // The background fills the screen under the short text.
    final background = find.byType(MeshBackground).last;
    expect(tester.getSize(background), tester.getSize(find.byType(App)));
  });

  for (final language in ['az', 'ru', 'en']) {
    testWidgets('list pages fit a small phone in $language', (tester) async {
      await openDiscover(
        tester,
        language: language,
        size: const Size(360, 640),
      );
      for (final route in [AppRoute.category, AppRoute.favorites]) {
        goTo(tester, route);
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
      }
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    });
  }
}
