import 'package:json_annotation/json_annotation.dart';
import 'package:logging/logging.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/community/data/dtos/friend_recipe_dto.dart';
import 'package:mise/features/community/domain/entities/author_profile.dart';
import 'package:mise/features/community/domain/entities/friend_recipe.dart';
import 'package:mise/features/community/domain/entities/hidden_reason.dart';
import 'package:mise/features/community/domain/entities/people_list.dart';
import 'package:mise/features/community/domain/entities/person.dart';
import 'package:mise/features/community/domain/entities/report.dart';
import 'package:mise/features/community/domain/repositories/community_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Asks the database functions of the community. The app has no access to
/// the tables behind them (`supabase/README.md`, Community).
class SupabaseCommunityRepository implements CommunityRepository {
  const new(this._client);

  static final _log = Logger('SupabaseCommunityRepository');

  /// What the function `save_public_profile` says about a blocked word.
  static const _badWords = 'bad_words';

  static const _timeout = Duration(seconds: 15);

  final SupabaseClient _client;

  @override
  Future<Result<AuthorProfile>> profile(String handle) async {
    final result = await _rows(
      'public_profile',
      AuthorProfile.fromJson,
      params: {'p_handle': handle},
    );

    return switch (result) {
      Ok(:final value) => switch (value.firstOrNull) {
        final profile? => Ok(profile),
        null => Err(NotFoundFailure(handle)),
      },
      Err(:final failure) => Err(failure),
    };
  }

  @override
  Future<Result<List<Person>>> findPeople(String query) {
    return _rows('find_people', Person.fromJson, params: {'p_query': query});
  }

  @override
  Future<Result<List<Person>>> people(PeopleList list) {
    return _rows('my_people', Person.fromJson, params: {'p_list': list.name});
  }

  @override
  Future<Result<List<FriendRecipe>>> friendRecipes(Set<String> keepIds) {
    return _rows(
      'friend_recipes',
      (row) => FriendRecipeDto.fromJson(row).toEntity(),
      params: {'p_keep': keepIds.toList()},
    );
  }

  @override
  Future<Result<void>> follow(String userId) => _change('follow', userId);

  @override
  Future<Result<void>> unfollow(String userId) => _change('unfollow', userId);

  @override
  Future<Result<void>> block(String userId) => _change('block', userId);

  @override
  Future<Result<void>> unblock(String userId) => _change('unblock', userId);

  @override
  Future<Result<void>> report(Report report) {
    return _run(
      () => _client.rpc<void>(
        'report',
        params: {
          'p_author_id': report.authorId,
          'p_recipe_id': report.recipeId,
          'p_reason': report.reason.code,
          'p_note': report.note,
        },
      ),
    );
  }

  @override
  Future<Result<Map<String, HiddenReason>>> hiddenContent() async {
    final result = await _rows(
      'my_hidden_content',
      (row) => MapEntry(
        row['recipe_id'].toString(),
        HiddenReason.fromCode(row['reason']),
      ),
      params: const {},
    );

    return switch (result) {
      Ok(:final value) => Ok(Map.fromEntries(value)),
      Err(:final failure) => Err(failure),
    };
  }

  @override
  Future<Result<void>> saveProfile({
    required String displayName,
    required String bio,
  }) {
    return _run(
      () => _client.rpc<void>(
        'save_public_profile',
        params: {'p_display_name': displayName, 'p_bio': bio},
      ),
    );
  }

  Future<Result<void>> _change(String function, String userId) {
    return _run(
      () => _client.rpc<void>(function, params: {'p_user_id': userId}),
    );
  }

  Future<Result<List<T>>> _rows<T>(
    String function,
    T Function(Map<String, Object?> row) read, {
    required Map<String, Object?> params,
  }) {
    return _run(() async {
      final rows = await _client.rpc<List<Object?>>(function, params: params);

      return [
        for (final row in rows.whereType<Map<String, Object?>>()) read(row),
      ];
    });
  }

  Future<Result<T>> _run<T>(Future<T> Function() ask) async {
    try {
      return Ok(await ask().timeout(_timeout));
    } on PostgrestException catch (error) {
      _log.warning('The server refused a community request', error);

      return Err(
        error.message == _badWords
            ? BadWordsFailure(error)
            : DataFailure(error),
      );
    } on CheckedFromJsonException catch (error) {
      _log.warning('Could not read the answer', error);

      return Err(DataFailure(error));
    } on Exception catch (error) {
      return Err(NetworkFailure(error));
    }
  }
}
