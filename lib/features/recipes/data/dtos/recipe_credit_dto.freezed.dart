// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recipe_credit_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RecipeCreditDto {

 String get title; String get sourceUrl; String get author; String get license; String get licenseUrl;
/// Create a copy of RecipeCreditDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeCreditDtoCopyWith<RecipeCreditDto> get copyWith => _$RecipeCreditDtoCopyWithImpl<RecipeCreditDto>(this as RecipeCreditDto, _$identity);

  /// Serializes this RecipeCreditDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipeCreditDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeCreditDto&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.sourceUrl, _this.sourceUrl) || other.sourceUrl == _this.sourceUrl)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.license, _this.license) || other.license == _this.license)&&(identical(other.licenseUrl, _this.licenseUrl) || other.licenseUrl == _this.licenseUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipeCreditDto;
  return Object.hash(runtimeType,_this.title,_this.sourceUrl,_this.author,_this.license,_this.licenseUrl);
}

@override
String toString() {
  final _this = this as RecipeCreditDto;
  return 'RecipeCreditDto(title: ${_this.title}, sourceUrl: ${_this.sourceUrl}, author: ${_this.author}, license: ${_this.license}, licenseUrl: ${_this.licenseUrl})';
}


}

/// @nodoc
abstract mixin class $RecipeCreditDtoCopyWith<$Res>  {
  factory $RecipeCreditDtoCopyWith(RecipeCreditDto value, $Res Function(RecipeCreditDto) _then) = _$RecipeCreditDtoCopyWithImpl;
@useResult
$Res call({
 String title, String sourceUrl, String author, String license, String licenseUrl
});




}
/// @nodoc
class _$RecipeCreditDtoCopyWithImpl<$Res>
    implements $RecipeCreditDtoCopyWith<$Res> {
  _$RecipeCreditDtoCopyWithImpl(this._self, this._then);

  final RecipeCreditDto _self;
  final $Res Function(RecipeCreditDto) _then;

/// Create a copy of RecipeCreditDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? sourceUrl = null,Object? author = null,Object? license = null,Object? licenseUrl = null,}) {
  return _then(RecipeCreditDto(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,sourceUrl: null == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String,license: null == license ? _self.license : license // ignore: cast_nullable_to_non_nullable
as String,licenseUrl: null == licenseUrl ? _self.licenseUrl : licenseUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RecipeCreditDto].
extension RecipeCreditDtoPatterns on RecipeCreditDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeCreditDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeCreditDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeCreditDto value)  $default,){
final _that = this;
switch (_that) {
case _RecipeCreditDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeCreditDto value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeCreditDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String sourceUrl,  String author,  String license,  String licenseUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeCreditDto() when $default != null:
return $default(_that.title,_that.sourceUrl,_that.author,_that.license,_that.licenseUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String sourceUrl,  String author,  String license,  String licenseUrl)  $default,) {final _that = this;
switch (_that) {
case _RecipeCreditDto():
return $default(_that.title,_that.sourceUrl,_that.author,_that.license,_that.licenseUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String sourceUrl,  String author,  String license,  String licenseUrl)?  $default,) {final _that = this;
switch (_that) {
case _RecipeCreditDto() when $default != null:
return $default(_that.title,_that.sourceUrl,_that.author,_that.license,_that.licenseUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecipeCreditDto extends RecipeCreditDto {
  const _RecipeCreditDto({required this.title, required this.sourceUrl, required this.author, required this.license, required this.licenseUrl}): super._();
  factory _RecipeCreditDto.fromJson(Map<String, dynamic> json) => _$RecipeCreditDtoFromJson(json);

@override final  String title;
@override final  String sourceUrl;
@override final  String author;
@override final  String license;
@override final  String licenseUrl;

/// Create a copy of RecipeCreditDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeCreditDtoCopyWith<_RecipeCreditDto> get copyWith => __$RecipeCreditDtoCopyWithImpl<_RecipeCreditDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipeCreditDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeCreditDto&&(identical(other.title, title) || other.title == title)&&(identical(other.sourceUrl, sourceUrl) || other.sourceUrl == sourceUrl)&&(identical(other.author, author) || other.author == author)&&(identical(other.license, license) || other.license == license)&&(identical(other.licenseUrl, licenseUrl) || other.licenseUrl == licenseUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,sourceUrl,author,license,licenseUrl);
}

@override
String toString() {
    return 'RecipeCreditDto(title: $title, sourceUrl: $sourceUrl, author: $author, license: $license, licenseUrl: $licenseUrl)';
}


}

/// @nodoc
abstract mixin class _$RecipeCreditDtoCopyWith<$Res> implements $RecipeCreditDtoCopyWith<$Res> {
  factory _$RecipeCreditDtoCopyWith(_RecipeCreditDto value, $Res Function(_RecipeCreditDto) _then) = __$RecipeCreditDtoCopyWithImpl;
@override @useResult
$Res call({
 String title, String sourceUrl, String author, String license, String licenseUrl
});




}
/// @nodoc
class __$RecipeCreditDtoCopyWithImpl<$Res>
    implements _$RecipeCreditDtoCopyWith<$Res> {
  __$RecipeCreditDtoCopyWithImpl(this._self, this._then);

  final _RecipeCreditDto _self;
  final $Res Function(_RecipeCreditDto) _then;

/// Create a copy of RecipeCreditDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? sourceUrl = null,Object? author = null,Object? license = null,Object? licenseUrl = null,}) {
  return _then(_RecipeCreditDto(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,sourceUrl: null == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String,license: null == license ? _self.license : license // ignore: cast_nullable_to_non_nullable
as String,licenseUrl: null == licenseUrl ? _self.licenseUrl : licenseUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
