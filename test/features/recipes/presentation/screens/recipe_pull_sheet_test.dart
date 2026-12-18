import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/features/recipes/presentation/widgets/ingredient_row.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_sheet.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_top_bar.dart';

import 'discover_test_repositories.dart';
import 'recipe_detail_test_helpers.dart';

const _up = Offset(0, -250);
const _down = Offset(0, 250);

double _sheetTop(WidgetTester tester) {
  return tester.getRect(find.byType(RecipeSheet)).top;
}

Future<void> _swipe(WidgetTester tester, Finder finder, Offset offset) async {
  await tester.drag(finder, offset);
  await tester.pumpAndSettle();
}

void main() {
  group('Recipe sheet', () {
    for (final size in const [Size(390, 844), Size(360, 640)]) {
      testWidgets('grows and shrinks with the list on ${size.width}', (
        tester,
      ) async {
        setScreen(tester, size);
        await openRecipe(tester);
        final list = find.byType(SingleChildScrollView).last;
        final rest = _sheetTop(tester);
        expect(rest, closeTo(size.height * 384 / 844, 1));

        await _swipe(tester, list, _up);

        // Pulled up, it leaves the round buttons free.
        final bar = tester.getRect(find.byType(RecipeTopBar));
        expect(_sheetTop(tester), closeTo(bar.bottom + 8, 1));

        await _swipe(tester, list, _down);
        await _swipe(tester, list, _down);

        expect(_sheetTop(tester), closeTo(rest, 1));
        expect(find.byType(IngredientRow), findsWidgets);
      });
    }

    testWidgets('can be pulled by its title row', (tester) async {
      setScreen(tester, const Size(390, 844));
      await openRecipe(tester);
      final rest = _sheetTop(tester);
      final title = find.text('Şah plov');

      await _swipe(tester, title, _up);
      expect(_sheetTop(tester), lessThan(rest - 200));

      await _swipe(tester, title, _down);
      expect(_sheetTop(tester), closeTo(rest, 1));
    });

    testWidgets('a short slow pull goes back, a flick does not', (
      tester,
    ) async {
      setScreen(tester, const Size(390, 844));
      await openRecipe(tester);
      final rest = _sheetTop(tester);
      final title = find.text('Şah plov');

      await tester.timedDrag(
        title,
        const Offset(0, -80),
        const Duration(seconds: 1),
      );
      await tester.pumpAndSettle();
      expect(_sheetTop(tester), closeTo(rest, 1));

      await tester.fling(title, const Offset(0, -80), 1000);
      await tester.pumpAndSettle();
      expect(_sheetTop(tester), lessThan(rest - 200));
    });

    testWidgets('pulling it while the recipe loads does nothing', (
      tester,
    ) async {
      setScreen(tester, const Size(390, 844));
      await openRecipe(tester, recipes: SlowRepository());

      await _swipe(tester, find.byType(RecipeSheet), _up);

      expect(tester.takeException(), isNull);
    });
  });
}
