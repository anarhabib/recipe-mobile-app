// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recipe_credit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecipeCredit {

/// What the photo is called in the credits.
 String get title;/// The page the photo was taken from.
 Uri get source; String get author;/// The license's short name, such as `CC BY 2.0`.
 String get license; Uri get licenseLink;
/// Create a copy of RecipeCredit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeCreditCopyWith<RecipeCredit> get copyWith => _$RecipeCreditCopyWithImpl<RecipeCredit>(this as RecipeCredit, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RecipeCredit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeCredit&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.license, _this.license) || other.license == _this.license)&&(identical(other.licenseLink, _this.licenseLink) || other.licenseLink == _this.licenseLink));
}


@override
int get hashCode {
  final _this = this as RecipeCredit;
  return Object.hash(runtimeType,_this.title,_this.source,_this.author,_this.license,_this.licenseLink);
}

@override
String toString() {
  final _this = this as RecipeCredit;
  return 'RecipeCredit(title: ${_this.title}, source: ${_this.source}, author: ${_this.author}, license: ${_this.license}, licenseLink: ${_this.licenseLink})';
}


}

/// @nodoc
abstract mixin class $RecipeCreditCopyWith<$Res>  {
  factory $RecipeCreditCopyWith(RecipeCredit value, $Res Function(RecipeCredit) _then) = _$RecipeCreditCopyWithImpl;
@useResult
$Res call({
 String title, Uri source, String author, String license, Uri licenseLink
});




}
/// @nodoc
class _$RecipeCreditCopyWithImpl<$Res>
    implements $RecipeCreditCopyWith<$Res> {
  _$RecipeCreditCopyWithImpl(this._self, this._then);

  final RecipeCredit _self;
  final $Res Function(RecipeCredit) _then;

/// Create a copy of RecipeCredit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? source = null,Object? author = null,Object? license = null,Object? licenseLink = null,}) {
  return _then(RecipeCredit(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as Uri,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String,license: null == license ? _self.license : license // ignore: cast_nullable_to_non_nullable
as String,licenseLink: null == licenseLink ? _self.licenseLink : licenseLink // ignore: cast_nullable_to_non_nullable
as Uri,
  ));
}

}


/// Adds pattern-matching-related methods to [RecipeCredit].
extension RecipeCreditPatterns on RecipeCredit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeCredit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeCredit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeCredit value)  $default,){
final _that = this;
switch (_that) {
case _RecipeCredit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeCredit value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeCredit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  Uri source,  String author,  String license,  Uri licenseLink)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeCredit() when $default != null:
return $default(_that.title,_that.source,_that.author,_that.license,_that.licenseLink);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  Uri source,  String author,  String license,  Uri licenseLink)  $default,) {final _that = this;
switch (_that) {
case _RecipeCredit():
return $default(_that.title,_that.source,_that.author,_that.license,_that.licenseLink);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  Uri source,  String author,  String license,  Uri licenseLink)?  $default,) {final _that = this;
switch (_that) {
case _RecipeCredit() when $default != null:
return $default(_that.title,_that.source,_that.author,_that.license,_that.licenseLink);case _:
  return null;

}
}

}

/// @nodoc


class _RecipeCredit implements RecipeCredit {
  const _RecipeCredit({required this.title, required this.source, required this.author, required this.license, required this.licenseLink});
  

/// What the photo is called in the credits.
@override final  String title;
/// The page the photo was taken from.
@override final  Uri source;
@override final  String author;
/// The license's short name, such as `CC BY 2.0`.
@override final  String license;
@override final  Uri licenseLink;

/// Create a copy of RecipeCredit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeCreditCopyWith<_RecipeCredit> get copyWith => __$RecipeCreditCopyWithImpl<_RecipeCredit>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeCredit&&(identical(other.title, title) || other.title == title)&&(identical(other.source, source) || other.source == source)&&(identical(other.author, author) || other.author == author)&&(identical(other.license, license) || other.license == license)&&(identical(other.licenseLink, licenseLink) || other.licenseLink == licenseLink));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,source,author,license,licenseLink);
}

@override
String toString() {
    return 'RecipeCredit(title: $title, source: $source, author: $author, license: $license, licenseLink: $licenseLink)';
}


}

/// @nodoc
abstract mixin class _$RecipeCreditCopyWith<$Res> implements $RecipeCreditCopyWith<$Res> {
  factory _$RecipeCreditCopyWith(_RecipeCredit value, $Res Function(_RecipeCredit) _then) = __$RecipeCreditCopyWithImpl;
@override @useResult
$Res call({
 String title, Uri source, String author, String license, Uri licenseLink
});




}
/// @nodoc
class __$RecipeCreditCopyWithImpl<$Res>
    implements _$RecipeCreditCopyWith<$Res> {
  __$RecipeCreditCopyWithImpl(this._self, this._then);

  final _RecipeCredit _self;
  final $Res Function(_RecipeCredit) _then;

/// Create a copy of RecipeCredit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? source = null,Object? author = null,Object? license = null,Object? licenseLink = null,}) {
  return _then(_RecipeCredit(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as Uri,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String,license: null == license ? _self.license : license // ignore: cast_nullable_to_non_nullable
as String,licenseLink: null == licenseLink ? _self.licenseLink : licenseLink // ignore: cast_nullable_to_non_nullable
as Uri,
  ));
}


}

// dart format on
