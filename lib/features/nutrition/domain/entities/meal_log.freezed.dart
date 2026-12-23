// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MealLog {

/// The day, at midnight.
 DateTime get date; MealSlot get slot; MealDish get dish;/// For a food ([FoodDish]) it is the amount eaten, in the ingredient's
/// own unit: 30 g of walnuts, 2 apricots.
 double get servings;
/// Create a copy of MealLog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MealLogCopyWith<MealLog> get copyWith => _$MealLogCopyWithImpl<MealLog>(this as MealLog, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MealLog;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MealLog&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.slot, _this.slot) || other.slot == _this.slot)&&(identical(other.dish, _this.dish) || other.dish == _this.dish)&&(identical(other.servings, _this.servings) || other.servings == _this.servings));
}


@override
int get hashCode {
  final _this = this as MealLog;
  return Object.hash(runtimeType,_this.date,_this.slot,_this.dish,_this.servings);
}

@override
String toString() {
  final _this = this as MealLog;
  return 'MealLog(date: ${_this.date}, slot: ${_this.slot}, dish: ${_this.dish}, servings: ${_this.servings})';
}


}

/// @nodoc
abstract mixin class $MealLogCopyWith<$Res>  {
  factory $MealLogCopyWith(MealLog value, $Res Function(MealLog) _then) = _$MealLogCopyWithImpl;
@useResult
$Res call({
 DateTime date, MealSlot slot, MealDish dish, double servings
});


$MealDishCopyWith<$Res> get dish;

}
/// @nodoc
class _$MealLogCopyWithImpl<$Res>
    implements $MealLogCopyWith<$Res> {
  _$MealLogCopyWithImpl(this._self, this._then);

  final MealLog _self;
  final $Res Function(MealLog) _then;

/// Create a copy of MealLog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? slot = null,Object? dish = null,Object? servings = null,}) {
  return _then(MealLog(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as MealSlot,dish: null == dish ? _self.dish : dish // ignore: cast_nullable_to_non_nullable
as MealDish,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
/// Create a copy of MealLog
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MealDishCopyWith<$Res> get dish {
  
  return $MealDishCopyWith<$Res>(_self.dish, (value) {
    return _then(_self.copyWith(dish: value));
  });
}
}


/// Adds pattern-matching-related methods to [MealLog].
extension MealLogPatterns on MealLog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MealLog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MealLog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MealLog value)  $default,){
final _that = this;
switch (_that) {
case _MealLog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MealLog value)?  $default,){
final _that = this;
switch (_that) {
case _MealLog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  MealSlot slot,  MealDish dish,  double servings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MealLog() when $default != null:
return $default(_that.date,_that.slot,_that.dish,_that.servings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  MealSlot slot,  MealDish dish,  double servings)  $default,) {final _that = this;
switch (_that) {
case _MealLog():
return $default(_that.date,_that.slot,_that.dish,_that.servings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  MealSlot slot,  MealDish dish,  double servings)?  $default,) {final _that = this;
switch (_that) {
case _MealLog() when $default != null:
return $default(_that.date,_that.slot,_that.dish,_that.servings);case _:
  return null;

}
}

}

/// @nodoc


class _MealLog implements MealLog {
  const _MealLog({required this.date, required this.slot, required this.dish, this.servings = 1});
  

/// The day, at midnight.
@override final  DateTime date;
@override final  MealSlot slot;
@override final  MealDish dish;
/// For a food ([FoodDish]) it is the amount eaten, in the ingredient's
/// own unit: 30 g of walnuts, 2 apricots.
@override@JsonKey() final  double servings;

/// Create a copy of MealLog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MealLogCopyWith<_MealLog> get copyWith => __$MealLogCopyWithImpl<_MealLog>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MealLog&&(identical(other.date, date) || other.date == date)&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.dish, dish) || other.dish == dish)&&(identical(other.servings, servings) || other.servings == servings));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,slot,dish,servings);
}

@override
String toString() {
    return 'MealLog(date: $date, slot: $slot, dish: $dish, servings: $servings)';
}


}

/// @nodoc
abstract mixin class _$MealLogCopyWith<$Res> implements $MealLogCopyWith<$Res> {
  factory _$MealLogCopyWith(_MealLog value, $Res Function(_MealLog) _then) = __$MealLogCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, MealSlot slot, MealDish dish, double servings
});


@override $MealDishCopyWith<$Res> get dish;

}
/// @nodoc
class __$MealLogCopyWithImpl<$Res>
    implements _$MealLogCopyWith<$Res> {
  __$MealLogCopyWithImpl(this._self, this._then);

  final _MealLog _self;
  final $Res Function(_MealLog) _then;

/// Create a copy of MealLog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? slot = null,Object? dish = null,Object? servings = null,}) {
  return _then(_MealLog(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as MealSlot,dish: null == dish ? _self.dish : dish // ignore: cast_nullable_to_non_nullable
as MealDish,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of MealLog
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MealDishCopyWith<$Res> get dish {
  
  return $MealDishCopyWith<$Res>(_self.dish, (value) {
    return _then(_self.copyWith(dish: value));
  });
}
}

// dart format on
