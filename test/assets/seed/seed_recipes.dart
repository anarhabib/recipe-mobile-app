import 'package:nush/features/recipes/data/dtos/ingredient_dto.dart';
import 'package:nush/features/recipes/data/dtos/recipe_dto.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';

import 'seed_json.dart';

/// Our real recipes with their ingredients, from the seed file.
Future<List<Recipe>> loadSeedRecipes() async {
  final seed = await loadSeed();
  final ingredients = {
    for (final json in listOf(seed, 'ingredients'))
      json['id']! as String: IngredientDto.fromJson(json).toEntity(),
  };

  return [
    for (final json in listOf(seed, 'recipes'))
      RecipeDto.fromJson(json).toEntity(ingredients),
  ];
}
