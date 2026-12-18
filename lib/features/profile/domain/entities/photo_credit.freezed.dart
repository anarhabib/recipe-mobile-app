// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'photo_credit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PhotoCredit {

/// The photo's path in the app, the same as its recipe's `image`.
 String get image;/// The photo's name on Wikimedia Commons.
 String get originalTitle;/// The photo's page on Wikimedia Commons.
 Uri get originalLink; String get author;/// The license's short name, such as `CC BY-SA 4.0`.
 String get license; Uri get licenseLink;
/// Create a copy of PhotoCredit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotoCreditCopyWith<PhotoCredit> get copyWith => _$PhotoCreditCopyWithImpl<PhotoCredit>(this as PhotoCredit, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PhotoCredit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoCredit&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.originalTitle, _this.originalTitle) || other.originalTitle == _this.originalTitle)&&(identical(other.originalLink, _this.originalLink) || other.originalLink == _this.originalLink)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.license, _this.license) || other.license == _this.license)&&(identical(other.licenseLink, _this.licenseLink) || other.licenseLink == _this.licenseLink));
}


@override
int get hashCode {
  final _this = this as PhotoCredit;
  return Object.hash(runtimeType,_this.image,_this.originalTitle,_this.originalLink,_this.author,_this.license,_this.licenseLink);
}

@override
String toString() {
  final _this = this as PhotoCredit;
  return 'PhotoCredit(image: ${_this.image}, originalTitle: ${_this.originalTitle}, originalLink: ${_this.originalLink}, author: ${_this.author}, license: ${_this.license}, licenseLink: ${_this.licenseLink})';
}


}

/// @nodoc
abstract mixin class $PhotoCreditCopyWith<$Res>  {
  factory $PhotoCreditCopyWith(PhotoCredit value, $Res Function(PhotoCredit) _then) = _$PhotoCreditCopyWithImpl;
@useResult
$Res call({
 String image, String originalTitle, Uri originalLink, String author, String license, Uri licenseLink
});




}
/// @nodoc
class _$PhotoCreditCopyWithImpl<$Res>
    implements $PhotoCreditCopyWith<$Res> {
  _$PhotoCreditCopyWithImpl(this._self, this._then);

  final PhotoCredit _self;
  final $Res Function(PhotoCredit) _then;

/// Create a copy of PhotoCredit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? image = null,Object? originalTitle = null,Object? originalLink = null,Object? author = null,Object? license = null,Object? licenseLink = null,}) {
  return _then(PhotoCredit(
image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,originalTitle: null == originalTitle ? _self.originalTitle : originalTitle // ignore: cast_nullable_to_non_nullable
as String,originalLink: null == originalLink ? _self.originalLink : originalLink // ignore: cast_nullable_to_non_nullable
as Uri,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String,license: null == license ? _self.license : license // ignore: cast_nullable_to_non_nullable
as String,licenseLink: null == licenseLink ? _self.licenseLink : licenseLink // ignore: cast_nullable_to_non_nullable
as Uri,
  ));
}

}


/// Adds pattern-matching-related methods to [PhotoCredit].
extension PhotoCreditPatterns on PhotoCredit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhotoCredit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhotoCredit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhotoCredit value)  $default,){
final _that = this;
switch (_that) {
case _PhotoCredit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhotoCredit value)?  $default,){
final _that = this;
switch (_that) {
case _PhotoCredit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String image,  String originalTitle,  Uri originalLink,  String author,  String license,  Uri licenseLink)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhotoCredit() when $default != null:
return $default(_that.image,_that.originalTitle,_that.originalLink,_that.author,_that.license,_that.licenseLink);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String image,  String originalTitle,  Uri originalLink,  String author,  String license,  Uri licenseLink)  $default,) {final _that = this;
switch (_that) {
case _PhotoCredit():
return $default(_that.image,_that.originalTitle,_that.originalLink,_that.author,_that.license,_that.licenseLink);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String image,  String originalTitle,  Uri originalLink,  String author,  String license,  Uri licenseLink)?  $default,) {final _that = this;
switch (_that) {
case _PhotoCredit() when $default != null:
return $default(_that.image,_that.originalTitle,_that.originalLink,_that.author,_that.license,_that.licenseLink);case _:
  return null;

}
}

}

/// @nodoc


class _PhotoCredit implements PhotoCredit {
  const _PhotoCredit({required this.image, required this.originalTitle, required this.originalLink, required this.author, required this.license, required this.licenseLink});
  

/// The photo's path in the app, the same as its recipe's `image`.
@override final  String image;
/// The photo's name on Wikimedia Commons.
@override final  String originalTitle;
/// The photo's page on Wikimedia Commons.
@override final  Uri originalLink;
@override final  String author;
/// The license's short name, such as `CC BY-SA 4.0`.
@override final  String license;
@override final  Uri licenseLink;

/// Create a copy of PhotoCredit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhotoCreditCopyWith<_PhotoCredit> get copyWith => __$PhotoCreditCopyWithImpl<_PhotoCredit>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhotoCredit&&(identical(other.image, image) || other.image == image)&&(identical(other.originalTitle, originalTitle) || other.originalTitle == originalTitle)&&(identical(other.originalLink, originalLink) || other.originalLink == originalLink)&&(identical(other.author, author) || other.author == author)&&(identical(other.license, license) || other.license == license)&&(identical(other.licenseLink, licenseLink) || other.licenseLink == licenseLink));
}


@override
int get hashCode {
    return Object.hash(runtimeType,image,originalTitle,originalLink,author,license,licenseLink);
}

@override
String toString() {
    return 'PhotoCredit(image: $image, originalTitle: $originalTitle, originalLink: $originalLink, author: $author, license: $license, licenseLink: $licenseLink)';
}


}

/// @nodoc
abstract mixin class _$PhotoCreditCopyWith<$Res> implements $PhotoCreditCopyWith<$Res> {
  factory _$PhotoCreditCopyWith(_PhotoCredit value, $Res Function(_PhotoCredit) _then) = __$PhotoCreditCopyWithImpl;
@override @useResult
$Res call({
 String image, String originalTitle, Uri originalLink, String author, String license, Uri licenseLink
});




}
/// @nodoc
class __$PhotoCreditCopyWithImpl<$Res>
    implements _$PhotoCreditCopyWith<$Res> {
  __$PhotoCreditCopyWithImpl(this._self, this._then);

  final _PhotoCredit _self;
  final $Res Function(_PhotoCredit) _then;

/// Create a copy of PhotoCredit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? image = null,Object? originalTitle = null,Object? originalLink = null,Object? author = null,Object? license = null,Object? licenseLink = null,}) {
  return _then(_PhotoCredit(
image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,originalTitle: null == originalTitle ? _self.originalTitle : originalTitle // ignore: cast_nullable_to_non_nullable
as String,originalLink: null == originalLink ? _self.originalLink : originalLink // ignore: cast_nullable_to_non_nullable
as Uri,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String,license: null == license ? _self.license : license // ignore: cast_nullable_to_non_nullable
as String,licenseLink: null == licenseLink ? _self.licenseLink : licenseLink // ignore: cast_nullable_to_non_nullable
as Uri,
  ));
}


}

// dart format on
