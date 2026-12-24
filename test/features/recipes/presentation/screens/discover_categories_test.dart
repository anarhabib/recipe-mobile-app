import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/widgets/empty_note.dart';
import 'package:nush/core/widgets/recipe_photo.dart';
import 'package:nush/features/recipes/domain/services/category_filter.dart';
import 'package:nush/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:nush/features/recipes/presentation/widgets/photo_card_title.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_photo_card.dart';
import 'package:nush/features/recipes/presentation/widgets/section_button.dart';
import 'package:nush/features/recipes/presentation/widgets/section_tile.dart';

import 'discover_test_helpers.dart';

// The shade is strong enough for white text only in its top part.
void _expectTitlesInShade(WidgetTester tester) {
  for (final title in find.byType(PhotoCardTitle).evaluate()) {
    final finder = find.byElementPredicate((element) => element == title);
    final card = find.ancestor(
      of: finder,
      matching: find.byType(RecipePhotoCard),
    );
    final bottom = tester.getRect(finder).bottom - tester.getRect(card).top;

    expect(bottom, lessThanOrEqualTo(DiscoverLayout.shadeTextEnd));
  }
}

void main() {
  group('Discover categories', () {
    testWidgets('each category shows its recipes', (tester) async {
      await openDiscover(tester);

      await pickChip(tester, 'Səhər');
      expect(deckDishes(tester), ['qutab-greens', 'kuku-herbs', 'menemen']);

      await pickChip(tester, 'Doyumlu');
      // Three of the four; the last one waits behind them.
      expect(deckDishes(tester), ['shah-plov', 'lamb-dolma', 'lula-kebab']);
    });

    testWidgets('Fit shows only dishes that pass the rule', (tester) async {
      await openDiscover(tester);

      await pickChip(tester, 'Fit');

      final cards = tester.widgetList<RecipePhotoCard>(
        find.byType(RecipePhotoCard),
      );
      expect(cards, isNotEmpty);
      expect(cards.every((card) => CategoryFilter.isFit(card.recipe)), isTrue);
    });

    testWidgets('the open section is marked in the sheet', (tester) async {
      await openDiscover(tester);
      await pickChip(tester, 'Fit');
      await openSections(tester);

      expect(
        tester.getSemantics(sectionTile('Fit')),
        isSemantics(isButton: true, isSelected: true, hasTapAction: true),
      );
      expect(
        tester.getSemantics(sectionTile('Kasalar')),
        isSemantics(isButton: true, isSelected: false, hasTapAction: true),
      );
    });

    testWidgets("sections show their first dish's photo", (tester) async {
      await openDiscover(tester);
      await openSections(tester);

      final photos = [
        for (final label in ['Kasalar', 'Fit', 'Səhər', 'Doyumlu'])
          tester.widget<RecipePhoto>(
            find.descendant(
              of: sectionTile(label),
              matching: find.byType(RecipePhoto),
            ),
          ),
      ];
      expect(photos.map((photo) => photo.image), [
        'salmon-poke-bowl.jpg',
        'red-lentil-soup.jpg',
        'qutab-greens.jpg',
        'shah-plov.jpg',
      ]);
    });

    testWidgets('a world kitchen is picked in the sheet', (tester) async {
      await openDiscover(tester);

      await pickChip(tester, 'Türkiyə');
      expect(deckDishes(tester), ['red-lentil-soup', 'menemen']);
      expect(find.text('Türk mətbəxi'), findsNWidgets(3));
      expect(
        find.descendant(
          of: find.byType(SectionButton),
          matching: find.text('Türkiyə'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('every button is big enough and labeled', (tester) async {
      await openDiscover(tester);
      await openSections(tester);

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    });

    for (final language in ['az', 'ru', 'en']) {
      for (final size in const [Size(390, 844), Size(360, 640)]) {
        testWidgets('everything fits a ${size.width.toInt()}×'
            '${size.height.toInt()} phone in $language', (tester) async {
          await openDiscover(
            tester,
            language: language,
            size: size,
            pantry: menemenPantry,
          );

          await openSections(tester);
          final count = find.byType(SectionTile).evaluate().length;
          await tester.tapAt(const Offset(10, 10));
          await tester.pumpAndSettle();

          for (var index = 0; index < count; index++) {
            await openSections(tester);
            final tile = find.byType(SectionTile).at(index);
            await tester.ensureVisible(tile);
            await tester.pumpAndSettle();
            await tester.tap(tile);
            await tester.pumpAndSettle();

            expect(tester.takeException(), isNull);
            // The test data has no dish from the American kitchen.
            final dishes = find.byType(RecipePhotoCard).evaluate();
            final note = find.byType(EmptyNote).evaluate();
            expect(dishes.isNotEmpty || note.isNotEmpty, isTrue);
            _expectTitlesInShade(tester);
          }
        });
      }
    }
  });
}
