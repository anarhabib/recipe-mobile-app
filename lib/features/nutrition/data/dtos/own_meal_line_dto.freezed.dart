// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'own_meal_line_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OwnMealLineDto {

 String get ingredientId; double get amount;
/// Create a copy of OwnMealLineDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OwnMealLineDtoCopyWith<OwnMealLineDto> get copyWith => _$OwnMealLineDtoCopyWithImpl<OwnMealLineDto>(this as OwnMealLineDto, _$identity);

  /// Serializes this OwnMealLineDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OwnMealLineDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OwnMealLineDto&&(identical(other.ingredientId, _this.ingredientId) || other.ingredientId == _this.ingredientId)&&(identical(other.amount, _this.amount) || other.amount == _this.amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OwnMealLineDto;
  return Object.hash(runtimeType,_this.ingredientId,_this.amount);
}

@override
String toString() {
  final _this = this as OwnMealLineDto;
  return 'OwnMealLineDto(ingredientId: ${_this.ingredientId}, amount: ${_this.amount})';
}


}

/// @nodoc
abstract mixin class $OwnMealLineDtoCopyWith<$Res>  {
  factory $OwnMealLineDtoCopyWith(OwnMealLineDto value, $Res Function(OwnMealLineDto) _then) = _$OwnMealLineDtoCopyWithImpl;
@useResult
$Res call({
 String ingredientId, double amount
});




}
/// @nodoc
class _$OwnMealLineDtoCopyWithImpl<$Res>
    implements $OwnMealLineDtoCopyWith<$Res> {
  _$OwnMealLineDtoCopyWithImpl(this._self, this._then);

  final OwnMealLineDto _self;
  final $Res Function(OwnMealLineDto) _then;

/// Create a copy of OwnMealLineDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ingredientId = null,Object? amount = null,}) {
  return _then(OwnMealLineDto(
ingredientId: null == ingredientId ? _self.ingredientId : ingredientId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [OwnMealLineDto].
extension OwnMealLineDtoPatterns on OwnMealLineDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OwnMealLineDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OwnMealLineDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OwnMealLineDto value)  $default,){
final _that = this;
switch (_that) {
case _OwnMealLineDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OwnMealLineDto value)?  $default,){
final _that = this;
switch (_that) {
case _OwnMealLineDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String ingredientId,  double amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OwnMealLineDto() when $default != null:
return $default(_that.ingredientId,_that.amount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String ingredientId,  double amount)  $default,) {final _that = this;
switch (_that) {
case _OwnMealLineDto():
return $default(_that.ingredientId,_that.amount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String ingredientId,  double amount)?  $default,) {final _that = this;
switch (_that) {
case _OwnMealLineDto() when $default != null:
return $default(_that.ingredientId,_that.amount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OwnMealLineDto extends OwnMealLineDto {
  const _OwnMealLineDto({required this.ingredientId, required this.amount}): super._();
  factory _OwnMealLineDto.fromJson(Map<String, dynamic> json) => _$OwnMealLineDtoFromJson(json);

@override final  String ingredientId;
@override final  double amount;

/// Create a copy of OwnMealLineDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OwnMealLineDtoCopyWith<_OwnMealLineDto> get copyWith => __$OwnMealLineDtoCopyWithImpl<_OwnMealLineDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OwnMealLineDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OwnMealLineDto&&(identical(other.ingredientId, ingredientId) || other.ingredientId == ingredientId)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ingredientId,amount);
}

@override
String toString() {
    return 'OwnMealLineDto(ingredientId: $ingredientId, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$OwnMealLineDtoCopyWith<$Res> implements $OwnMealLineDtoCopyWith<$Res> {
  factory _$OwnMealLineDtoCopyWith(_OwnMealLineDto value, $Res Function(_OwnMealLineDto) _then) = __$OwnMealLineDtoCopyWithImpl;
@override @useResult
$Res call({
 String ingredientId, double amount
});




}
/// @nodoc
class __$OwnMealLineDtoCopyWithImpl<$Res>
    implements _$OwnMealLineDtoCopyWith<$Res> {
  __$OwnMealLineDtoCopyWithImpl(this._self, this._then);

  final _OwnMealLineDto _self;
  final $Res Function(_OwnMealLineDto) _then;

/// Create a copy of OwnMealLineDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ingredientId = null,Object? amount = null,}) {
  return _then(_OwnMealLineDto(
ingredientId: null == ingredientId ? _self.ingredientId : ingredientId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
