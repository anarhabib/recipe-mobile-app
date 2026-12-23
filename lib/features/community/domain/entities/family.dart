import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/community/domain/entities/family_member.dart';

part 'family.freezed.dart';

/// The user's family: a small group that shares recipes only its members
/// see. A user is in one at most.
@freezed
abstract class Family with _$Family {
  const factory({
    required String name,

    /// The owner first, then who joined first. The user is one of them.
    required List<FamilyMember> members,
  }) = _Family;

  const new _();

  /// Whether the user with [userId] can invite and remove others.
  bool isOwnedBy(String? userId) {
    return members.any((it) => it.isOwner && it.person.id == userId);
  }
}
