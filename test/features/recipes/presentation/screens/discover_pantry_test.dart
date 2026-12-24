import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/app.dart';
import 'package:nush/core/widgets/at_home_chip.dart';
import 'package:nush/features/pantry/data/pantry_store.dart';
import 'package:nush/features/pantry/presentation/screens/pantry_screen.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_photo_card.dart';

import 'discover_test_helpers.dart';

void main() {
  const pantryChip = 'Evdəkilərdən';

  testWidgets('shows only what can be cooked now', (tester) async {
    await openDiscover(tester, pantry: menemenPantry);
    await pickChip(tester, pantryChip);

    // Menemen needs nothing more, the kuku needs dill and spring onion.
    expect(deckDishes(tester), ['menemen']);
    expect(find.text('Hamısı evdədir'), findsOneWidget);
    expect(find.textContaining('çatmır'), findsNothing);
    expect(
      find.bySemanticsLabel(RegExp('Menemen, Hamısı evdədir')),
      findsOneWidget,
    );
  });

  testWidgets('a recipe without its salt is shown, and says so', (
    tester,
  ) async {
    await openDiscover(
      tester,
      pantry: [
        for (final id in menemenPantry)
          if (id != 'salt') id,
      ],
    );
    await pickChip(tester, pantryChip);

    expect(deckDishes(tester), ['menemen']);
    expect(find.text('Duz yoxdur'), findsOneWidget);
  });

  testWidgets('other categories still show the kitchen', (tester) async {
    await openDiscover(tester, pantry: menemenPantry);
    await pickChip(tester, 'Səhər');

    expect(find.text('Türk mətbəxi'), findsOneWidget);
    expect(find.textContaining('çatmır'), findsNothing);
  });

  testWidgets('See all has the almost ready ones under their own title', (
    tester,
  ) async {
    await openDiscover(tester, pantry: menemenPantry);
    await pickChip(tester, pantryChip);
    await tester.tap(find.text('Hamısına bax'));
    await tester.pumpAndSettle();

    expect(listedDishes(tester), ['menemen', 'kuku-herbs']);
    expect(find.text('2 məhsul çatmır'), findsOneWidget);
    final title = tester.getRect(find.text('1–2 məhsul çatmır'));
    final cards = find.byType(RecipePhotoCard);
    expect(tester.getRect(cards.first).bottom, lessThan(title.top));
    expect(tester.getRect(cards.last).top, greaterThan(title.bottom));
  });

  testWidgets('a pantry change shows at once and keeps the category', (
    tester,
  ) async {
    await openDiscover(tester, pantry: menemenPantry);
    await pickChip(tester, pantryChip);

    ProviderScope.containerOf(tester.element(find.byType(App)))
        .read(pantryStoreProvider.notifier)
        .toggle('eggs');
    await tester.pumpAndSettle();

    // Without eggs nothing is ready. Menemen misses one, the kuku three.
    expect(find.byType(RecipePhotoCard), findsNothing);
    expect(find.textContaining('hələ yoxdur'), findsOneWidget);

    await tester.tap(find.text('Hamısına bax'));
    await tester.pumpAndSettle();
    expect(listedDishes(tester), ['menemen']);
    expect(find.text('1 məhsul çatmır'), findsOneWidget);
  });

  testWidgets('an empty pantry leads to choosing ingredients', (tester) async {
    await openDiscover(tester);
    await pickChip(tester, pantryChip);
    expect(find.byType(RecipePhotoCard), findsNothing);
    expect(find.text('Hamısına bax'), findsNothing);
    expect(find.textContaining('nə bişirə biləcəyini'), findsOneWidget);

    await tester.tap(find.text('Evdə olanları seç'));
    await tester.pumpAndSettle();
    expect(find.byType(PantryScreen), findsOneWidget);

    await tester.tap(find.text('Əlavə et'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Avokado');
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(AtHomeChip, 'Avokado'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('1 məhsul əlavə et'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Geri'));
    await tester.pumpAndSettle();
    expect(find.textContaining('yaxın resept tapılmadı'), findsOneWidget);
  });

  for (final language in ['az', 'ru', 'en']) {
    testWidgets('the empty note fits a small phone in $language', (
      tester,
    ) async {
      await openDiscover(
        tester,
        language: language,
        size: const Size(360, 640),
      );
      await openSections(tester);
      await tester.tap(find.byIcon(Icons.kitchen_outlined));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    });
  }
}
