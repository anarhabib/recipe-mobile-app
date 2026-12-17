// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recipe_step_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RecipeStepDto {

 int get stepNumber; LocalizedText get tag; LocalizedText get title; LocalizedText get text; int? get timerSeconds; List<String> get ingredientIds; String? get image;
/// Create a copy of RecipeStepDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeStepDtoCopyWith<RecipeStepDto> get copyWith => _$RecipeStepDtoCopyWithImpl<RecipeStepDto>(this as RecipeStepDto, _$identity);

  /// Serializes this RecipeStepDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipeStepDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeStepDto&&(identical(other.stepNumber, _this.stepNumber) || other.stepNumber == _this.stepNumber)&&(identical(other.tag, _this.tag) || other.tag == _this.tag)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.timerSeconds, _this.timerSeconds) || other.timerSeconds == _this.timerSeconds)&&const DeepCollectionEquality().equals(other.ingredientIds, _this.ingredientIds)&&(identical(other.image, _this.image) || other.image == _this.image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipeStepDto;
  return Object.hash(runtimeType,_this.stepNumber,_this.tag,_this.title,_this.text,_this.timerSeconds,const DeepCollectionEquality().hash(_this.ingredientIds),_this.image);
}

@override
String toString() {
  final _this = this as RecipeStepDto;
  return 'RecipeStepDto(stepNumber: ${_this.stepNumber}, tag: ${_this.tag}, title: ${_this.title}, text: ${_this.text}, timerSeconds: ${_this.timerSeconds}, ingredientIds: ${_this.ingredientIds}, image: ${_this.image})';
}


}

/// @nodoc
abstract mixin class $RecipeStepDtoCopyWith<$Res>  {
  factory $RecipeStepDtoCopyWith(RecipeStepDto value, $Res Function(RecipeStepDto) _then) = _$RecipeStepDtoCopyWithImpl;
@useResult
$Res call({
 int stepNumber, LocalizedText tag, LocalizedText title, LocalizedText text, int? timerSeconds, List<String> ingredientIds, String? image
});


$LocalizedTextCopyWith<$Res> get tag;$LocalizedTextCopyWith<$Res> get title;$LocalizedTextCopyWith<$Res> get text;

}
/// @nodoc
class _$RecipeStepDtoCopyWithImpl<$Res>
    implements $RecipeStepDtoCopyWith<$Res> {
  _$RecipeStepDtoCopyWithImpl(this._self, this._then);

  final RecipeStepDto _self;
  final $Res Function(RecipeStepDto) _then;

/// Create a copy of RecipeStepDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stepNumber = null,Object? tag = null,Object? title = null,Object? text = null,Object? timerSeconds = freezed,Object? ingredientIds = null,Object? image = freezed,}) {
  return _then(RecipeStepDto(
stepNumber: null == stepNumber ? _self.stepNumber : stepNumber // ignore: cast_nullable_to_non_nullable
as int,tag: null == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as LocalizedText,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedText,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as LocalizedText,timerSeconds: freezed == timerSeconds ? _self.timerSeconds : timerSeconds // ignore: cast_nullable_to_non_nullable
as int?,ingredientIds: null == ingredientIds ? _self.ingredientIds : ingredientIds // ignore: cast_nullable_to_non_nullable
as List<String>,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of RecipeStepDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get tag {
  
  return $LocalizedTextCopyWith<$Res>(_self.tag, (value) {
    return _then(_self.copyWith(tag: value));
  });
}/// Create a copy of RecipeStepDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get title {
  
  return $LocalizedTextCopyWith<$Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}/// Create a copy of RecipeStepDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get text {
  
  return $LocalizedTextCopyWith<$Res>(_self.text, (value) {
    return _then(_self.copyWith(text: value));
  });
}
}


/// Adds pattern-matching-related methods to [RecipeStepDto].
extension RecipeStepDtoPatterns on RecipeStepDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeStepDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeStepDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeStepDto value)  $default,){
final _that = this;
switch (_that) {
case _RecipeStepDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeStepDto value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeStepDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int stepNumber,  LocalizedText tag,  LocalizedText title,  LocalizedText text,  int? timerSeconds,  List<String> ingredientIds,  String? image)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeStepDto() when $default != null:
return $default(_that.stepNumber,_that.tag,_that.title,_that.text,_that.timerSeconds,_that.ingredientIds,_that.image);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int stepNumber,  LocalizedText tag,  LocalizedText title,  LocalizedText text,  int? timerSeconds,  List<String> ingredientIds,  String? image)  $default,) {final _that = this;
switch (_that) {
case _RecipeStepDto():
return $default(_that.stepNumber,_that.tag,_that.title,_that.text,_that.timerSeconds,_that.ingredientIds,_that.image);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int stepNumber,  LocalizedText tag,  LocalizedText title,  LocalizedText text,  int? timerSeconds,  List<String> ingredientIds,  String? image)?  $default,) {final _that = this;
switch (_that) {
case _RecipeStepDto() when $default != null:
return $default(_that.stepNumber,_that.tag,_that.title,_that.text,_that.timerSeconds,_that.ingredientIds,_that.image);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecipeStepDto extends RecipeStepDto {
  const _RecipeStepDto({required this.stepNumber, required this.tag, required this.title, required this.text, this.timerSeconds,  List<String> ingredientIds = const <String>[], this.image}): _ingredientIds = ingredientIds,super._();
  factory _RecipeStepDto.fromJson(Map<String, dynamic> json) => _$RecipeStepDtoFromJson(json);

@override final  int stepNumber;
@override final  LocalizedText tag;
@override final  LocalizedText title;
@override final  LocalizedText text;
@override final  int? timerSeconds;
 final  List<String> _ingredientIds;
@override@JsonKey() List<String> get ingredientIds {
  if (_ingredientIds is EqualUnmodifiableListView) return _ingredientIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ingredientIds);
}

@override final  String? image;

/// Create a copy of RecipeStepDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeStepDtoCopyWith<_RecipeStepDto> get copyWith => __$RecipeStepDtoCopyWithImpl<_RecipeStepDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipeStepDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeStepDto&&(identical(other.stepNumber, stepNumber) || other.stepNumber == stepNumber)&&(identical(other.tag, tag) || other.tag == tag)&&(identical(other.title, title) || other.title == title)&&(identical(other.text, text) || other.text == text)&&(identical(other.timerSeconds, timerSeconds) || other.timerSeconds == timerSeconds)&&const DeepCollectionEquality().equals(other.ingredientIds, _ingredientIds)&&(identical(other.image, image) || other.image == image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,stepNumber,tag,title,text,timerSeconds,const DeepCollectionEquality().hash(_ingredientIds),image);
}

@override
String toString() {
    return 'RecipeStepDto(stepNumber: $stepNumber, tag: $tag, title: $title, text: $text, timerSeconds: $timerSeconds, ingredientIds: $ingredientIds, image: $image)';
}


}

/// @nodoc
abstract mixin class _$RecipeStepDtoCopyWith<$Res> implements $RecipeStepDtoCopyWith<$Res> {
  factory _$RecipeStepDtoCopyWith(_RecipeStepDto value, $Res Function(_RecipeStepDto) _then) = __$RecipeStepDtoCopyWithImpl;
@override @useResult
$Res call({
 int stepNumber, LocalizedText tag, LocalizedText title, LocalizedText text, int? timerSeconds, List<String> ingredientIds, String? image
});


@override $LocalizedTextCopyWith<$Res> get tag;@override $LocalizedTextCopyWith<$Res> get title;@override $LocalizedTextCopyWith<$Res> get text;

}
/// @nodoc
class __$RecipeStepDtoCopyWithImpl<$Res>
    implements _$RecipeStepDtoCopyWith<$Res> {
  __$RecipeStepDtoCopyWithImpl(this._self, this._then);

  final _RecipeStepDto _self;
  final $Res Function(_RecipeStepDto) _then;

/// Create a copy of RecipeStepDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stepNumber = null,Object? tag = null,Object? title = null,Object? text = null,Object? timerSeconds = freezed,Object? ingredientIds = null,Object? image = freezed,}) {
  return _then(_RecipeStepDto(
stepNumber: null == stepNumber ? _self.stepNumber : stepNumber // ignore: cast_nullable_to_non_nullable
as int,tag: null == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as LocalizedText,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedText,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as LocalizedText,timerSeconds: freezed == timerSeconds ? _self.timerSeconds : timerSeconds // ignore: cast_nullable_to_non_nullable
as int?,ingredientIds: null == ingredientIds ? _self._ingredientIds : ingredientIds // ignore: cast_nullable_to_non_nullable
as List<String>,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of RecipeStepDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get tag {
  
  return $LocalizedTextCopyWith<$Res>(_self.tag, (value) {
    return _then(_self.copyWith(tag: value));
  });
}/// Create a copy of RecipeStepDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get title {
  
  return $LocalizedTextCopyWith<$Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}/// Create a copy of RecipeStepDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get text {
  
  return $LocalizedTextCopyWith<$Res>(_self.text, (value) {
    return _then(_self.copyWith(text: value));
  });
}
}

// dart format on
