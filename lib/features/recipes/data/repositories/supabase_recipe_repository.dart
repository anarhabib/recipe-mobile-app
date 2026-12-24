import 'dart:async';
import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:logging/logging.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/storage/local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/features/recipes/data/recipe_catalog.dart';
import 'package:nush/features/recipes/data/sources/recipe_remote_source.dart';
import 'package:nush/features/recipes/data/sources/saved_steps.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/kitchen.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/recipe_step.dart';
import 'package:nush/features/recipes/domain/repositories/recipe_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Recipes from Supabase, with the last loaded ones saved on the phone.
///
/// Saved recipes are shown at once, also without internet, while the newest
/// ones are downloaded for the next start, if there are any. Only the very
/// first start waits for the server. Steps are loaded recipe by recipe.
class SupabaseRecipeRepository implements RecipeRepository {
  new({required this._source, required this._store})
    : _savedSteps = SavedSteps(_store);

  static final _log = Logger('SupabaseRecipeRepository');

  final RecipeRemoteSource _source;
  final LocalStore _store;
  final SavedSteps _savedSteps;
  Future<RecipeCatalog>? _catalog;

  @override
  Future<Result<List<Kitchen>>> kitchens() {
    return _read((catalog) => catalog.kitchens);
  }

  @override
  Future<Result<List<Ingredient>>> ingredients() {
    return _read((catalog) => catalog.ingredients);
  }

  @override
  Future<Result<List<Ingredient>>> allIngredients() {
    return _read((catalog) => catalog.allIngredients);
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

  @override
  Future<Result<List<RecipeStep>>> recipeSteps(String id) async {
    try {
      final version = (await (_catalog ??= _load())).version;
      final saved = _savedSteps.read(id);
      if (saved == null) return Ok(await _downloadSteps(id, version));
      if (saved.version != version) unawaited(_refreshSteps(id, version));

      return Ok(saved.steps);
    } on Exception catch (error) {
      _log.warning('Could not load the steps of $id', error);

      return Err(_failureOf(error));
    }
  }

  Result<Recipe> _find(List<Recipe> recipes, String id) {
    for (final recipe in recipes) {
      if (recipe.id == id) return Ok(recipe);
    }

    return Err(NotFoundFailure(id));
  }

  Future<Result<T>> _read<T>(T Function(RecipeCatalog catalog) pick) async {
    try {
      final catalog = await (_catalog ??= _load());

      return Ok(pick(catalog));
    } on Exception catch (error) {
      _log.warning('Could not load the recipes', error);
      // Forget the failed load, so the next request tries again.
      _catalog = null;

      return Err(_failureOf(error));
    }
  }

  /// The server answered with something unusable, or it wasn't reached.
  static Failure _failureOf(Exception error) {
    return switch (error) {
      FormatException() ||
      CheckedFromJsonException() ||
      PostgrestException() => DataFailure(error),
      _ => NetworkFailure(error),
    };
  }

  Future<RecipeCatalog> _load() async {
    final saved = _readSaved();
    if (saved == null) return await _download();

    // Recipes saved before allergens came have none, and the server's number
    // may not have moved since. Without internet the saved ones stay.
    final isOld = saved.allIngredients.any((it) => it.allergens == null);
    unawaited(_refresh(isOld ? null : saved.version));

    return saved;
  }

  RecipeCatalog? _readSaved() {
    final text = _store.read(StoreKey.recipeCatalog);
    if (text == null) return null;

    try {
      final json = jsonDecode(text);

      return json is Map<String, Object?> ? RecipeCatalog.fromJson(json) : null;
    } on Exception catch (error) {
      _log.warning('Could not read the saved recipes', error);

      return null;
    }
  }

  Future<RecipeCatalog> _download() async {
    final json = await _source.loadCatalog();
    // Read before it is saved, so broken recipes never replace good ones.
    final catalog = RecipeCatalog.fromJson(json);
    unawaited(_store.write(StoreKey.recipeCatalog, jsonEncode(json)));

    return catalog;
  }

  /// Saves the newest recipes for the next start. Nothing changes under the
  /// user's fingers, and without internet the saved ones stay.
  Future<void> _refresh(int? savedVersion) async {
    try {
      if (await _source.loadVersion() == savedVersion) return;

      await _download();
    } on Exception catch (error) {
      _log.info('Kept the saved recipes', error);
    }
  }

  Future<List<RecipeStep>> _downloadSteps(String id, int? version) async {
    final json = await _source.loadSteps(id);
    final steps = SavedSteps.stepsFromJson(json);
    if (steps.isNotEmpty) {
      unawaited(_savedSteps.write(id, json, version: version));
    }

    return steps;
  }

  /// Saves the newest steps for the next time the recipe is opened.
  Future<void> _refreshSteps(String id, int? version) async {
    try {
      await _downloadSteps(id, version);
    } on Exception catch (error) {
      _log.info('Kept the saved steps of $id', error);
    }
  }
}
