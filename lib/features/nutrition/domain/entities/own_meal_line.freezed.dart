// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'own_meal_line.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OwnMealLine {

 String get ingredientId;/// In the ingredient's unit, for all the meal's servings.
 double get amount;
/// Create a copy of OwnMealLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OwnMealLineCopyWith<OwnMealLine> get copyWith => _$OwnMealLineCopyWithImpl<OwnMealLine>(this as OwnMealLine, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OwnMealLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OwnMealLine&&(identical(other.ingredientId, _this.ingredientId) || other.ingredientId == _this.ingredientId)&&(identical(other.amount, _this.amount) || other.amount == _this.amount));
}


@override
int get hashCode {
  final _this = this as OwnMealLine;
  return Object.hash(runtimeType,_this.ingredientId,_this.amount);
}

@override
String toString() {
  final _this = this as OwnMealLine;
  return 'OwnMealLine(ingredientId: ${_this.ingredientId}, amount: ${_this.amount})';
}


}

/// @nodoc
abstract mixin class $OwnMealLineCopyWith<$Res>  {
  factory $OwnMealLineCopyWith(OwnMealLine value, $Res Function(OwnMealLine) _then) = _$OwnMealLineCopyWithImpl;
@useResult
$Res call({
 String ingredientId, double amount
});




}
/// @nodoc
class _$OwnMealLineCopyWithImpl<$Res>
    implements $OwnMealLineCopyWith<$Res> {
  _$OwnMealLineCopyWithImpl(this._self, this._then);

  final OwnMealLine _self;
  final $Res Function(OwnMealLine) _then;

/// Create a copy of OwnMealLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ingredientId = null,Object? amount = null,}) {
  return _then(OwnMealLine(
ingredientId: null == ingredientId ? _self.ingredientId : ingredientId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [OwnMealLine].
extension OwnMealLinePatterns on OwnMealLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OwnMealLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OwnMealLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OwnMealLine value)  $default,){
final _that = this;
switch (_that) {
case _OwnMealLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OwnMealLine value)?  $default,){
final _that = this;
switch (_that) {
case _OwnMealLine() when $default != null:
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
case _OwnMealLine() when $default != null:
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
case _OwnMealLine():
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
case _OwnMealLine() when $default != null:
return $default(_that.ingredientId,_that.amount);case _:
  return null;

}
}

}

/// @nodoc


class _OwnMealLine implements OwnMealLine {
  const _OwnMealLine({required this.ingredientId, required this.amount});
  

@override final  String ingredientId;
/// In the ingredient's unit, for all the meal's servings.
@override final  double amount;

/// Create a copy of OwnMealLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OwnMealLineCopyWith<_OwnMealLine> get copyWith => __$OwnMealLineCopyWithImpl<_OwnMealLine>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OwnMealLine&&(identical(other.ingredientId, ingredientId) || other.ingredientId == ingredientId)&&(identical(other.amount, amount) || other.amount == amount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ingredientId,amount);
}

@override
String toString() {
    return 'OwnMealLine(ingredientId: $ingredientId, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$OwnMealLineCopyWith<$Res> implements $OwnMealLineCopyWith<$Res> {
  factory _$OwnMealLineCopyWith(_OwnMealLine value, $Res Function(_OwnMealLine) _then) = __$OwnMealLineCopyWithImpl;
@override @useResult
$Res call({
 String ingredientId, double amount
});




}
/// @nodoc
class __$OwnMealLineCopyWithImpl<$Res>
    implements _$OwnMealLineCopyWith<$Res> {
  __$OwnMealLineCopyWithImpl(this._self, this._then);

  final _OwnMealLine _self;
  final $Res Function(_OwnMealLine) _then;

/// Create a copy of OwnMealLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ingredientId = null,Object? amount = null,}) {
  return _then(_OwnMealLine(
ingredientId: null == ingredientId ? _self.ingredientId : ingredientId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
