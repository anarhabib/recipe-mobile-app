import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/community/domain/services/family_rules.dart';

part 'family_invite.freezed.dart';
part 'family_invite.g.dart';

/// What somebody with a code reads about a family before they join it.
@freezed
abstract class FamilyInvite with _$FamilyInvite {
  const factory({
    required String name,

    /// The `@name` of who invites, without the @.
    required String ownerHandle,
    required int memberCount,
  }) = _FamilyInvite;

  const new _();

  factory fromJson(Map<String, Object?> json) => _$FamilyInviteFromJson(json);

  bool get isFull => memberCount >= FamilyRules.maxMembers;
}
