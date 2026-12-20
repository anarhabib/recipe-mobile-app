// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'signed_in_user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SignedInUser {

 String get id; String get email;/// The full name from Google. Null for an account made with an email.
 String? get fullName;/// The address of the photo from Google. Null for an account made with
/// an email.
 String? get photoUrl;
/// Create a copy of SignedInUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignedInUserCopyWith<SignedInUser> get copyWith => _$SignedInUserCopyWithImpl<SignedInUser>(this as SignedInUser, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SignedInUser;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignedInUser&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.photoUrl, _this.photoUrl) || other.photoUrl == _this.photoUrl));
}


@override
int get hashCode {
  final _this = this as SignedInUser;
  return Object.hash(runtimeType,_this.id,_this.email,_this.fullName,_this.photoUrl);
}

@override
String toString() {
  final _this = this as SignedInUser;
  return 'SignedInUser(id: ${_this.id}, email: ${_this.email}, fullName: ${_this.fullName}, photoUrl: ${_this.photoUrl})';
}


}

/// @nodoc
abstract mixin class $SignedInUserCopyWith<$Res>  {
  factory $SignedInUserCopyWith(SignedInUser value, $Res Function(SignedInUser) _then) = _$SignedInUserCopyWithImpl;
@useResult
$Res call({
 String id, String email, String? fullName, String? photoUrl
});




}
/// @nodoc
class _$SignedInUserCopyWithImpl<$Res>
    implements $SignedInUserCopyWith<$Res> {
  _$SignedInUserCopyWithImpl(this._self, this._then);

  final SignedInUser _self;
  final $Res Function(SignedInUser) _then;

/// Create a copy of SignedInUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? email = null,Object? fullName = freezed,Object? photoUrl = freezed,}) {
  return _then(SignedInUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SignedInUser].
extension SignedInUserPatterns on SignedInUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignedInUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignedInUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignedInUser value)  $default,){
final _that = this;
switch (_that) {
case _SignedInUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignedInUser value)?  $default,){
final _that = this;
switch (_that) {
case _SignedInUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String email,  String? fullName,  String? photoUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignedInUser() when $default != null:
return $default(_that.id,_that.email,_that.fullName,_that.photoUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String email,  String? fullName,  String? photoUrl)  $default,) {final _that = this;
switch (_that) {
case _SignedInUser():
return $default(_that.id,_that.email,_that.fullName,_that.photoUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String email,  String? fullName,  String? photoUrl)?  $default,) {final _that = this;
switch (_that) {
case _SignedInUser() when $default != null:
return $default(_that.id,_that.email,_that.fullName,_that.photoUrl);case _:
  return null;

}
}

}

/// @nodoc


class _SignedInUser implements SignedInUser {
  const _SignedInUser({required this.id, required this.email, this.fullName, this.photoUrl});
  

@override final  String id;
@override final  String email;
/// The full name from Google. Null for an account made with an email.
@override final  String? fullName;
/// The address of the photo from Google. Null for an account made with
/// an email.
@override final  String? photoUrl;

/// Create a copy of SignedInUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignedInUserCopyWith<_SignedInUser> get copyWith => __$SignedInUserCopyWithImpl<_SignedInUser>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignedInUser&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,email,fullName,photoUrl);
}

@override
String toString() {
    return 'SignedInUser(id: $id, email: $email, fullName: $fullName, photoUrl: $photoUrl)';
}


}

/// @nodoc
abstract mixin class _$SignedInUserCopyWith<$Res> implements $SignedInUserCopyWith<$Res> {
  factory _$SignedInUserCopyWith(_SignedInUser value, $Res Function(_SignedInUser) _then) = __$SignedInUserCopyWithImpl;
@override @useResult
$Res call({
 String id, String email, String? fullName, String? photoUrl
});




}
/// @nodoc
class __$SignedInUserCopyWithImpl<$Res>
    implements _$SignedInUserCopyWith<$Res> {
  __$SignedInUserCopyWithImpl(this._self, this._then);

  final _SignedInUser _self;
  final $Res Function(_SignedInUser) _then;

/// Create a copy of SignedInUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? email = null,Object? fullName = freezed,Object? photoUrl = freezed,}) {
  return _then(_SignedInUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
