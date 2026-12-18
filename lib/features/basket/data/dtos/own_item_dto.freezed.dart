// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'own_item_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OwnItemDto {

 String get name; bool get isBought;/// Missing when no amount was typed.
 double? get amount; OwnUnit? get unit;
/// Create a copy of OwnItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OwnItemDtoCopyWith<OwnItemDto> get copyWith => _$OwnItemDtoCopyWithImpl<OwnItemDto>(this as OwnItemDto, _$identity);

  /// Serializes this OwnItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OwnItemDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OwnItemDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.isBought, _this.isBought) || other.isBought == _this.isBought)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.unit, _this.unit) || other.unit == _this.unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OwnItemDto;
  return Object.hash(runtimeType,_this.name,_this.isBought,_this.amount,_this.unit);
}

@override
String toString() {
  final _this = this as OwnItemDto;
  return 'OwnItemDto(name: ${_this.name}, isBought: ${_this.isBought}, amount: ${_this.amount}, unit: ${_this.unit})';
}


}

/// @nodoc
abstract mixin class $OwnItemDtoCopyWith<$Res>  {
  factory $OwnItemDtoCopyWith(OwnItemDto value, $Res Function(OwnItemDto) _then) = _$OwnItemDtoCopyWithImpl;
@useResult
$Res call({
 String name, bool isBought, double? amount, OwnUnit? unit
});




}
/// @nodoc
class _$OwnItemDtoCopyWithImpl<$Res>
    implements $OwnItemDtoCopyWith<$Res> {
  _$OwnItemDtoCopyWithImpl(this._self, this._then);

  final OwnItemDto _self;
  final $Res Function(OwnItemDto) _then;

/// Create a copy of OwnItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? isBought = null,Object? amount = freezed,Object? unit = freezed,}) {
  return _then(OwnItemDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isBought: null == isBought ? _self.isBought : isBought // ignore: cast_nullable_to_non_nullable
as bool,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as OwnUnit?,
  ));
}

}


/// Adds pattern-matching-related methods to [OwnItemDto].
extension OwnItemDtoPatterns on OwnItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OwnItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OwnItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OwnItemDto value)  $default,){
final _that = this;
switch (_that) {
case _OwnItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OwnItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _OwnItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  bool isBought,  double? amount,  OwnUnit? unit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OwnItemDto() when $default != null:
return $default(_that.name,_that.isBought,_that.amount,_that.unit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  bool isBought,  double? amount,  OwnUnit? unit)  $default,) {final _that = this;
switch (_that) {
case _OwnItemDto():
return $default(_that.name,_that.isBought,_that.amount,_that.unit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  bool isBought,  double? amount,  OwnUnit? unit)?  $default,) {final _that = this;
switch (_that) {
case _OwnItemDto() when $default != null:
return $default(_that.name,_that.isBought,_that.amount,_that.unit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OwnItemDto extends OwnItemDto {
  const _OwnItemDto({required this.name, required this.isBought, this.amount, this.unit}): super._();
  factory _OwnItemDto.fromJson(Map<String, dynamic> json) => _$OwnItemDtoFromJson(json);

@override final  String name;
@override final  bool isBought;
/// Missing when no amount was typed.
@override final  double? amount;
@override final  OwnUnit? unit;

/// Create a copy of OwnItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OwnItemDtoCopyWith<_OwnItemDto> get copyWith => __$OwnItemDtoCopyWithImpl<_OwnItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OwnItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OwnItemDto&&(identical(other.name, name) || other.name == name)&&(identical(other.isBought, isBought) || other.isBought == isBought)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,isBought,amount,unit);
}

@override
String toString() {
    return 'OwnItemDto(name: $name, isBought: $isBought, amount: $amount, unit: $unit)';
}


}

/// @nodoc
abstract mixin class _$OwnItemDtoCopyWith<$Res> implements $OwnItemDtoCopyWith<$Res> {
  factory _$OwnItemDtoCopyWith(_OwnItemDto value, $Res Function(_OwnItemDto) _then) = __$OwnItemDtoCopyWithImpl;
@override @useResult
$Res call({
 String name, bool isBought, double? amount, OwnUnit? unit
});




}
/// @nodoc
class __$OwnItemDtoCopyWithImpl<$Res>
    implements _$OwnItemDtoCopyWith<$Res> {
  __$OwnItemDtoCopyWithImpl(this._self, this._then);

  final _OwnItemDto _self;
  final $Res Function(_OwnItemDto) _then;

/// Create a copy of OwnItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? isBought = null,Object? amount = freezed,Object? unit = freezed,}) {
  return _then(_OwnItemDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isBought: null == isBought ? _self.isBought : isBought // ignore: cast_nullable_to_non_nullable
as bool,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as OwnUnit?,
  ));
}


}

// dart format on
