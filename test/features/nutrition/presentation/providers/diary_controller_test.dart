import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/utils/today.dart';
import 'package:mise/features/nutrition/data/repositories/meal_log_repository_provider.dart';
import 'package:mise/features/nutrition/presentation/providers/diary_controller.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:mise/features/recipes/domain/repositories/recipe_repository.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../app/seeded_recipe_repository.dart';
import '../../example_week.dart';

class _MockRecipeRepository extends Mock implements RecipeRepository;

void main() {
  ProviderContainer openDiary(DateTime today, {RecipeRepository? recipes}) {
    final container = ProviderContainer.test(
      retry: (retryCount, error) => null,
      overrides: [
        todayProvider.overrideWithValue(today),
        mealLogRepositoryProvider.overrideWithValue(ExampleWeek(today: today)),
        recipeRepositoryProvider.overrideWithValue(
          recipes ?? seededRecipeRepository(),
        ),
      ],
    )..listen(diaryControllerProvider, (_, _) {});

    return container;
  }

  test('starts on today, from Monday to Sunday', () async {
    for (final (day, index) in [(14, 0), (18, 4), (20, 6)]) {
      final today = DateTime(2026, 12, day);
      final container = openDiary(today);
      final state = await container.read(diaryControllerProvider.future);

      expect(state.selectedIndex, index);
      expect(state.selectedDay, today);
      expect(state.meals, hasLength(3));
    }
  });

  test('picking a day shows its meals', () async {
    final container = openDiary(DateTime(2026, 12, 18));
    await container.read(diaryControllerProvider.future);
    container.read(diaryControllerProvider.notifier).selectDay(3);

    final state = container.read(diaryControllerProvider).requireValue;
    expect(state.selectedDay, DateTime(2026, 12, 17));
    expect(state.meals[1].recipe?.id, 'shah-plov');
  });

  test('picking a day does nothing while the diary loads', () {
    final container = openDiary(DateTime(2026, 12, 18));
    container.read(diaryControllerProvider.notifier).selectDay(3);

    expect(container.read(diaryControllerProvider).hasValue, isFalse);
  });

  test('removing a meal keeps the picked day', () async {
    final container = openDiary(DateTime(2026, 12, 18));
    await container.read(diaryControllerProvider.future);
    final controller = container.read(diaryControllerProvider.notifier)
      ..selectDay(3);
    final meal = container.read(diaryControllerProvider).requireValue.meals[1];
    controller.removeMeal(meal);
    await container.pump();

    final state = container.read(diaryControllerProvider).requireValue;
    expect(state.selectedDay, DateTime(2026, 12, 17));
    expect(state.meals, hasLength(2));
    expect(state.meals, isNot(contains(meal)));
  });

  test('a failure becomes an error', () async {
    final recipes = _MockRecipeRepository();
    when(recipes.recipes).thenAnswer((_) async => const Err(DataFailure()));
    final container = openDiary(DateTime(2026, 12, 18), recipes: recipes);

    await expectLater(
      container.read(diaryControllerProvider.future),
      throwsA(isA<DataFailure>()),
    );
  });
}
