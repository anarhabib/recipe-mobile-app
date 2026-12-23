// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'author_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuthorProfile {

 String get id; String get handle; String? get displayName; String? get bio;/// The file name of their photo. Null shows a letter.
 String? get photo; bool get isFollowing;/// How many recipes they share with their followers.
 int get recipeCount; int get followerCount;/// How many people they follow.
 int get followingCount;
/// Create a copy of AuthorProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthorProfileCopyWith<AuthorProfile> get copyWith => _$AuthorProfileCopyWithImpl<AuthorProfile>(this as AuthorProfile, _$identity);

  /// Serializes this AuthorProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AuthorProfile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthorProfile&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.handle, _this.handle) || other.handle == _this.handle)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&(identical(other.bio, _this.bio) || other.bio == _this.bio)&&(identical(other.photo, _this.photo) || other.photo == _this.photo)&&(identical(other.isFollowing, _this.isFollowing) || other.isFollowing == _this.isFollowing)&&(identical(other.recipeCount, _this.recipeCount) || other.recipeCount == _this.recipeCount)&&(identical(other.followerCount, _this.followerCount) || other.followerCount == _this.followerCount)&&(identical(other.followingCount, _this.followingCount) || other.followingCount == _this.followingCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuthorProfile;
  return Object.hash(runtimeType,_this.id,_this.handle,_this.displayName,_this.bio,_this.photo,_this.isFollowing,_this.recipeCount,_this.followerCount,_this.followingCount);
}

@override
String toString() {
  final _this = this as AuthorProfile;
  return 'AuthorProfile(id: ${_this.id}, handle: ${_this.handle}, displayName: ${_this.displayName}, bio: ${_this.bio}, photo: ${_this.photo}, isFollowing: ${_this.isFollowing}, recipeCount: ${_this.recipeCount}, followerCount: ${_this.followerCount}, followingCount: ${_this.followingCount})';
}


}

/// @nodoc
abstract mixin class $AuthorProfileCopyWith<$Res>  {
  factory $AuthorProfileCopyWith(AuthorProfile value, $Res Function(AuthorProfile) _then) = _$AuthorProfileCopyWithImpl;
@useResult
$Res call({
 String id, String handle, String? displayName, String? bio, String? photo, bool isFollowing, int recipeCount, int followerCount, int followingCount
});




}
/// @nodoc
class _$AuthorProfileCopyWithImpl<$Res>
    implements $AuthorProfileCopyWith<$Res> {
  _$AuthorProfileCopyWithImpl(this._self, this._then);

  final AuthorProfile _self;
  final $Res Function(AuthorProfile) _then;

/// Create a copy of AuthorProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? handle = null,Object? displayName = freezed,Object? bio = freezed,Object? photo = freezed,Object? isFollowing = null,Object? recipeCount = null,Object? followerCount = null,Object? followingCount = null,}) {
  return _then(AuthorProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,handle: null == handle ? _self.handle : handle // ignore: cast_nullable_to_non_nullable
as String,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,photo: freezed == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as String?,isFollowing: null == isFollowing ? _self.isFollowing : isFollowing // ignore: cast_nullable_to_non_nullable
as bool,recipeCount: null == recipeCount ? _self.recipeCount : recipeCount // ignore: cast_nullable_to_non_nullable
as int,followerCount: null == followerCount ? _self.followerCount : followerCount // ignore: cast_nullable_to_non_nullable
as int,followingCount: null == followingCount ? _self.followingCount : followingCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthorProfile].
extension AuthorProfilePatterns on AuthorProfile {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthorProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthorProfile() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthorProfile value)  $default,){
final _that = this;
switch (_that) {
case _AuthorProfile():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthorProfile value)?  $default,){
final _that = this;
switch (_that) {
case _AuthorProfile() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String handle,  String? displayName,  String? bio,  String? photo,  bool isFollowing,  int recipeCount,  int followerCount,  int followingCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthorProfile() when $default != null:
return $default(_that.id,_that.handle,_that.displayName,_that.bio,_that.photo,_that.isFollowing,_that.recipeCount,_that.followerCount,_that.followingCount);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String handle,  String? displayName,  String? bio,  String? photo,  bool isFollowing,  int recipeCount,  int followerCount,  int followingCount)  $default,) {final _that = this;
switch (_that) {
case _AuthorProfile():
return $default(_that.id,_that.handle,_that.displayName,_that.bio,_that.photo,_that.isFollowing,_that.recipeCount,_that.followerCount,_that.followingCount);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String handle,  String? displayName,  String? bio,  String? photo,  bool isFollowing,  int recipeCount,  int followerCount,  int followingCount)?  $default,) {final _that = this;
switch (_that) {
case _AuthorProfile() when $default != null:
return $default(_that.id,_that.handle,_that.displayName,_that.bio,_that.photo,_that.isFollowing,_that.recipeCount,_that.followerCount,_that.followingCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthorProfile extends AuthorProfile {
  const _AuthorProfile({required this.id, required this.handle, this.displayName, this.bio, this.photo, this.isFollowing = false, this.recipeCount = 0, this.followerCount = 0, this.followingCount = 0}): super._();
  factory _AuthorProfile.fromJson(Map<String, dynamic> json) => _$AuthorProfileFromJson(json);

@override final  String id;
@override final  String handle;
@override final  String? displayName;
@override final  String? bio;
/// The file name of their photo. Null shows a letter.
@override final  String? photo;
@override@JsonKey() final  bool isFollowing;
/// How many recipes they share with their followers.
@override@JsonKey() final  int recipeCount;
@override@JsonKey() final  int followerCount;
/// How many people they follow.
@override@JsonKey() final  int followingCount;

/// Create a copy of AuthorProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthorProfileCopyWith<_AuthorProfile> get copyWith => __$AuthorProfileCopyWithImpl<_AuthorProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthorProfileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthorProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.handle, handle) || other.handle == handle)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.photo, photo) || other.photo == photo)&&(identical(other.isFollowing, isFollowing) || other.isFollowing == isFollowing)&&(identical(other.recipeCount, recipeCount) || other.recipeCount == recipeCount)&&(identical(other.followerCount, followerCount) || other.followerCount == followerCount)&&(identical(other.followingCount, followingCount) || other.followingCount == followingCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,handle,displayName,bio,photo,isFollowing,recipeCount,followerCount,followingCount);
}

@override
String toString() {
    return 'AuthorProfile(id: $id, handle: $handle, displayName: $displayName, bio: $bio, photo: $photo, isFollowing: $isFollowing, recipeCount: $recipeCount, followerCount: $followerCount, followingCount: $followingCount)';
}


}

/// @nodoc
abstract mixin class _$AuthorProfileCopyWith<$Res> implements $AuthorProfileCopyWith<$Res> {
  factory _$AuthorProfileCopyWith(_AuthorProfile value, $Res Function(_AuthorProfile) _then) = __$AuthorProfileCopyWithImpl;
@override @useResult
$Res call({
 String id, String handle, String? displayName, String? bio, String? photo, bool isFollowing, int recipeCount, int followerCount, int followingCount
});




}
/// @nodoc
class __$AuthorProfileCopyWithImpl<$Res>
    implements _$AuthorProfileCopyWith<$Res> {
  __$AuthorProfileCopyWithImpl(this._self, this._then);

  final _AuthorProfile _self;
  final $Res Function(_AuthorProfile) _then;

/// Create a copy of AuthorProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? handle = null,Object? displayName = freezed,Object? bio = freezed,Object? photo = freezed,Object? isFollowing = null,Object? recipeCount = null,Object? followerCount = null,Object? followingCount = null,}) {
  return _then(_AuthorProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,handle: null == handle ? _self.handle : handle // ignore: cast_nullable_to_non_nullable
as String,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,photo: freezed == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as String?,isFollowing: null == isFollowing ? _self.isFollowing : isFollowing // ignore: cast_nullable_to_non_nullable
as bool,recipeCount: null == recipeCount ? _self.recipeCount : recipeCount // ignore: cast_nullable_to_non_nullable
as int,followerCount: null == followerCount ? _self.followerCount : followerCount // ignore: cast_nullable_to_non_nullable
as int,followingCount: null == followingCount ? _self.followingCount : followingCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
