import 'dart:convert';

import 'package:logging/logging.dart';
import 'package:nush/core/storage/local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/features/recipes/data/dtos/recipe_step_dto.dart';
import 'package:nush/features/recipes/domain/entities/recipe_step.dart';

/// Keeps the cooking steps of opened recipes on the phone, so they can be
/// cooked without internet. The recipe saved longest ago goes first.
class SavedSteps {
  const new(this._store);

  static final _log = Logger('SavedSteps');

  /// About 2.6 KB each.
  static const mostRecipes = 100;

  final LocalStore _store;

  /// The steps of the recipe with [id] and the catalog version they were
  /// saved with, or null when there are none.
  ({int? version, List<RecipeStep> steps})? read(String id) {
    final saved = _readAll()[id];
    if (saved is! Map<String, Object?>) return null;

    try {
      final steps = saved['steps']! as List<Object?>;

      return (
        version: saved['version'] as int?,
        steps: stepsFromJson(steps.cast()),
      );
      // A wrong shape is a TypeError, which is no Exception.
      // ignore: avoid_catches_without_on_clauses
    } catch (error) {
      _log.warning('Could not read the saved steps of $id', error);

      return null;
    }
  }

  Future<void> write(
    String id,
    List<Map<String, Object?>> steps, {
    required int? version,
  }) {
    // Taken out first, so it goes to the end, where the newest are.
    final all = _readAll()..remove(id);
    all[id] = {'version': version, 'steps': steps};
    while (all.length > mostRecipes) {
      all.remove(all.keys.first);
    }

    return _store.write(StoreKey.recipeSteps, jsonEncode(all));
  }

  static List<RecipeStep> stepsFromJson(List<Map<String, Object?>> json) {
    return [for (final step in json) RecipeStepDto.fromJson(step).toEntity()];
  }

  Map<String, Object?> _readAll() {
    final text = _store.read(StoreKey.recipeSteps);
    if (text == null) return {};

    try {
      final json = jsonDecode(text);

      return json is Map<String, Object?> ? json : {};
    } on FormatException catch (error) {
      _log.warning('Could not read the saved steps', error);

      return {};
    }
  }
}
