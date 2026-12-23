// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'own_step_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OwnStepDto {

 String get text; int? get timerMinutes;
/// Create a copy of OwnStepDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OwnStepDtoCopyWith<OwnStepDto> get copyWith => _$OwnStepDtoCopyWithImpl<OwnStepDto>(this as OwnStepDto, _$identity);

  /// Serializes this OwnStepDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OwnStepDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OwnStepDto&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.timerMinutes, _this.timerMinutes) || other.timerMinutes == _this.timerMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OwnStepDto;
  return Object.hash(runtimeType,_this.text,_this.timerMinutes);
}

@override
String toString() {
  final _this = this as OwnStepDto;
  return 'OwnStepDto(text: ${_this.text}, timerMinutes: ${_this.timerMinutes})';
}


}

/// @nodoc
abstract mixin class $OwnStepDtoCopyWith<$Res>  {
  factory $OwnStepDtoCopyWith(OwnStepDto value, $Res Function(OwnStepDto) _then) = _$OwnStepDtoCopyWithImpl;
@useResult
$Res call({
 String text, int? timerMinutes
});




}
/// @nodoc
class _$OwnStepDtoCopyWithImpl<$Res>
    implements $OwnStepDtoCopyWith<$Res> {
  _$OwnStepDtoCopyWithImpl(this._self, this._then);

  final OwnStepDto _self;
  final $Res Function(OwnStepDto) _then;

/// Create a copy of OwnStepDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? timerMinutes = freezed,}) {
  return _then(OwnStepDto(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,timerMinutes: freezed == timerMinutes ? _self.timerMinutes : timerMinutes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [OwnStepDto].
extension OwnStepDtoPatterns on OwnStepDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OwnStepDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OwnStepDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OwnStepDto value)  $default,){
final _that = this;
switch (_that) {
case _OwnStepDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OwnStepDto value)?  $default,){
final _that = this;
switch (_that) {
case _OwnStepDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text,  int? timerMinutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OwnStepDto() when $default != null:
return $default(_that.text,_that.timerMinutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text,  int? timerMinutes)  $default,) {final _that = this;
switch (_that) {
case _OwnStepDto():
return $default(_that.text,_that.timerMinutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text,  int? timerMinutes)?  $default,) {final _that = this;
switch (_that) {
case _OwnStepDto() when $default != null:
return $default(_that.text,_that.timerMinutes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OwnStepDto extends OwnStepDto {
  const _OwnStepDto({required this.text, this.timerMinutes}): super._();
  factory _OwnStepDto.fromJson(Map<String, dynamic> json) => _$OwnStepDtoFromJson(json);

@override final  String text;
@override final  int? timerMinutes;

/// Create a copy of OwnStepDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OwnStepDtoCopyWith<_OwnStepDto> get copyWith => __$OwnStepDtoCopyWithImpl<_OwnStepDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OwnStepDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OwnStepDto&&(identical(other.text, text) || other.text == text)&&(identical(other.timerMinutes, timerMinutes) || other.timerMinutes == timerMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,text,timerMinutes);
}

@override
String toString() {
    return 'OwnStepDto(text: $text, timerMinutes: $timerMinutes)';
}


}

/// @nodoc
abstract mixin class _$OwnStepDtoCopyWith<$Res> implements $OwnStepDtoCopyWith<$Res> {
  factory _$OwnStepDtoCopyWith(_OwnStepDto value, $Res Function(_OwnStepDto) _then) = __$OwnStepDtoCopyWithImpl;
@override @useResult
$Res call({
 String text, int? timerMinutes
});




}
/// @nodoc
class __$OwnStepDtoCopyWithImpl<$Res>
    implements _$OwnStepDtoCopyWith<$Res> {
  __$OwnStepDtoCopyWithImpl(this._self, this._then);

  final _OwnStepDto _self;
  final $Res Function(_OwnStepDto) _then;

/// Create a copy of OwnStepDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? timerMinutes = freezed,}) {
  return _then(_OwnStepDto(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,timerMinutes: freezed == timerMinutes ? _self.timerMinutes : timerMinutes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
