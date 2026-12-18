import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/widgets/recipe_photo.dart';
import 'package:mise/features/recipes/domain/services/category_filter.dart';
import 'package:mise/features/recipes/presentation/widgets/category_selector.dart';
import 'package:mise/features/recipes/presentation/widgets/choice_pill.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:mise/features/recipes/presentation/widgets/kitchen_chip_row.dart';
import 'package:mise/features/recipes/presentation/widgets/kitchen_collage.dart';
import 'package:mise/features/recipes/presentation/widgets/photo_card_title.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_photo_card.dart';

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

    testWidgets('the picked chip says it is selected', (tester) async {
      await openDiscover(tester);
      await pickChip(tester, 'Fit');

      expect(
        tester.getSemantics(chip('Fit')),
        isSemantics(isButton: true, isSelected: true, hasTapAction: true),
      );
      expect(
        tester.getSemantics(chip('Kasalar')),
        isSemantics(isButton: true, isSelected: false, hasTapAction: true),
      );
    });

    testWidgets("chips show their first dish's photo", (tester) async {
      await openDiscover(tester);

      final photos = tester.widgetList<RecipePhoto>(
        find.descendant(
          of: find.byType(CategorySelector),
          matching: find.byType(RecipePhoto),
        ),
      );
      expect(photos.map((photo) => photo.image), [
        'assets/images/recipes/salmon-poke-bowl.jpg',
        'assets/images/recipes/red-lentil-soup.jpg',
        'assets/images/recipes/qutab-greens.jpg',
        'assets/images/recipes/shah-plov.jpg',
      ]);
      final collage = tester.widget<KitchenCollage>(
        find.byType(KitchenCollage),
      );
      expect(collage.recipes, hasLength(4));
    });

    testWidgets('the kitchens row opens, switches and closes', (tester) async {
      await openDiscover(tester);
      expect(find.byType(KitchenChipRow), findsNothing);

      await pickChip(tester, 'Mətbəxlər');
      expect(find.byType(KitchenChipRow), findsOneWidget);
      expect(deckDishes(tester).first, 'shah-plov');

      await pickChip(tester, 'Türkiyə');
      expect(deckDishes(tester), ['red-lentil-soup', 'menemen']);
      expect(find.text('Türk mətbəxi'), findsNWidgets(3));

      await pickChip(tester, 'Kasalar');
      expect(find.byType(KitchenChipRow), findsNothing);
    });

    testWidgets('every button is big enough and labeled', (tester) async {
      await openDiscover(tester);
      await pickChip(tester, 'Mətbəxlər');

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

          // Six categories; the last one adds five kitchens.
          for (var index = 0; index < 11; index++) {
            final pill = find.byType(ChoicePill).at(index);
            await tester.ensureVisible(pill);
            await tester.pumpAndSettle();
            await tester.tap(pill);
            await tester.pumpAndSettle();

            expect(tester.takeException(), isNull);
            expect(find.byType(RecipePhotoCard), findsWidgets);
            _expectTitlesInShade(tester);
          }
        });
      }
    }
  });
}
