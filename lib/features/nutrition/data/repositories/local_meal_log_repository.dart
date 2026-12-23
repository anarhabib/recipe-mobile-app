import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:logging/logging.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/storage/local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/features/nutrition/data/dtos/meal_log_dto.dart';
import 'package:nush/features/nutrition/domain/entities/meal_log.dart';
import 'package:nush/features/nutrition/domain/repositories/meal_log_repository.dart';

/// The diary saved on the phone as one JSON list.
class LocalMealLogRepository implements MealLogRepository {
  const new(this._store);

  static final _log = Logger('LocalMealLogRepository');

  final LocalStore _store;

  /// Text that can't be read gives an empty diary, because an error would
  /// come back on every start.
  @override
  Future<Result<List<MealLog>>> logs() async {
    final text = _store.read(StoreKey.mealLogs);
    if (text == null) return const Ok([]);

    try {
      final json = jsonDecode(text);
      if (json is List<Object?>) {
        return Ok([for (final item in json) ?_mealFrom(item)]);
      }
      _log.warning('The saved diary is not a list');
    } on FormatException catch (error) {
      _log.warning('Could not read the saved diary', error);
    }

    return const Ok([]);
  }

  @override
  Future<Result<void>> save(List<MealLog> logs) async {
    final dtos = [for (final log in logs) MealLogDto.fromEntity(log)];

    try {
      await _store.write(StoreKey.mealLogs, jsonEncode(dtos));

      return const Ok(null);
    } on Object catch (error) {
      // Not only exceptions: Hive throws a HiveError, which is an Error.
      _log.warning('Could not save the diary', error);

      return Err(DataFailure(error));
    }
  }

  /// Null for a meal that can't be read, so one broken meal doesn't lose
  /// all the others.
  static MealLog? _mealFrom(Object? json) {
    if (json is! Map<String, Object?>) return null;

    try {
      return MealLogDto.fromJson(json).toEntity();
    } on CheckedFromJsonException catch (error) {
      _log.warning('Skipped a saved meal', error);
    } on FormatException catch (error) {
      _log.warning('Skipped a saved meal', error);
    }

    return null;
  }
}
