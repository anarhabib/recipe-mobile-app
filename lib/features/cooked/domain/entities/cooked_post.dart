import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/core/photos/own_photo_name.dart';
import 'package:nush/features/community/domain/entities/person.dart';

part 'cooked_post.freezed.dart';
part 'cooked_post.g.dart';

/// Somebody's photo of a dish they cooked, under its recipe.
@freezed
abstract class CookedPost with _$CookedPost {
  const factory({
    required int id,
    required String userId,

    /// The unique name of who cooked it, without the @.
    required String handle,

    /// The photo's file name.
    required String photo,
    required DateTime cookedAt,
    String? displayName,

    /// The file name of their profile photo.
    String? authorPhoto,

    /// Whether it is the user's own.
    @Default(false) bool isMine,
  }) = _CookedPost;

  const new _();

  factory fromJson(Map<String, Object?> json) => _$CookedPostFromJson(json);

  Person get author => Person(
    id: userId,
    handle: handle,
    displayName: displayName,
    photo: authorPhoto,
  );

  /// What a photo widget is given to show the photo.
  String get image => OwnPhotoName.cookedImageBy(userId, photo);

  /// Its id in reports and among hidden things. The server writes the same.
  String get contentId => 'cooked:$id';
}
