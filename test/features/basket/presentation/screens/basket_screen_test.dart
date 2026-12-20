import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/widgets/keep_at_home_button.dart';
import 'package:mise/core/widgets/toast_island.dart';
import 'package:mise/features/basket/presentation/widgets/basket_item_row.dart';
import 'package:mise/features/basket/presentation/widgets/basket_loading.dart';
import 'package:mise/features/basket/presentation/widgets/count_text.dart';
import 'package:mise/features/basket/presentation/widgets/order_bar.dart';
import 'package:mise/features/basket/presentation/widgets/order_button.dart';
import 'package:mise/features/basket/presentation/widgets/order_card.dart';
import 'package:mise/features/basket/presentation/widgets/order_spinner.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/repositories/recipe_repository.dart';
import 'package:mise/features/recipes/presentation/screens/discover_screen.dart';

import '../../../../app/open_app.dart';
import '../../../recipes/presentation/screens/discover_test_repositories.dart';
import '../../example_basket.dart';

/// Fails to read the recipes until [failing] is set to false.
class _FlakyRecipes extends FlakyRepository {
  @override
  Future<Result<List<Recipe>>> recipes() {
    if (failing) return Future.syncValue(const Err(DataFailure()));

    return super.recipes();
  }
}

void _setScreen(WidgetTester tester, Size size) {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Future<void> _openBasket(
  WidgetTester tester, {
  String language = 'az',
  Size size = const Size(390, 844),
  RecipeRepository? recipes,
}) {
  _setScreen(tester, size);

  return openApp(
    tester,
    language: language,
    route: AppRoute.basket,
    recipes: recipes,
    basket: const ExampleBasket(),
  );
}

/// The counts in the header and, in the open sheet, on the order button.
List<int> _counts(WidgetTester tester) {
  return [
    for (final text in tester.widgetList<CountText>(find.byType(CountText)))
      text.count,
  ];
}

/// Opens the sheet with the order card.
Future<void> _openOrder(WidgetTester tester) async {
  await tester.tap(find.byType(OrderBar));
  await tester.pumpAndSettle();
}

Future<void> _waitForToastToLeave(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 4));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('says what to buy, and under it what is needed', (tester) async {
    await _openBasket(tester);

    final rows = tester.widgetList<BasketItemRow>(find.byType(BasketItemRow));
    expect(
      [
        for (final row in rows)
          '${row.name}: ${row.toBuy} (${row.needed})'.replaceAll('\u00A0', ' '),
      ],
      [
        'Basmati düyüsü: ≈ 1 paket · 800 q (400 q lazımdır)',
        'Quzu kürəyi: 500 q (null)',
        'Qaysı: ≈ 1 paket · 250 q (100 q lazımdır)',
        'Qovrulmuş şabalıd: null (120 q lazımdır)',
        'Sarı kişmiş: ≈ 1 paket · 250 q (60 q lazımdır)',
        'Nazik lavaş: ≈ 1 paket · 10 vərəq (7 vərəq lazımdır)',
        'Qırmızı mərci: ≈ 1 paket · 800 q (100 q lazımdır)',
        'Soğan: ≈ 150 q (1 ədəd lazımdır)',
        'Tomat pastası: ≈ 1 banka · 370 q (1 xörək qaşığı lazımdır)',
        'Kök: ≈ 100 q (1 ədəd lazımdır)',
      ],
    );
    expect(find.text('Mərci şorbası'), findsNWidgets(4));
    expect(find.textContaining('təxminidir'), findsOneWidget);
    expect(_counts(tester), [10]);
  });

  testWidgets('ticking an item lowers both counts', (tester) async {
    await _openBasket(tester);
    await tester.tap(find.text('Basmati düyüsü'));
    await tester.pumpAndSettle();

    expect(_counts(tester), [9]);
    await _openOrder(tester);
    expect(_counts(tester), [9, 9]);
    final row = tester.widget<BasketItemRow>(find.byType(BasketItemRow).first);
    expect(row.isBought, isTrue);
  });

  testWidgets('what was bought can be kept at home, and no row moves', (
    tester,
  ) async {
    await _openBasket(tester);
    final place = tester.getTopLeft(find.byType(BasketItemRow).first);
    await tester.tap(find.text('Basmati düyüsü'));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.byType(BasketItemRow).first), place);

    await tester.tap(find.byType(KeepAtHomeButton));
    await tester.pumpAndSettle();
    expect(find.byType(KeepAtHomeButton), findsNothing);
    expect(find.byType(ToastIsland), findsOneWidget);
    await _waitForToastToLeave(tester);
  });

  testWidgets('the order button shows the toast', (tester) async {
    await _openBasket(tester);
    expect(find.byType(OrderCard), findsNothing);
    await _openOrder(tester);
    await tester.tap(find.byType(OrderButton));
    await tester.pumpAndSettle();
    expect(find.byType(OrderCard), findsNothing);
    expect(find.byType(ToastIsland), findsOneWidget);

    await _waitForToastToLeave(tester);
    expect(find.byType(ToastIsland), findsNothing);
  });

  testWidgets('the knob spins, then shrinks back and shows the toast', (
    tester,
  ) async {
    _setScreen(tester, const Size(390, 844));
    await tester.pumpWidget(
      testApp(language: 'az', basket: const ExampleBasket()),
    );
    goTo(tester, AppRoute.basket);
    await drawFirstFrames(tester);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(seconds: 3));

    await tester.tap(find.byType(OrderBar));
    await tester.pump();
    await tester.pump(const Duration(seconds: 3));
    await tester.tap(find.byType(OrderButton));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(OrderSpinner), findsOneWidget);
    expect(find.byType(ToastIsland), findsNothing);

    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.byType(OrderSpinner), findsNothing);
    expect(find.byType(ToastIsland), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('an empty basket leads to Discover', (tester) async {
    await openApp(tester, route: AppRoute.basket);
    expect(find.text('Səbətin hələ boşdur.'), findsOneWidget);
    expect(find.byType(OrderBar), findsNothing);

    await tester.tap(find.text('Resept seç'));
    await tester.pumpAndSettle();
    expect(find.byType(DiscoverScreen), findsOneWidget);
  });

  testWidgets('can try again after an error', (tester) async {
    final recipes = _FlakyRecipes();
    await _openBasket(tester, recipes: recipes);
    expect(find.text('Səbəti yükləmək alınmadı.'), findsOneWidget);

    recipes.failing = false;
    await tester.tap(find.text('Yenidən cəhd et'));
    await tester.pumpAndSettle();
    expect(find.byType(BasketItemRow), findsNWidgets(10));
  });

  testWidgets('shows a quiet shape while loading', (tester) async {
    await _openBasket(tester, recipes: SlowRepository());

    expect(find.byType(BasketLoading), findsOneWidget);
  });

  for (final size in const [Size(360, 640), Size(360, 740), Size(390, 844)]) {
    for (final language in ['az', 'ru', 'en']) {
      testWidgets('fits $size in $language and the button can be reached', (
        tester,
      ) async {
        await _openBasket(tester, language: language, size: size);
        await _openOrder(tester);
        await tester.ensureVisible(find.byType(OrderButton));
        await tester.pumpAndSettle();
        await tester.tap(find.byType(OrderButton));
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(find.byType(ToastIsland), findsOneWidget);
        await _waitForToastToLeave(tester);
      });
    }
  }

  testWidgets('the order bar stays put when the keyboard opens', (
    tester,
  ) async {
    await _openBasket(tester);
    final before = tester.getRect(find.byType(OrderBar));

    tester.view.viewInsets = const FakeViewPadding(bottom: 336);
    await tester.pumpAndSettle();

    expect(tester.getRect(find.byType(OrderBar)), before);
    expect(tester.takeException(), isNull);
  });

  testWidgets('fits with large text', (tester) async {
    await _openBasket(tester, language: 'ru');
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpAndSettle();
    await _openOrder(tester);

    expect(tester.takeException(), isNull);
  });

  testWidgets('targets are big enough and the switch can be heard', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await _openBasket(tester);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));

    await _openOrder(tester);
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    final notify = find.semantics.byLabel('Wolt qoşulanda xəbər ver');
    expect(notify, findsOne);
    await tester.tap(find.text('Wolt qoşulanda xəbər ver'));
    await tester.pumpAndSettle();
    expect(
      tester.getSemantics(find.text('Wolt qoşulanda xəbər ver')),
      isSemantics(hasToggledState: true, isToggled: true, hasTapAction: true),
    );
    semantics.dispose();
  });
}
