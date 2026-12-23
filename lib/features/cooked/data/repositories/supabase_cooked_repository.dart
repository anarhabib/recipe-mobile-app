import 'dart:typed_data';

import 'package:json_annotation/json_annotation.dart';
import 'package:logging/logging.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/photos/own_photo_remote.dart';
import 'package:mise/core/photos/random_photo_name.dart';
import 'package:mise/features/cooked/domain/entities/recipe_cooks.dart';
import 'package:mise/features/cooked/domain/repositories/cooked_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Asks the database functions about cooked dishes. The app has no access to
/// the table behind them (`supabase/README.md`, Community).
class SupabaseCookedRepository implements CookedRepository {
  const new(this._client, {required this._photos});

  static final _log = Logger('SupabaseCookedRepository');
  static const _timeout = Duration(seconds: 15);

  final SupabaseClient _client;
  final OwnPhotoRemote _photos;

  @override
  Future<Result<RecipeCooks>> cooksOf(String recipeId) {
    return _run(() async {
      final json = await _ask<Map<String, Object?>>('recipe_cooks', {
        'p_recipe_id': recipeId,
      });

      return RecipeCooks.fromJson(json);
    });
  }

  /// The photo goes first, so a post never points to one that isn't there.
  @override
  Future<Result<void>> share(String recipeId, Uint8List jpeg) {
    return _run(() async {
      final userId = _userId;
      final name = randomPhotoName();
      await _photos.upload(userId, name, jpeg);

      final String? old;
      try {
        old = await _ask('share_cooked', {
          'p_recipe_id': recipeId,
          'p_photo': name,
        });
      } on PostgrestException {
        // Refused, so nothing shows the photo.
        await _drop(userId, name);
        rethrow;
      }
      if (old != null) await _drop(userId, old);
    });
  }

  @override
  Future<Result<void>> remove(int postId) {
    return _run(() async {
      final old = await _ask<String?>('remove_cooked', {'p_post_id': postId});
      if (old != null) await _drop(_userId, old);
    });
  }

  @override
  Future<Result<int>> totalOf(String userId) {
    return _run(() => _ask('cooked_total', {'p_user_id': userId}));
  }

  @override
  Future<Result<int>> countBy(String userId) {
    return _run(() => _ask('cooks_by', {'p_user_id': userId}));
  }

  String get _userId {
    final id = _client.auth.currentUser?.id;

    return id ?? (throw const DataFailure('Nobody is signed in'));
  }

  Future<T> _ask<T>(String function, Map<String, Object?> params) {
    return _client.rpc<T>(function, params: params).timeout(_timeout);
  }

  /// Nobody sees the file any more, so one that stays harms nothing. It goes
  /// with the account at the latest.
  Future<void> _drop(String userId, String name) async {
    try {
      await _photos.remove(userId, [name]);
    } on Exception catch (error) {
      _log.info('An old cooked photo stayed in the account', error);
    }
  }

  Future<Result<T>> _run<T>(Future<T> Function() ask) async {
    try {
      return Ok(await ask());
    } on Failure catch (failure) {
      return Err(failure);
    } on PostgrestException catch (error) {
      _log.warning('The server refused a request about cooking', error);

      return Err(DataFailure(error));
    } on CheckedFromJsonException catch (error) {
      _log.warning('Could not read the answer', error);

      return Err(DataFailure(error));
    } on Exception catch (error) {
      return Err(NetworkFailure(error));
    }
  }
}
