import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/app.dart';
import 'package:mise/features/pantry/data/pantry_store.dart';
import 'package:mise/features/pantry/presentation/screens/pantry_screen.dart';
import 'package:mise/features/pantry/presentation/widgets/pantry_chip.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_photo_card.dart';

import 'discover_test_helpers.dart';

void main() {
  const pantryChip = 'Evdəkilərdən';

  testWidgets('shows the closest recipes first and what is missing', (
    tester,
  ) async {
    await openDiscover(tester, pantry: menemenPantry);
    await pickChip(tester, pantryChip);

    // Menemen needs nothing more, the kuku needs dill and spring onion.
    expect(deckDishes(tester), ['menemen', 'kuku-herbs']);
    expect(find.text('Hamısı evdədir'), findsOneWidget);
    expect(find.text('2 məhsul çatmır'), findsOneWidget);
    expect(
      find.bySemanticsLabel(RegExp('Menemen, Hamısı evdədir')),
      findsOneWidget,
    );
  });

  testWidgets('other categories still show the kitchen', (tester) async {
    await openDiscover(tester, pantry: menemenPantry);
    await pickChip(tester, 'Səhər');

    expect(find.text('Türk mətbəxi'), findsOneWidget);
    expect(find.textContaining('çatmır'), findsNothing);
  });

  testWidgets('See all lists the same recipes', (tester) async {
    await openDiscover(tester, pantry: menemenPantry);
    await pickChip(tester, pantryChip);
    await tester.tap(find.text('Hamısına bax'));
    await tester.pumpAndSettle();

    expect(listedDishes(tester), ['menemen', 'kuku-herbs']);
    expect(find.text('2 məhsul çatmır'), findsOneWidget);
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

    expect(deckDishes(tester), ['menemen', 'kuku-herbs']);
    expect(find.text('1 məhsul çatmır'), findsOneWidget);
    expect(find.text('3 məhsul çatmır'), findsOneWidget);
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

    await tester.tap(find.widgetWithText(PantryChip, 'Avokado'));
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
      await tester.tap(find.byIcon(Icons.kitchen_outlined));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    });
  }
}
