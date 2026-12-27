import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/recipes/data/dtos/ingredient_dto.dart';
import 'package:nush/features/recipes/data/dtos/recipe_dto.dart';
import 'package:nush/features/recipes/domain/services/category_filter.dart';
import 'package:nush/features/recipes/domain/services/healthy_check.dart';

import 'seed_json.dart';

void main() {
  test('these recipes of the seed are healthy', () async {
    final seed = await loadSeed();
    final ingredients = {
      for (final json in listOf(seed, 'ingredients'))
        json['id']! as String: IngredientDto.fromJson(json).toEntity(),
    };
    final healthy = [
      for (final json in listOf(seed, 'recipes'))
        RecipeDto.fromJson(json).toEntity(ingredients),
    ].where(HealthyCheck.isHealthy).toList();

    // A change here is fine, but update `docs/HEALTHY_FOOD.md` too.
    final withNote = {
      for (final recipe in healthy)
        if (HealthyCheck.warningsOf(recipe).isNotEmpty) recipe.id,
    };
    expect(healthy.map((recipe) => recipe.id).toSet().difference(withNote), {
      'chicken-burrito-bowl',
      'chicken-kebab',
      'fish-levengi',
      'cabbage-dolma',
      'beef-tagliata',
      'chicken-shish',
      'sea-bass-tomato',
      'fish-tacos',
      'kisir',
      'kofte',
      'minestrone',
      'three-bean-chili',
      'black-bean-bowl',
      'choban-salad',
      'oven-fish-and-chips',
      'southwest-turkey-burger',
      'pico-de-gallo',
      'caponata',
      'meatloaf-roasted-vegetables',
      'waldorf-salad',
      'hush-puppies',
    });
    // A lot of salt or saturated fat.
    expect(withNote, {
      'salmon-avocado-bowl',
      'tuna-edamame-bowl',
      'shrimp-edamame-bowl',
      'tofu-rice-bowl',
      'tuna-white-bean-salad',
      'chicken-vegetable-bowl',
      'teriyaki-salmon',
      'karniyarik',
      'huevos-rancheros',
      'salmon-poke-bowl',
      'menemen',
      'caprese-salad',
      'chicken-chighirtma',
      'chickpea-bowl',
      'ovduq',
      'pesto-gnocchi',
      'piti',
      'red-lentil-soup',
      'three-sisters-dolma',
      'tortilla-soup',
      'balik-ekmek',
      'beef-tacos',
      'beetroot-fisinjan',
      'caesar-salad',
      'olivier-salad',
      'pasta-e-fagioli',
      'chilaquiles-verdes',
      'chicken-pozole-rojo',
      'ribollita',
      'chicken-durum',
      'chicken-okonomiyaki',
      'chicken-plov',
      'chicken-quesadillas',
      'chicken-yakisoba',
      'crispy-chicken-burger',
      'loaded-nachos',
      'pizza-margherita',
      'spinach-cheese-gozleme',
      'sturgeon-kebab',
      'tantuni',
      'tika-kebab',
      'vegetable-pizza',
      'eggplant-parmigiana',
      'japanese-chicken-curry',
      'pumpkin-risotto',
      'eggplant-rollatini',
      'gnocchi-sorrentina',
      'mushroom-polenta',
      'chicken-enchiladas-verdes',
    });
    // Healthy isn't the same as low in calories: the bowl has 708 kcal.
    final bowl = healthy.singleWhere((it) => it.id == 'black-bean-bowl');
    expect(CategoryFilter.isFit(bowl), isFalse);
  });
}
