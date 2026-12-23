import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/core/flags/user_plan.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

/// The user's row in the table `profiles`.
@freezed
abstract class UserProfile with _$UserProfile {
  const factory({
    /// The id of the account.
    required String id,

    /// The unique name, without the @. Null until the user has picked one:
    /// the server has no row for them yet.
    String? handle,

    /// The file name of the photo the user picked. Null without one.
    String? photo,

    /// Only the server changes it. A plan this app doesn't know is free.
    @Default(UserPlan.free)
    @JsonKey(unknownEnumValue: UserPlan.free)
    UserPlan plan,
  }) = _UserProfile;

  factory fromJson(Map<String, Object?> json) => _$UserProfileFromJson(json);
}
