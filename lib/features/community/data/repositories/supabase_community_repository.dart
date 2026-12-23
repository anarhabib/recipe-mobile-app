import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/features/community/data/dtos/friend_recipe_dto.dart';
import 'package:nush/features/community/data/sources/community_server.dart';
import 'package:nush/features/community/domain/entities/author_profile.dart';
import 'package:nush/features/community/domain/entities/friend_recipe.dart';
import 'package:nush/features/community/domain/entities/hidden_reason.dart';
import 'package:nush/features/community/domain/entities/people_list.dart';
import 'package:nush/features/community/domain/entities/person.dart';
import 'package:nush/features/community/domain/entities/report.dart';
import 'package:nush/features/community/domain/repositories/community_repository.dart';

/// Asks the database functions of the community. The app has no access to
/// the tables behind them (`supabase/README.md`, Community).
class SupabaseCommunityRepository implements CommunityRepository {
  const new(this._server);

  final CommunityServer _server;

  @override
  Future<Result<AuthorProfile>> profile(String handle) async {
    final result = await _server.rows(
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
    return _server.rows(
      'find_people',
      Person.fromJson,
      params: {'p_query': query},
    );
  }

  @override
  Future<Result<List<Person>>> people(PeopleList list) {
    return _server.rows(
      'my_people',
      Person.fromJson,
      params: {'p_list': list.name},
    );
  }

  @override
  Future<Result<List<FriendRecipe>>> friendRecipes(Set<String> keepIds) {
    return _server.rows(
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
    return _server.change(
      'report',
      params: {
        'p_author_id': report.authorId,
        'p_recipe_id': report.recipeId,
        'p_reason': report.reason.code,
        'p_note': report.note,
      },
    );
  }

  @override
  Future<Result<Map<String, HiddenReason>>> hiddenContent() async {
    final result = await _server.rows(
      'my_hidden_content',
      (row) => MapEntry(
        row['recipe_id'].toString(),
        HiddenReason.fromCode(row['reason']),
      ),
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
    return _server.change(
      'save_public_profile',
      params: {'p_display_name': displayName, 'p_bio': bio},
    );
  }

  Future<Result<void>> _change(String function, String userId) {
    return _server.change(function, params: {'p_user_id': userId});
  }
}
