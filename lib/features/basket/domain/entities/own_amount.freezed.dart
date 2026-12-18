// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'own_amount.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OwnAmount {

 double get value; OwnUnit get unit;
/// Create a copy of OwnAmount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OwnAmountCopyWith<OwnAmount> get copyWith => _$OwnAmountCopyWithImpl<OwnAmount>(this as OwnAmount, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OwnAmount;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OwnAmount&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.unit, _this.unit) || other.unit == _this.unit));
}


@override
int get hashCode {
  final _this = this as OwnAmount;
  return Object.hash(runtimeType,_this.value,_this.unit);
}

@override
String toString() {
  final _this = this as OwnAmount;
  return 'OwnAmount(value: ${_this.value}, unit: ${_this.unit})';
}


}

/// @nodoc
abstract mixin class $OwnAmountCopyWith<$Res>  {
  factory $OwnAmountCopyWith(OwnAmount value, $Res Function(OwnAmount) _then) = _$OwnAmountCopyWithImpl;
@useResult
$Res call({
 double value, OwnUnit unit
});




}
/// @nodoc
class _$OwnAmountCopyWithImpl<$Res>
    implements $OwnAmountCopyWith<$Res> {
  _$OwnAmountCopyWithImpl(this._self, this._then);

  final OwnAmount _self;
  final $Res Function(OwnAmount) _then;

/// Create a copy of OwnAmount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,Object? unit = null,}) {
  return _then(OwnAmount(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as OwnUnit,
  ));
}

}


/// Adds pattern-matching-related methods to [OwnAmount].
extension OwnAmountPatterns on OwnAmount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OwnAmount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OwnAmount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OwnAmount value)  $default,){
final _that = this;
switch (_that) {
case _OwnAmount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OwnAmount value)?  $default,){
final _that = this;
switch (_that) {
case _OwnAmount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double value,  OwnUnit unit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OwnAmount() when $default != null:
return $default(_that.value,_that.unit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double value,  OwnUnit unit)  $default,) {final _that = this;
switch (_that) {
case _OwnAmount():
return $default(_that.value,_that.unit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double value,  OwnUnit unit)?  $default,) {final _that = this;
switch (_that) {
case _OwnAmount() when $default != null:
return $default(_that.value,_that.unit);case _:
  return null;

}
}

}

/// @nodoc


class _OwnAmount implements OwnAmount {
  const _OwnAmount(this.value, this.unit);
  

@override final  double value;
@override final  OwnUnit unit;

/// Create a copy of OwnAmount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OwnAmountCopyWith<_OwnAmount> get copyWith => __$OwnAmountCopyWithImpl<_OwnAmount>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OwnAmount&&(identical(other.value, value) || other.value == value)&&(identical(other.unit, unit) || other.unit == unit));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value,unit);
}

@override
String toString() {
    return 'OwnAmount(value: $value, unit: $unit)';
}


}

/// @nodoc
abstract mixin class _$OwnAmountCopyWith<$Res> implements $OwnAmountCopyWith<$Res> {
  factory _$OwnAmountCopyWith(_OwnAmount value, $Res Function(_OwnAmount) _then) = __$OwnAmountCopyWithImpl;
@override @useResult
$Res call({
 double value, OwnUnit unit
});




}
/// @nodoc
class __$OwnAmountCopyWithImpl<$Res>
    implements _$OwnAmountCopyWith<$Res> {
  __$OwnAmountCopyWithImpl(this._self, this._then);

  final _OwnAmount _self;
  final $Res Function(_OwnAmount) _then;

/// Create a copy of OwnAmount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = null,Object? unit = null,}) {
  return _then(_OwnAmount(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as OwnUnit,
  ));
}


}

// dart format on
