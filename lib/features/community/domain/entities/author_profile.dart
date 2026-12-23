import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/community/domain/entities/person.dart';

part 'author_profile.freezed.dart';
part 'author_profile.g.dart';

/// A public profile: everything somebody else may know about a user.
@freezed
abstract class AuthorProfile with _$AuthorProfile {
  const factory({
    required String id,
    required String handle,
    String? displayName,
    String? bio,

    /// The file name of their photo. Null shows a letter.
    String? photo,
    @Default(false) bool isFollowing,

    /// How many recipes they share with their followers.
    @Default(0) int recipeCount,
    @Default(0) int followerCount,

    /// How many people they follow.
    @Default(0) int followingCount,
  }) = _AuthorProfile;

  const new _();

  factory fromJson(Map<String, Object?> json) => _$AuthorProfileFromJson(json);

  Person get person => Person(
    id: id,
    handle: handle,
    displayName: displayName,
    photo: photo,
    isFollowing: isFollowing,
  );
}
