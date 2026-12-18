import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/core/widgets/count_badge.dart';
import 'package:mise/features/basket/presentation/screens/basket_screen.dart';
import 'package:mise/features/basket/presentation/widgets/basket_group_card.dart';
import 'package:mise/features/basket/presentation/widgets/basket_item_row.dart';
import 'package:mise/features/recipes/presentation/screens/discover_screen.dart';
import 'package:mise/features/recipes/presentation/screens/recipe_detail_screen.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:mise/features/recipes/presentation/widgets/ingredient_row.dart';
import 'package:mise/features/recipes/presentation/widgets/keep_at_home_button.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_header_photo.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_photo_card.dart';

import '../../../../app/open_app.dart';
import 'recipe_detail_test_helpers.dart';

Finder _badgeText(String count) {
  return find.descendant(
    of: find.byType(CountBadge),
    matching: find.text(count),
  );
}

void main() {
  group('RecipeDetailScreen actions', () {
    testWidgets('the stepper changes servings and amounts', (tester) async {
      setScreen(tester, const Size(390, 844));
      await openRecipe(tester);

      expect(find.text('400 q'), findsOneWidget);

      await tester.tap(buttonNamed('Porsiyanı artır'));
      await tester.pumpAndSettle();

      expect(find.text('7'), findsOneWidget);
      // 400 g of rice for 6, cooked for 7.
      expect(find.text('467 q'), findsOneWidget);

      await tester.tap(buttonNamed('Porsiyanı azalt'));
      await tester.tap(buttonNamed('Porsiyanı azalt'));
      await tester.pumpAndSettle();

      expect(find.text('5'), findsOneWidget);
      expect(find.text('333 q'), findsOneWidget);
    });

    testWidgets('tapping an ingredient ticks it as at home', (tester) async {
      final plov = await seedRecipe('shah-plov');
      final count = plov.ingredients.length;
      setScreen(tester, const Size(390, 844));
      await openRecipe(tester);

      final rice = find.byType(IngredientRow).first;
      await tester.tap(rice);
      await tester.pumpAndSettle();

      expect(
        tester.getSemantics(rice),
        isSemantics(isButton: true, isToggled: true, hasToggledState: true),
      );
      expect(find.text('${count - 1} məhsulu səbətə at'), findsOneWidget);

      await tester.tap(rice);
      await tester.pumpAndSettle();

      expect(find.text('$count məhsulu səbətə at'), findsOneWidget);
    });

    testWidgets('the basket button becomes In your basket, which opens it', (
      tester,
    ) async {
      setScreen(tester, const Size(390, 844));
      await openRecipe(tester);

      await tester.tap(find.textContaining('səbətə at'));
      await tester.pumpAndSettle();

      expect(find.text('Səbətdədir · Bax'), findsOneWidget);

      await tester.tap(find.text('Səbətdədir · Bax'));
      await tester.pumpAndSettle();

      expect(find.byType(BasketScreen), findsOneWidget);
      expect(find.byType(RecipeDetailScreen), findsNothing);
    });

    testWidgets('a recipe in the basket opens as it was added', (tester) async {
      setScreen(tester, const Size(390, 844));
      await openRecipe(tester);
      await tester.tap(find.byType(IngredientRow).first);
      await tester.tap(buttonNamed('Porsiyanı artır'));
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('səbətə at'));
      await tester.pumpAndSettle();

      await tester.tap(buttonNamed('Geri'));
      await tester.pumpAndSettle();
      expect(find.byType(RecipeDetailScreen), findsNothing);
      await reopenRecipe(tester);

      expect(find.text('Səbətdədir · Bax'), findsOneWidget);
      expect(find.text('7'), findsOneWidget);
      expect(
        tester.getSemantics(find.byType(IngredientRow).first),
        isSemantics(isToggled: true, hasToggledState: true),
      );
    });

    for (final language in ['az', 'ru', 'en']) {
      testWidgets('the offer to keep a tick moves no row in $language', (
        tester,
      ) async {
        // Narrow, and tall enough to show the first rows without scrolling.
        setScreen(tester, const Size(360, 1100));
        await openRecipe(tester, language: language);
        final secondRow = find.byType(IngredientRow).at(1);
        final place = tester.getTopLeft(secondRow);

        await tester.tap(find.byType(IngredientRow).first);
        await tester.pumpAndSettle();

        expect(find.byType(KeepAtHomeButton), findsOneWidget);
        expect(tester.getTopLeft(secondRow), place);
      });
    }

    testWidgets('a tick can be kept for every recipe', (tester) async {
      setScreen(tester, const Size(390, 844));
      await openRecipe(tester);
      expect(find.byType(KeepAtHomeButton), findsNothing);

      await tester.tap(find.byType(IngredientRow).first);
      await tester.pumpAndSettle();
      await tester.tap(buttonNamed('1 məhsulu evdə olanlara əlavə et'));
      await tester.pump();
      expect(find.byType(AppToast), findsOneWidget);
      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();
      expect(find.byType(KeepAtHomeButton), findsNothing);

      goTo(tester, AppRoute.profile);
      await tester.pumpAndSettle();
      expect(find.text('1 məhsul'), findsOneWidget);
      await reopenRecipe(tester);
      expect(find.text('8 məhsulu səbətə at'), findsOneWidget);
    });

    testWidgets('the number on the basket follows what is added', (
      tester,
    ) async {
      setScreen(tester, const Size(390, 844));
      await openRecipe(tester);
      expect(find.byType(CountBadge), findsOneWidget);
      expect(_badgeText('9'), findsNothing);

      // Shah plov has 9 ingredients.
      await tester.tap(find.textContaining('səbətə at'));
      await tester.pumpAndSettle();
      expect(_badgeText('9'), findsOneWidget);
      expect(buttonNamed('Səbət, 9 məhsul'), findsOneWidget);

      // The Basket shows its own count, so its tab has no number.
      await tester.tap(buttonNamed('Səbət, 9 məhsul'));
      await tester.pumpAndSettle();
      expect(find.byType(BasketItemRow), findsNWidgets(9));
      expect(_badgeText('9'), findsNothing);

      await tester.tap(find.byType(BasketItemRow).first);
      goTo(tester, AppRoute.discover);
      await tester.pumpAndSettle();
      expect(_badgeText('8'), findsOneWidget);
      expect(buttonNamed('Səbət, 8 məhsul'), findsOneWidget);

      // A second recipe, added while the Basket is kept alive behind.
      final context = tester.element(find.byType(DiscoverScreen));
      unawaited(
        context.pushNamed(
          AppRoute.recipe.name,
          pathParameters: {'id': 'menemen'},
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('səbətə at'));
      await tester.pumpAndSettle();
      final menemen = await seedRecipe('menemen');
      final total = 8 + menemen.ingredients.length;
      expect(_badgeText('$total'), findsOneWidget);

      await tester.tap(buttonNamed('Səbət, $total məhsul'));
      await tester.pumpAndSettle();
      expect(find.byType(BasketGroupCard), findsNWidgets(2));
      expect(tester.takeException(), isNull);
    });

    testWidgets('a card on Discover opens the recipe, and Back returns', (
      tester,
    ) async {
      setScreen(tester, const Size(390, 844));
      await openApp(tester, route: AppRoute.discover);

      await tester.tap(find.byType(RecipePhotoCard).last);
      await tester.pumpAndSettle();

      expect(find.byType(RecipeDetailScreen), findsOneWidget);
      expect(find.byType(RecipeHeaderPhoto), findsOneWidget);

      await tester.tap(buttonNamed('Geri'));
      await tester.pumpAndSettle();

      expect(find.byType(RecipeDetailScreen), findsNothing);
      expect(find.byType(DiscoverScreen), findsOneWidget);
    });

    testWidgets('the photo flies from the card to Recipe detail', (
      tester,
    ) async {
      setScreen(tester, const Size(390, 844));
      await tester.pumpWidget(testApp(language: 'az'));
      goTo(tester, AppRoute.discover);
      // Discover's entrance never settles with the tab bar's loops, so
      // fixed times are pumped instead.
      for (var frame = 0; frame < 30; frame++) {
        await tester.pump(const Duration(milliseconds: 100));
      }

      final card = tester.getRect(find.byType(RecipePhotoCard).last);
      await tester.tap(find.byType(RecipePhotoCard).last);
      // The card decodes the bigger photo before it opens the recipe. The
      // file is read in real time, which the test's fake clock doesn't pass.
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 200)),
      );
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Mid-flight both Heroes hold empty placeholders, and the photo is
      // drawn on its own above the two screens, with the card's corners.
      final heroes = find.byWidgetPredicate(
        (widget) => widget is Hero && widget.tag == 'photo-salmon-poke-bowl',
      );
      expect(heroes, findsNWidgets(2));
      expect(
        find.descendant(of: heroes, matching: find.byType(Image)),
        findsNothing,
      );
      // The photo in flight is drawn last. It starts with the card's
      // corners, which open into square ones.
      final flying = find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName.contains('salmon-poke-bowl'),
      );
      final clip = tester.widget<ClipRRect>(
        find.ancestor(of: flying, matching: find.byType(ClipRRect)).first,
      );
      final radius = (clip.borderRadius as BorderRadius).topLeft.x;
      expect(radius, greaterThan(0));
      expect(radius, lessThan(DiscoverLayout.cardRadius.topLeft.x));
      expect(tester.takeException(), isNull);

      await tester.pump(const Duration(seconds: 2));
      final detail = tester.getRect(
        find.descendant(
          of: find.byType(RecipeDetailScreen),
          matching: find.byType(RecipeHeaderPhoto),
        ),
      );
      expect(detail.width, greaterThan(card.width));

      await tester.pumpWidget(const SizedBox());
      // The last frame started a zero-length entrance timer. A bare pump()
      // doesn't move the fake clock, so move it one millisecond.
      await tester.pump(const Duration(milliseconds: 1));
    });
  });
}
