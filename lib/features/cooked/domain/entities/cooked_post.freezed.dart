// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cooked_post.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CookedPost {

 int get id; String get userId;/// The unique name of who cooked it, without the @.
 String get handle;/// The photo's file name.
 String get photo; DateTime get cookedAt; String? get displayName;/// The file name of their profile photo.
 String? get authorPhoto;/// Whether it is the user's own.
 bool get isMine;
/// Create a copy of CookedPost
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CookedPostCopyWith<CookedPost> get copyWith => _$CookedPostCopyWithImpl<CookedPost>(this as CookedPost, _$identity);

  /// Serializes this CookedPost to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CookedPost;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CookedPost&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.handle, _this.handle) || other.handle == _this.handle)&&(identical(other.photo, _this.photo) || other.photo == _this.photo)&&(identical(other.cookedAt, _this.cookedAt) || other.cookedAt == _this.cookedAt)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&(identical(other.authorPhoto, _this.authorPhoto) || other.authorPhoto == _this.authorPhoto)&&(identical(other.isMine, _this.isMine) || other.isMine == _this.isMine));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CookedPost;
  return Object.hash(runtimeType,_this.id,_this.userId,_this.handle,_this.photo,_this.cookedAt,_this.displayName,_this.authorPhoto,_this.isMine);
}

@override
String toString() {
  final _this = this as CookedPost;
  return 'CookedPost(id: ${_this.id}, userId: ${_this.userId}, handle: ${_this.handle}, photo: ${_this.photo}, cookedAt: ${_this.cookedAt}, displayName: ${_this.displayName}, authorPhoto: ${_this.authorPhoto}, isMine: ${_this.isMine})';
}


}

/// @nodoc
abstract mixin class $CookedPostCopyWith<$Res>  {
  factory $CookedPostCopyWith(CookedPost value, $Res Function(CookedPost) _then) = _$CookedPostCopyWithImpl;
@useResult
$Res call({
 int id, String userId, String handle, String photo, DateTime cookedAt, String? displayName, String? authorPhoto, bool isMine
});




}
/// @nodoc
class _$CookedPostCopyWithImpl<$Res>
    implements $CookedPostCopyWith<$Res> {
  _$CookedPostCopyWithImpl(this._self, this._then);

  final CookedPost _self;
  final $Res Function(CookedPost) _then;

/// Create a copy of CookedPost
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? handle = null,Object? photo = null,Object? cookedAt = null,Object? displayName = freezed,Object? authorPhoto = freezed,Object? isMine = null,}) {
  return _then(CookedPost(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,handle: null == handle ? _self.handle : handle // ignore: cast_nullable_to_non_nullable
as String,photo: null == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as String,cookedAt: null == cookedAt ? _self.cookedAt : cookedAt // ignore: cast_nullable_to_non_nullable
as DateTime,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,authorPhoto: freezed == authorPhoto ? _self.authorPhoto : authorPhoto // ignore: cast_nullable_to_non_nullable
as String?,isMine: null == isMine ? _self.isMine : isMine // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CookedPost].
extension CookedPostPatterns on CookedPost {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CookedPost value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CookedPost() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CookedPost value)  $default,){
final _that = this;
switch (_that) {
case _CookedPost():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CookedPost value)?  $default,){
final _that = this;
switch (_that) {
case _CookedPost() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String userId,  String handle,  String photo,  DateTime cookedAt,  String? displayName,  String? authorPhoto,  bool isMine)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CookedPost() when $default != null:
return $default(_that.id,_that.userId,_that.handle,_that.photo,_that.cookedAt,_that.displayName,_that.authorPhoto,_that.isMine);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String userId,  String handle,  String photo,  DateTime cookedAt,  String? displayName,  String? authorPhoto,  bool isMine)  $default,) {final _that = this;
switch (_that) {
case _CookedPost():
return $default(_that.id,_that.userId,_that.handle,_that.photo,_that.cookedAt,_that.displayName,_that.authorPhoto,_that.isMine);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String userId,  String handle,  String photo,  DateTime cookedAt,  String? displayName,  String? authorPhoto,  bool isMine)?  $default,) {final _that = this;
switch (_that) {
case _CookedPost() when $default != null:
return $default(_that.id,_that.userId,_that.handle,_that.photo,_that.cookedAt,_that.displayName,_that.authorPhoto,_that.isMine);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CookedPost extends CookedPost {
  const _CookedPost({required this.id, required this.userId, required this.handle, required this.photo, required this.cookedAt, this.displayName, this.authorPhoto, this.isMine = false}): super._();
  factory _CookedPost.fromJson(Map<String, dynamic> json) => _$CookedPostFromJson(json);

@override final  int id;
@override final  String userId;
/// The unique name of who cooked it, without the @.
@override final  String handle;
/// The photo's file name.
@override final  String photo;
@override final  DateTime cookedAt;
@override final  String? displayName;
/// The file name of their profile photo.
@override final  String? authorPhoto;
/// Whether it is the user's own.
@override@JsonKey() final  bool isMine;

/// Create a copy of CookedPost
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CookedPostCopyWith<_CookedPost> get copyWith => __$CookedPostCopyWithImpl<_CookedPost>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CookedPostToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CookedPost&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.handle, handle) || other.handle == handle)&&(identical(other.photo, photo) || other.photo == photo)&&(identical(other.cookedAt, cookedAt) || other.cookedAt == cookedAt)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.authorPhoto, authorPhoto) || other.authorPhoto == authorPhoto)&&(identical(other.isMine, isMine) || other.isMine == isMine));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userId,handle,photo,cookedAt,displayName,authorPhoto,isMine);
}

@override
String toString() {
    return 'CookedPost(id: $id, userId: $userId, handle: $handle, photo: $photo, cookedAt: $cookedAt, displayName: $displayName, authorPhoto: $authorPhoto, isMine: $isMine)';
}


}

/// @nodoc
abstract mixin class _$CookedPostCopyWith<$Res> implements $CookedPostCopyWith<$Res> {
  factory _$CookedPostCopyWith(_CookedPost value, $Res Function(_CookedPost) _then) = __$CookedPostCopyWithImpl;
@override @useResult
$Res call({
 int id, String userId, String handle, String photo, DateTime cookedAt, String? displayName, String? authorPhoto, bool isMine
});




}
/// @nodoc
class __$CookedPostCopyWithImpl<$Res>
    implements _$CookedPostCopyWith<$Res> {
  __$CookedPostCopyWithImpl(this._self, this._then);

  final _CookedPost _self;
  final $Res Function(_CookedPost) _then;

/// Create a copy of CookedPost
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? handle = null,Object? photo = null,Object? cookedAt = null,Object? displayName = freezed,Object? authorPhoto = freezed,Object? isMine = null,}) {
  return _then(_CookedPost(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,handle: null == handle ? _self.handle : handle // ignore: cast_nullable_to_non_nullable
as String,photo: null == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as String,cookedAt: null == cookedAt ? _self.cookedAt : cookedAt // ignore: cast_nullable_to_non_nullable
as DateTime,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,authorPhoto: freezed == authorPhoto ? _self.authorPhoto : authorPhoto // ignore: cast_nullable_to_non_nullable
as String?,isMine: null == isMine ? _self.isMine : isMine // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
