import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_step_text.dart';

import '../../recipes/presentation/screens/recipe_detail_test_helpers.dart';
import 'cook_test_helpers.dart';

void main() {
  const sizes = [Size(360, 640), Size(390, 844)];
  // The recipe with the longest texts, and one with steps without a timer.
  const recipes = ['shah-plov', 'lula-kebab'];

  for (final size in sizes) {
    for (final language in ['az', 'ru', 'en']) {
      for (final id in recipes) {
        testWidgets('$id fits ${size.width}×${size.height} in $language', (
          tester,
        ) async {
          final recipe = await seedRecipe(id);
          final texts = lookupAppLocalizations(Locale(language));
          setScreen(tester, size);
          await openCook(tester, id: id, language: language);

          for (final step in recipe.steps) {
            expect(tester.takeException(), isNull);
            final title = tester.getRect(
              find.text(step.title.resolve(language)),
            );
            // The title is visible above the buttons without scrolling.
            expect(title.bottom, lessThan(size.height - 100));

            if (step == recipe.steps.last) break;
            await tester.tap(find.text(texts.cookNext));
            await tester.pumpAndSettle();
          }
        });
      }
    }
  }

  testWidgets('the whole step fits a normal phone without scrolling', (
    tester,
  ) async {
    setScreen(tester, const Size(390, 844));
    await openCook(tester);

    expect(tester.getRect(find.byType(CookStepText)).bottom, lessThan(756));
  });

  testWidgets('buttons are big enough and have names', (tester) async {
    final semantics = tester.ensureSemantics();
    setScreen(tester, const Size(390, 844));
    await openCook(tester);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    expect(
      tester.getSemantics(buttonNamed('Əvvəlki addım')),
      isSemantics(isButton: true, hasEnabledState: true, isEnabled: false),
    );
    expect(find.semantics.byLabel('Addım 1 / 6'), findsOne);
    semantics.dispose();
  });
}
