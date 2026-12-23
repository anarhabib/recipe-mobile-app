import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/core/widgets/keep_at_home_button.dart';
import 'package:nush/core/widgets/toast_island.dart';
import 'package:nush/features/basket/domain/repositories/basket_repository.dart';
import 'package:nush/features/basket/presentation/widgets/count_text.dart';
import 'package:nush/features/basket/presentation/widgets/own_item_field.dart';
import 'package:nush/features/basket/presentation/widgets/own_item_row.dart';
import 'package:nush/features/basket/presentation/widgets/share_bar.dart';
import 'package:nush/features/basket/presentation/widgets/share_list_button.dart';
import 'package:nush/features/basket/presentation/widgets/whatsapp_button.dart';

import '../../../../app/open_app.dart';
import '../../../../app/swipe_away.dart';
import '../../example_basket.dart';

const _twoItems =
    '[{"name":"Çörək","is_bought":false},{"name":"Salfet","is_bought":true}]';

void main() {
  late List<String> shared;
  late bool canShare;
  late List<Uri> opened;
  late bool hasWhatsApp;

  setUp(() {
    shared = [];
    canShare = true;
    opened = [];
    hasWhatsApp = true;
  });

  Future<void> openBasket(
    WidgetTester tester, {
    String language = 'az',
    Size size = const Size(390, 844),
    BasketRepository? basket,
    String? ownItems,
  }) {
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    return openApp(
      tester,
      language: language,
      route: AppRoute.basket,
      basket: basket,
      store: MemoryLocalStore({StoreKey.ownItems: ?ownItems}),
      shareText: (text, {origin}) async {
        expect(origin, isNotNull);
        shared.add(text);

        return canShare;
      },
      openLink: (link) async {
        opened.add(link);

        return hasWhatsApp;
      },
    );
  }

  final input = find.descendant(
    of: find.byType(OwnItemField),
    matching: find.byType(TextField),
  );

  Future<void> addItem(WidgetTester tester, String name) async {
    await tester.enterText(input, name);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
  }

  List<String> ownNames(WidgetTester tester) {
    return [
      for (final row in tester.widgetList<OwnItemRow>(find.byType(OwnItemRow)))
        row.item.name,
    ];
  }

  List<int> counts(WidgetTester tester) {
    return [
      for (final text in tester.widgetList<CountText>(find.byType(CountText)))
        text.count,
    ];
  }

  Future<void> share(WidgetTester tester) async {
    await tester.tap(find.byType(ShareListButton));
    await tester.pumpAndSettle();
  }

  Future<void> sendToWhatsApp(WidgetTester tester) async {
    await tester.tap(find.byType(WhatsAppButton));
    await tester.pumpAndSettle();
  }

  testWidgets('an empty basket takes several items in a row', (tester) async {
    await openBasket(tester);
    expect(find.byType(ShareListButton), findsNothing);

    await tester.tap(input);
    await addItem(tester, 'Çörək');
    expect(find.byType(ShareBar), findsOneWidget);
    expect(find.text('Səbətin hələ boşdur.'), findsNothing);
    expect(find.text('məhsul alınacaq'), findsOneWidget);
    expect(tester.testTextInput.isVisible, isTrue);

    await tester.enterText(input, 'Salfet');
    await tester.pump();
    await tester.tap(find.bySemanticsLabel('Siyahıya əlavə et'));
    await tester.pumpAndSettle();
    expect(ownNames(tester), ['Salfet', 'Çörək']);
    expect(counts(tester), [2]);
    expect(tester.testTextInput.isVisible, isTrue);

    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(tester.testTextInput.isVisible, isFalse);
  });

  testWidgets('can be ticked and removed, and the pantry is not offered', (
    tester,
  ) async {
    await openBasket(
      tester,
      basket: const ExampleBasket(),
      ownItems: _twoItems,
    );
    expect(counts(tester), [11]);

    await tester.tap(find.text('Çörək'));
    await tester.pumpAndSettle();
    expect(counts(tester), [10]);
    expect(find.byType(KeepAtHomeButton), findsNothing);

    await swipeAway(tester, find.widgetWithText(OwnItemRow, 'Çörək'));
    expect(ownNames(tester), ['Salfet']);
  });

  testWidgets('the keyboard leaves the field and a new item visible', (
    tester,
  ) async {
    await openBasket(
      tester,
      size: const Size(360, 640),
      basket: const ExampleBasket(),
    );
    await tester.tap(input);
    tester.view.viewInsets = const FakeViewPadding(bottom: 280);
    await tester.pumpAndSettle();
    await addItem(tester, 'Çörək');

    expect(input.hitTestable(), findsOneWidget);
    expect(find.text('Çörək').hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shares what is not bought yet', (tester) async {
    await openBasket(
      tester,
      basket: const ExampleBasket(),
      ownItems: _twoItems,
    );
    await tester.tap(find.text('Basmati düyüsü'));
    await tester.pumpAndSettle();
    await share(tester);

    expect(shared.single.split('\n'), [
      '🛒 Alınacaqlar',
      'Şah plov, Mərci şorbası',
      '',
      '▫️ Çörək',
      '▫️ Quzu kürəyi: 500 q',
      '▫️ Qaysı: ≈ 1 paket · 250 q',
      '▫️ Qovrulmuş şabalıd: 120 q lazımdır',
      '▫️ Sarı kişmiş: ≈ 1 paket · 250 q',
      '▫️ Nazik lavaş: ≈ 1 paket · 10 vərəq',
      '▫️ Qırmızı mərci: ≈ 1 paket · 800 q',
      '▫️ Soğan: ≈ 150 q',
      '▫️ Tomat pastası: ≈ 1 banka · 370 q',
      '▫️ Kök: ≈ 100 q',
      '',
      '≈ təxmini miqdar',
      'nush.',
    ]);
    expect(find.byType(ToastIsland), findsNothing);
  });

  testWidgets('WhatsApp gets the same list, without the share sheet', (
    tester,
  ) async {
    await openBasket(tester, language: 'en', ownItems: _twoItems);
    await sendToWhatsApp(tester);

    expect(opened.single.scheme, 'whatsapp');
    expect(opened.single.queryParameters, {
      'text': '🛒 To buy\n\n▫️ Çörək\n\nnush.',
    });
    expect(shared, isEmpty);
  });

  testWidgets('without WhatsApp the share sheet opens', (tester) async {
    hasWhatsApp = false;
    await openBasket(tester, language: 'en', ownItems: _twoItems);
    await sendToWhatsApp(tester);

    expect(shared, ['🛒 To buy\n\n▫️ Çörək\n\nnush.']);
    expect(find.byType(ToastIsland), findsNothing);
  });

  testWidgets('without estimates there is no note', (tester) async {
    await openBasket(tester, language: 'en', ownItems: _twoItems);
    await share(tester);

    expect(shared, ['🛒 To buy\n\n▫️ Çörək\n\nnush.']);
  });

  testWidgets('an amount typed with the name is shown and shared', (
    tester,
  ) async {
    await openBasket(tester);
    await addItem(tester, '2 çörək');
    await addItem(tester, 'süd 1,5 l');

    expect(ownNames(tester), ['Süd', 'Çörək']);
    expect(find.text('2 ədəd'), findsOneWidget);
    await share(tester);
    expect(shared.single, contains('▫️ Süd: 1,5 l\n▫️ Çörək: 2 ədəd\n'));
  });

  testWidgets('says when the share sheet could not open', (tester) async {
    canShare = false;
    await openBasket(tester, ownItems: _twoItems);
    await share(tester);
    expect(find.byType(ToastIsland), findsOneWidget);

    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
  });

  testWidgets('nothing left to buy hides the share bar', (tester) async {
    await openBasket(tester, ownItems: _twoItems);
    await tester.tap(find.text('Çörək'));
    await tester.pumpAndSettle();

    expect(find.byType(ShareBar), findsNothing);
  });

  for (final language in ['az', 'ru', 'en']) {
    testWidgets('fits 360 px with a long name in $language', (tester) async {
      await openBasket(tester, language: language, size: const Size(360, 640));
      await addItem(
        tester,
        '12 paket uzun adlı bir şey və onun yanında başqa bir şey',
      );

      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('screen readers find the tick, removing and share', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await openBasket(tester, ownItems: _twoItems);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    expect(
      tester.getSemantics(find.text('Salfet').first),
      isSemantics(
        label: 'Salfet',
        hasToggledState: true,
        isToggled: true,
        customActions: const [
          CustomSemanticsAction(label: 'Salfet: siyahıdan sil'),
        ],
      ),
    );
    expect(find.semantics.byLabel('Siyahını paylaş'), findsOne);
    semantics.dispose();
  });
}
