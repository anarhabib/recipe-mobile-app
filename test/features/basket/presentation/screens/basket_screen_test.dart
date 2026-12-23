import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/widgets/keep_at_home_button.dart';
import 'package:nush/core/widgets/toast_island.dart';
import 'package:nush/features/basket/presentation/widgets/basket_item_row.dart';
import 'package:nush/features/basket/presentation/widgets/basket_loading.dart';
import 'package:nush/features/basket/presentation/widgets/count_text.dart';
import 'package:nush/features/basket/presentation/widgets/share_bar.dart';
import 'package:nush/features/basket/presentation/widgets/share_list_button.dart';
import 'package:nush/features/basket/presentation/widgets/whatsapp_button.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/repositories/recipe_repository.dart';
import 'package:nush/features/recipes/presentation/screens/discover_screen.dart';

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

/// The count in the header.
List<int> _counts(WidgetTester tester) {
  return [
    for (final text in tester.widgetList<CountText>(find.byType(CountText)))
      text.count,
  ];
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

  testWidgets('ticking an item lowers the count', (tester) async {
    await _openBasket(tester);
    await tester.tap(find.text('Basmati düyüsü'));
    await tester.pumpAndSettle();

    expect(_counts(tester), [9]);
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

  testWidgets('an empty basket leads to Discover', (tester) async {
    await openApp(tester, route: AppRoute.basket);
    expect(find.text('Səbətin hələ boşdur.'), findsOneWidget);
    expect(find.byType(ShareBar), findsNothing);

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
      testWidgets('fits $size in $language and both buttons are in reach', (
        tester,
      ) async {
        await _openBasket(tester, language: language, size: size);

        expect(tester.takeException(), isNull);
        expect(find.byType(WhatsAppButton).hitTestable(), findsOneWidget);
        expect(find.byType(ShareListButton).hitTestable(), findsOneWidget);
      });
    }
  }

  testWidgets('the share bar stays put when the keyboard opens', (
    tester,
  ) async {
    await _openBasket(tester);
    final before = tester.getRect(find.byType(ShareBar));

    tester.view.viewInsets = const FakeViewPadding(bottom: 336);
    await tester.pumpAndSettle();

    expect(tester.getRect(find.byType(ShareBar)), before);
    expect(tester.takeException(), isNull);
  });

  testWidgets('fits with large text', (tester) async {
    await _openBasket(tester, language: 'ru');
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('targets are big enough and have names', (tester) async {
    final semantics = tester.ensureSemantics();
    await _openBasket(tester);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    expect(find.semantics.byLabel('WhatsApp-da paylaş'), findsOne);
    expect(find.semantics.byLabel('Siyahını paylaş'), findsOne);
    semantics.dispose();
  });
}
