import 'package:json_annotation/json_annotation.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/core/sync/sync_row.dart';
import 'package:mise/core/sync/synced_table.dart';
import 'package:mise/features/own_recipes/data/dtos/own_recipe_dto.dart';
import 'package:mise/features/own_recipes/data/own_recipes.dart';
import 'package:mise/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

/// The user's own recipes in the account. The ingredients and the steps are
/// one JSON column each, because they are always read and written together.
class OwnRecipesTable implements SyncedTable {
  const new(this._ref);

  final Ref _ref;

  @override
  String get name => 'own_recipes';

  @override
  String get keyColumn => 'id';

  @override
  StoreKey get listKey => StoreKey.ownRecipes;

  @override
  StoreKey get copyKey => StoreKey.syncedOwnRecipes;

  @override
  ProviderListenable<Object?> get changes => ownRecipesProvider;

  @override
  Future<void> ready() async {}

  /// The list has the newest first, rows have it last.
  @override
  List<SyncRow> get rows {
    final recipes = _ref.read(ownRecipesProvider);

    return [for (final recipe in recipes.reversed) _rowOf(recipe)];
  }

  @override
  void replace(List<SyncRow> rows) {
    _ref.read(ownRecipesProvider.notifier).replaceAll([
      for (final row in rows.reversed) ?_recipeOf(row),
    ]);
  }

  @override
  SyncRow? clean(SyncRow row) {
    final recipe = _recipeOf(row);

    return recipe == null ? null : _rowOf(recipe);
  }

  /// The DTOs inside become JSON too, so rows can be compared.
  static SyncRow _rowOf(OwnRecipe recipe) {
    final dto = OwnRecipeDto.fromEntity(recipe);

    return {
      ...dto.toJson(),
      'lines': [for (final line in dto.lines) line.toJson()],
      'steps': [for (final step in dto.steps) step.toJson()],
    };
  }

  static OwnRecipe? _recipeOf(SyncRow row) {
    try {
      return OwnRecipeDto.fromJson(row).toEntity();
    } on CheckedFromJsonException {
      return null;
    }
  }
}
