// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'account_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AccountState {

/// Null when nobody is signed in.
 SignedInUser? get user;/// Null while it isn't loaded yet, or couldn't be.
 UserProfile? get profile; bool get isLoading;/// The user came from the "forgot password" email and must pick a new
/// password.
 bool get needsNewPassword;/// The link from an email was too old, so nobody was signed in.
 bool get hasExpiredLink;
/// Create a copy of AccountState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountStateCopyWith<AccountState> get copyWith => _$AccountStateCopyWithImpl<AccountState>(this as AccountState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AccountState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountState&&(identical(other.user, _this.user) || other.user == _this.user)&&(identical(other.profile, _this.profile) || other.profile == _this.profile)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.needsNewPassword, _this.needsNewPassword) || other.needsNewPassword == _this.needsNewPassword)&&(identical(other.hasExpiredLink, _this.hasExpiredLink) || other.hasExpiredLink == _this.hasExpiredLink));
}


@override
int get hashCode {
  final _this = this as AccountState;
  return Object.hash(runtimeType,_this.user,_this.profile,_this.isLoading,_this.needsNewPassword,_this.hasExpiredLink);
}

@override
String toString() {
  final _this = this as AccountState;
  return 'AccountState(user: ${_this.user}, profile: ${_this.profile}, isLoading: ${_this.isLoading}, needsNewPassword: ${_this.needsNewPassword}, hasExpiredLink: ${_this.hasExpiredLink})';
}


}

/// @nodoc
abstract mixin class $AccountStateCopyWith<$Res>  {
  factory $AccountStateCopyWith(AccountState value, $Res Function(AccountState) _then) = _$AccountStateCopyWithImpl;
@useResult
$Res call({
 SignedInUser? user, UserProfile? profile, bool isLoading, bool needsNewPassword, bool hasExpiredLink
});


$SignedInUserCopyWith<$Res>? get user;$UserProfileCopyWith<$Res>? get profile;

}
/// @nodoc
class _$AccountStateCopyWithImpl<$Res>
    implements $AccountStateCopyWith<$Res> {
  _$AccountStateCopyWithImpl(this._self, this._then);

  final AccountState _self;
  final $Res Function(AccountState) _then;

/// Create a copy of AccountState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = freezed,Object? profile = freezed,Object? isLoading = null,Object? needsNewPassword = null,Object? hasExpiredLink = null,}) {
  return _then(AccountState(
user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as SignedInUser?,profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as UserProfile?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,needsNewPassword: null == needsNewPassword ? _self.needsNewPassword : needsNewPassword // ignore: cast_nullable_to_non_nullable
as bool,hasExpiredLink: null == hasExpiredLink ? _self.hasExpiredLink : hasExpiredLink // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of AccountState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SignedInUserCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $SignedInUserCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of AccountState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserProfileCopyWith<$Res>? get profile {
    if (_self.profile == null) {
    return null;
  }

  return $UserProfileCopyWith<$Res>(_self.profile!, (value) {
    return _then(_self.copyWith(profile: value));
  });
}
}


/// Adds pattern-matching-related methods to [AccountState].
extension AccountStatePatterns on AccountState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountState value)  $default,){
final _that = this;
switch (_that) {
case _AccountState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountState value)?  $default,){
final _that = this;
switch (_that) {
case _AccountState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SignedInUser? user,  UserProfile? profile,  bool isLoading,  bool needsNewPassword,  bool hasExpiredLink)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountState() when $default != null:
return $default(_that.user,_that.profile,_that.isLoading,_that.needsNewPassword,_that.hasExpiredLink);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SignedInUser? user,  UserProfile? profile,  bool isLoading,  bool needsNewPassword,  bool hasExpiredLink)  $default,) {final _that = this;
switch (_that) {
case _AccountState():
return $default(_that.user,_that.profile,_that.isLoading,_that.needsNewPassword,_that.hasExpiredLink);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SignedInUser? user,  UserProfile? profile,  bool isLoading,  bool needsNewPassword,  bool hasExpiredLink)?  $default,) {final _that = this;
switch (_that) {
case _AccountState() when $default != null:
return $default(_that.user,_that.profile,_that.isLoading,_that.needsNewPassword,_that.hasExpiredLink);case _:
  return null;

}
}

}

/// @nodoc


class _AccountState extends AccountState {
  const _AccountState({this.user, this.profile, this.isLoading = false, this.needsNewPassword = false, this.hasExpiredLink = false}): super._();
  

/// Null when nobody is signed in.
@override final  SignedInUser? user;
/// Null while it isn't loaded yet, or couldn't be.
@override final  UserProfile? profile;
@override@JsonKey() final  bool isLoading;
/// The user came from the "forgot password" email and must pick a new
/// password.
@override@JsonKey() final  bool needsNewPassword;
/// The link from an email was too old, so nobody was signed in.
@override@JsonKey() final  bool hasExpiredLink;

/// Create a copy of AccountState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountStateCopyWith<_AccountState> get copyWith => __$AccountStateCopyWithImpl<_AccountState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountState&&(identical(other.user, user) || other.user == user)&&(identical(other.profile, profile) || other.profile == profile)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.needsNewPassword, needsNewPassword) || other.needsNewPassword == needsNewPassword)&&(identical(other.hasExpiredLink, hasExpiredLink) || other.hasExpiredLink == hasExpiredLink));
}


@override
int get hashCode {
    return Object.hash(runtimeType,user,profile,isLoading,needsNewPassword,hasExpiredLink);
}

@override
String toString() {
    return 'AccountState(user: $user, profile: $profile, isLoading: $isLoading, needsNewPassword: $needsNewPassword, hasExpiredLink: $hasExpiredLink)';
}


}

/// @nodoc
abstract mixin class _$AccountStateCopyWith<$Res> implements $AccountStateCopyWith<$Res> {
  factory _$AccountStateCopyWith(_AccountState value, $Res Function(_AccountState) _then) = __$AccountStateCopyWithImpl;
@override @useResult
$Res call({
 SignedInUser? user, UserProfile? profile, bool isLoading, bool needsNewPassword, bool hasExpiredLink
});


@override $SignedInUserCopyWith<$Res>? get user;@override $UserProfileCopyWith<$Res>? get profile;

}
/// @nodoc
class __$AccountStateCopyWithImpl<$Res>
    implements _$AccountStateCopyWith<$Res> {
  __$AccountStateCopyWithImpl(this._self, this._then);

  final _AccountState _self;
  final $Res Function(_AccountState) _then;

/// Create a copy of AccountState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = freezed,Object? profile = freezed,Object? isLoading = null,Object? needsNewPassword = null,Object? hasExpiredLink = null,}) {
  return _then(_AccountState(
user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as SignedInUser?,profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as UserProfile?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,needsNewPassword: null == needsNewPassword ? _self.needsNewPassword : needsNewPassword // ignore: cast_nullable_to_non_nullable
as bool,hasExpiredLink: null == hasExpiredLink ? _self.hasExpiredLink : hasExpiredLink // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of AccountState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SignedInUserCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $SignedInUserCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of AccountState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserProfileCopyWith<$Res>? get profile {
    if (_self.profile == null) {
    return null;
  }

  return $UserProfileCopyWith<$Res>(_self.profile!, (value) {
    return _then(_self.copyWith(profile: value));
  });
}
}

// dart format on
