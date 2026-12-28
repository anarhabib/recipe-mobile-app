import 'package:nush/core/errors/result.dart';
import 'package:nush/core/l10n/localized_text.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/kitchen.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/recipe_step.dart';
import 'package:nush/features/recipes/domain/repositories/recipe_repository.dart';

import 'seeded_recipe_repository.dart';

/// The seed's recipes, plus [extra] world kitchens without any.
class ManyKitchensRepository implements RecipeRepository {
  new(this.extra);

  /// The names of the extra kitchens.
  final List<String> extra;

  final RecipeRepository _seed = seededRecipeRepository();

  @override
  Future<Result<List<Kitchen>>> kitchens() async {
    return switch (await _seed.kitchens()) {
      Ok(:final value) => Ok([...value, for (final name in extra) _of(name)]),
      final Err<List<Kitchen>> failed => failed,
    };
  }

  @override
  Future<Result<List<Recipe>>> recipes() => _seed.recipes();

  @override
  Future<Result<List<Ingredient>>> ingredients() => _seed.ingredients();

  @override
  Future<Result<List<Ingredient>>> allIngredients() => _seed.allIngredients();

  @override
  Future<Result<Recipe>> recipeById(String id) => _seed.recipeById(id);

  @override
  Future<Result<List<RecipeStep>>> recipeSteps(String id) {
    return _seed.recipeSteps(id);
  }

  Kitchen _of(String name) {
    final text = LocalizedText(az: name, ru: name, en: name);

    return Kitchen(id: name, name: text, shortName: text);
  }
}
