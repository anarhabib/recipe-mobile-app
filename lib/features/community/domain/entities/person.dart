import 'package:freezed_annotation/freezed_annotation.dart';

part 'person.freezed.dart';
part 'person.g.dart';

/// Another user, as a list of people shows them.
@freezed
abstract class Person with _$Person {
  const factory({
    /// The id of the account.
    required String id,

    /// The unique name, without the @.
    required String handle,

    /// What they call themselves. Null shows only the `@name`.
    String? displayName,

    /// The file name of their photo. Null shows a letter.
    String? photo,

    /// Whether the user of this phone follows them.
    @Default(false) bool isFollowing,
  }) = _Person;

  const new _();

  factory fromJson(Map<String, Object?> json) => _$PersonFromJson(json);

  /// The big name: their own words, or else the `@name`.
  String get title => displayName ?? '@$handle';
}
