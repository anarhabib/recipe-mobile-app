import 'package:json_annotation/json_annotation.dart';
import 'package:logging/logging.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/recipes/data/dtos/seed_dto.dart';
import 'package:mise/features/recipes/data/sources/recipe_local_source.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/repositories/recipe_repository.dart';

/// Everything in the seed file, turned into entities.
typedef _Catalog = ({
  List<Kitchen> kitchens,
  List<Ingredient> ingredients,
  List<Recipe> recipes,
});

/// Recipes from `assets/seed/recipes.json`, until Supabase in Phase 4.
///
/// The file is read once, on the first request, and kept in memory.
class FakeRecipeRepository implements RecipeRepository {
  new({RecipeLocalSource? source}) : _source = source ?? RecipeLocalSource();

  static final _log = Logger('FakeRecipeRepository');

  final RecipeLocalSource _source;
  Future<_Catalog>? _catalog;

  @override
  Future<Result<List<Kitchen>>> kitchens() {
    return _read((catalog) => catalog.kitchens);
  }

  @override
  Future<Result<List<Ingredient>>> ingredients() {
    return _read((catalog) => catalog.ingredients);
  }

  @override
  Future<Result<List<Recipe>>> recipes() {
    return _read((catalog) => catalog.recipes);
  }

  @override
  Future<Result<Recipe>> recipeById(String id) async {
    final result = await recipes();

    return switch (result) {
      Err(:final failure) => Err(failure),
      Ok(:final value) => _find(value, id),
    };
  }

  Result<Recipe> _find(List<Recipe> recipes, String id) {
    for (final recipe in recipes) {
      if (recipe.id == id) return Ok(recipe);
    }

    return Err(NotFoundFailure(id));
  }

  /// Loads the catalog and returns the part [pick] chooses, or a
  /// [DataFailure] if the file can't be read.
  Future<Result<T>> _read<T>(T Function(_Catalog catalog) pick) async {
    try {
      final catalog = await (_catalog ??= _load());

      return Ok(pick(catalog));
    } on FormatException catch (error) {
      return _fail(error);
    } on CheckedFromJsonException catch (error) {
      return _fail(error);
    }
  }

  Err<T> _fail<T>(Exception error) {
    _log.warning('Could not read the seed recipes', error);
    // Forget the failed load, so the next request tries again.
    _catalog = null;

    return Err(DataFailure(error));
  }

  Future<_Catalog> _load() async {
    final seed = await _source.loadSeed();

    return _toCatalog(seed);
  }

  /// Throws a [FormatException] if a recipe points at an unknown
  /// ingredient or uses an unknown code.
  static _Catalog _toCatalog(SeedDto seed) {
    final ingredientsById = {
      for (final dto in seed.ingredients) dto.id: dto.toEntity(),
    };

    return (
      kitchens: List.unmodifiable([
        for (final dto in seed.kitchens) dto.toEntity(),
      ]),
      ingredients: List.unmodifiable(ingredientsById.values),
      recipes: List.unmodifiable([
        for (final dto in seed.recipes) dto.toEntity(ingredientsById),
      ]),
    );
  }
}
