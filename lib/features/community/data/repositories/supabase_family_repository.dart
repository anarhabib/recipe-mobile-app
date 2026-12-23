import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/community/data/sources/community_server.dart';
import 'package:mise/features/community/domain/entities/family.dart';
import 'package:mise/features/community/domain/entities/family_invite.dart';
import 'package:mise/features/community/domain/entities/family_member.dart';
import 'package:mise/features/community/domain/entities/person.dart';
import 'package:mise/features/community/domain/repositories/family_repository.dart';

/// Asks the database functions for families. The app has no access to the
/// tables behind them (`supabase/README.md`, Families).
class SupabaseFamilyRepository implements FamilyRepository {
  const new(this._server);

  final CommunityServer _server;

  /// The server sends a row for each member, and the name is in all of them.
  @override
  Future<Result<Family?>> myFamily() async {
    final result = await _server.rows(
      'my_family',
      (row) => (
        name: row['family_name'].toString(),
        member: FamilyMember(
          person: Person.fromJson(row),
          isOwner: row['is_owner'] == true,
        ),
      ),
    );

    return switch (result) {
      Ok(value: []) => const Ok(null),
      Ok(:final value) => Ok(
        Family(
          name: value.first.name,
          members: [for (final row in value) row.member],
        ),
      ),
      Err(:final failure) => Err(failure),
    };
  }

  @override
  Future<Result<void>> create(String name) {
    return _server.change('create_family', params: {'p_name': name});
  }

  @override
  Future<Result<String>> inviteCode() => _server.text('family_code');

  @override
  Future<Result<FamilyInvite>> invite(String code) async {
    final result = await _server.rows(
      'family_by_code',
      FamilyInvite.fromJson,
      params: {'p_code': code},
    );

    return switch (result) {
      Ok(value: []) => Err(NotFoundFailure(code)),
      Ok(:final value) => Ok(value.first),
      Err(:final failure) => Err(failure),
    };
  }

  @override
  Future<Result<void>> join(String code) {
    return _server.change('join_family', params: {'p_code': code});
  }

  @override
  Future<Result<void>> leave() => _server.change('leave_family');

  @override
  Future<Result<void>> remove(String userId) {
    return _server.change(
      'remove_family_member',
      params: {'p_user_id': userId},
    );
  }
}
