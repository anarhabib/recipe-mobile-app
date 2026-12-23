import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/l10n/localized_text.dart';
import 'package:nush/features/own_recipes/data/dtos/own_recipe_dto.dart';
import 'package:nush/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:nush/features/own_recipes/domain/entities/recipe_audience.dart';
import 'package:nush/features/own_recipes/domain/services/remix_maker.dart';
import 'package:nush/features/recipes/domain/entities/difficulty.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/recipe_category.dart';
import 'package:nush/features/recipes/domain/entities/recipe_step.dart';

const _plov = Recipe(
  id: 'plov',
  kitchenId: 'az',
  categories: {RecipeCategory.hearty},
  title: LocalizedText(az: 'Plov', ru: 'Плов', en: 'Pilaf'),
  timeMinutes: 90,
  difficulty: Difficulty.medium,
  servings: 4,
  diets: {},
  plateColors: [],
  ingredients: [],
  image: 'plov.jpg',
);

RecipeStep _step(String text, {Duration? timer}) {
  return RecipeStep(
    stepNumber: 1,
    tag: const LocalizedText(az: 'Düyü'),
    title: const LocalizedText(az: 'Başlıq'),
    text: LocalizedText(az: text, ru: 'Шаг'),
    timer: timer,
  );
}

OwnRecipe _remix({
  List<RecipeStep> steps = const [],
  String languageCode = 'az',
  String? handle,
}) {
  return RemixMaker.remixOf(
    _plov,
    blank: const OwnRecipe(id: 'new', name: '', kitchenId: 'az'),
    steps: steps,
    languageCode: languageCode,
    handle: handle,
  );
}

void main() {
  test('takes over the recipe, but not the photo, and shows it to nobody', () {
    final remix = _remix(handle: 'leyla');

    expect(remix.id, 'new');
    expect(remix.name, 'Plov');
    expect(remix.category, RecipeCategory.hearty);
    expect(remix.difficulty, Difficulty.medium);
    expect(remix.timeMinutes, 90);
    expect(remix.servings, 4);
    expect(remix.photo, isNull);
    expect(remix.audience, RecipeAudience.onlyMe);
    expect(remix.remixOf?.recipeId, 'plov');
    expect(remix.remixOf?.handle, 'leyla');
  });

  test("is written in the user's language", () {
    final remix = _remix(languageCode: 'ru', steps: [_step('Addım')]);

    expect(remix.name, 'Плов');
    expect(remix.steps.single.text, 'Шаг');
  });

  test('timers become whole minutes within the limit', () {
    final remix = _remix(
      steps: [
        _step('a', timer: const Duration(seconds: 90)),
        _step('b', timer: const Duration(hours: 6)),
        _step('c'),
      ],
    );

    expect(remix.steps.map((step) => step.timerMinutes), [2, 240, null]);
  });

  test('is still a remix after it was saved', () {
    final remix = _remix(handle: 'leyla');
    final json = OwnRecipeDto.fromEntity(remix).toJson();

    expect(OwnRecipeDto.fromJson(json).toEntity(), remix);
  });
}
