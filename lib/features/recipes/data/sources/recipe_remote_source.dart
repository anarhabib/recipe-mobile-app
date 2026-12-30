import 'package:supabase_flutter/supabase_flutter.dart';

typedef _Rows = List<Map<String, Object?>>;

/// Reads the recipe tables from Supabase.
///
/// Every method throws a [PostgrestException] when the server refuses, and
/// other exceptions when it can't be reached.
class RecipeRemoteSource {
  const new(this._client);

  static const _timeout = Duration(seconds: 15);

  /// The server never sends more rows at once, and doesn't say that it left
  /// some out. So longer tables are read in pages of this many.
  static const _pageSize = 1000;

  /// Every ingredient, also the hundreds that no recipe uses: the users'
  /// own meals need them. `RecipeCatalog` tells the two apart.
  static const _ingredientColumns =
      'id, name, unit, grams_per_unit, calories_per_100g, protein, carbs, '
      'fat, fiber, saturates, sugars, salt, food_group, color, '
      'icon, sold, is_approximate, allergens, may_contain';

  /// A recipe brings its ingredient lines along, under the name the DTO
  /// expects (`name:table(columns)`). Its steps are most of its size, so
  /// they come only when they are needed ([loadSteps]).
  static const _recipeColumns =
      'id, kitchen_id, categories, title, time_minutes, difficulty, '
      'servings, diets, plate_colors, image, photo_version, '
      'credit_name, credit_url, credit_covers, '
      'credit:photo_credits(title, source_url, author, license, license_url), '
      'ingredients:recipe_ingredients(ingredient_id, amount)';

  static const _stepColumns =
      'step_number, tag, title, text, timer_seconds, ingredient_ids';

  final SupabaseClient _client;

  /// A number that grows with every change of the recipes.
  Future<int> loadVersion() async {
    final row = await _client
        .from('catalog_version')
        .select('version')
        .single()
        .timeout(_timeout);

    return row['version'] as int;
  }

  /// Every recipe without its steps, as one JSON object in the shape of
  /// `CatalogDto`.
  Future<Map<String, Object?>> loadCatalog() async {
    // Read first: a change during the download is then noticed next time.
    final version = await loadVersion();
    final [kitchens, ingredients, recipes] = await Future.wait([
      _loadTable('kitchens', 'id, name, short_name, image'),
      _loadTable('ingredients', _ingredientColumns),
      _loadTable('recipes', _recipeColumns, lines: 'ingredients'),
    ]);

    return {
      'version': version,
      'kitchens': kitchens,
      'ingredients': ingredients,
      'recipes': recipes,
    };
  }

  /// The steps of one recipe in cooking order, each in the shape of
  /// `RecipeStepDto`.
  ///
  /// Someone is waiting in front of the stove, so it fails at once instead
  /// of trying again by itself for some seconds.
  Future<List<Map<String, Object?>>> loadSteps(String recipeId) async {
    return await _client
        .from('recipe_steps')
        .select(_stepColumns)
        .eq('recipe_id', recipeId)
        .order('step_number', ascending: true)
        .retry(enabled: false)
        .timeout(_timeout);
  }

  /// All rows of [table], page by page. [lines] is a nested table that is
  /// sorted too.
  Future<_Rows> _loadTable(
    String table,
    String columns, {
    String? lines,
  }) async {
    final rows = <Map<String, Object?>>[];

    while (true) {
      // The id settles equal positions, so no row is on two pages.
      var query = _client
          .from(table)
          .select(columns)
          .order('position', ascending: true)
          .order('id', ascending: true);
      if (lines != null) {
        query = query.order(
          'position',
          ascending: true,
          referencedTable: lines,
        );
      }
      final page = await query
          .range(rows.length, rows.length + _pageSize - 1)
          .timeout(_timeout);
      rows.addAll(page);

      if (page.length < _pageSize) return rows;
    }
  }
}
