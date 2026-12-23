import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/community/domain/entities/person.dart';

part 'family_member.freezed.dart';

/// Somebody in the user's family, or the user themselves.
@freezed
abstract class FamilyMember with _$FamilyMember {
  const factory({
    required Person person,

    /// Who invites others and can remove them.
    @Default(false) bool isOwner,
  }) = _FamilyMember;
}
