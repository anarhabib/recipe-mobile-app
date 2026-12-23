import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/features/community/domain/entities/family.dart';
import 'package:nush/features/community/domain/entities/family_invite.dart';
import 'package:nush/features/community/domain/repositories/family_repository.dart';

/// A server with one family somebody can be invited to. Joining, leaving and
/// removing change [family].
class FakeFamilyRepository implements FamilyRepository {
  new({this.family, this.invitedTo, this.code = 'k3x9m2pq7r'});

  Family? family;

  /// The family behind [code], if the user is invited.
  final Family? invitedTo;
  final String code;

  final List<String> removed = [];

  /// When it is set, every request fails with it.
  Failure? failure;

  Result<T> _answer<T>(T Function() value) {
    final failure = this.failure;

    return failure == null ? Ok(value()) : Err(failure);
  }

  @override
  Future<Result<Family?>> myFamily() async => _answer(() => family);

  @override
  Future<Result<void>> create(String name) async =>
      _answer(() => family = Family(name: name, members: const []));

  @override
  Future<Result<String>> inviteCode() async => _answer(() => code);

  @override
  Future<Result<FamilyInvite>> invite(String code) async {
    final invitedTo = this.invitedTo;
    if (code != this.code || invitedTo == null) {
      return Err(NotFoundFailure(code));
    }

    return _answer(
      () => FamilyInvite(
        name: invitedTo.name,
        ownerHandle: invitedTo.members.first.person.handle,
        memberCount: invitedTo.members.length,
      ),
    );
  }

  @override
  Future<Result<void>> join(String code) async =>
      _answer(() => family = invitedTo);

  @override
  Future<Result<void>> leave() async => _answer(() => family = null);

  @override
  Future<Result<void>> remove(String userId) async => _answer(() {
    removed.add(userId);
    final old = family;
    if (old == null) return;

    family = old.copyWith(
      members: [
        for (final member in old.members)
          if (member.person.id != userId) member,
      ],
    );
  });
}
