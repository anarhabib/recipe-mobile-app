import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/recipes/domain/services/nutrition_calculator.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_photo_card.dart';

import '../../../nutrition/example_week.dart';
import 'discover_test_helpers.dart';

// A Friday. Its meals add up to 1 045.6 kcal, from the seed.
final _today = DateTime(2026, 12, 18);

void main() {
  testWidgets('For my goals offers only dishes that fit what is left', (
    tester,
  ) async {
    await openDiscover(
      tester,
      mealLogs: ExampleWeek(today: _today),
      clock: () => _today,
    );
    await pickChip(tester, 'Hədəfimə uyğun');

    // 2 000 kcal is the standard goal.
    expect(find.textContaining('Bu gün qalıb: 954 kkal'), findsOneWidget);

    final cards = tester.widgetList<RecipePhotoCard>(
      find.byType(RecipePhotoCard),
    );
    expect(cards, isNotEmpty);
    for (final card in cards) {
      final serving = NutritionCalculator.perServing(card.recipe);
      expect(serving.calories, lessThanOrEqualTo(954.4));
    }
  });

  testWidgets('an empty diary leaves the whole day', (tester) async {
    await openDiscover(tester, clock: () => _today);
    await pickChip(tester, 'Hədəfimə uyğun');

    expect(find.textContaining('Bu gün qalıb: 2.000 kkal'), findsOneWidget);
  });
}
