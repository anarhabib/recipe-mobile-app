// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'daily_goals.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DailyGoals {

 Map<Nutrient, int> get picked;
/// Create a copy of DailyGoals
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyGoalsCopyWith<DailyGoals> get copyWith => _$DailyGoalsCopyWithImpl<DailyGoals>(this as DailyGoals, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DailyGoals;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyGoals&&const DeepCollectionEquality().equals(other.picked, _this.picked));
}


@override
int get hashCode {
  final _this = this as DailyGoals;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.picked));
}

@override
String toString() {
  final _this = this as DailyGoals;
  return 'DailyGoals(picked: ${_this.picked})';
}


}

/// @nodoc
abstract mixin class $DailyGoalsCopyWith<$Res>  {
  factory $DailyGoalsCopyWith(DailyGoals value, $Res Function(DailyGoals) _then) = _$DailyGoalsCopyWithImpl;
@useResult
$Res call({
 Map<Nutrient, int> picked
});




}
/// @nodoc
class _$DailyGoalsCopyWithImpl<$Res>
    implements $DailyGoalsCopyWith<$Res> {
  _$DailyGoalsCopyWithImpl(this._self, this._then);

  final DailyGoals _self;
  final $Res Function(DailyGoals) _then;

/// Create a copy of DailyGoals
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? picked = null,}) {
  return _then(DailyGoals(
picked: null == picked ? _self.picked : picked // ignore: cast_nullable_to_non_nullable
as Map<Nutrient, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [DailyGoals].
extension DailyGoalsPatterns on DailyGoals {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyGoals value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyGoals() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyGoals value)  $default,){
final _that = this;
switch (_that) {
case _DailyGoals():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyGoals value)?  $default,){
final _that = this;
switch (_that) {
case _DailyGoals() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<Nutrient, int> picked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyGoals() when $default != null:
return $default(_that.picked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<Nutrient, int> picked)  $default,) {final _that = this;
switch (_that) {
case _DailyGoals():
return $default(_that.picked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<Nutrient, int> picked)?  $default,) {final _that = this;
switch (_that) {
case _DailyGoals() when $default != null:
return $default(_that.picked);case _:
  return null;

}
}

}

/// @nodoc


class _DailyGoals extends DailyGoals {
  const _DailyGoals({ Map<Nutrient, int> picked = const <Nutrient, int>{}}): _picked = picked,super._();
  

 final  Map<Nutrient, int> _picked;
@override@JsonKey() Map<Nutrient, int> get picked {
  if (_picked is EqualUnmodifiableMapView) return _picked;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_picked);
}


/// Create a copy of DailyGoals
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyGoalsCopyWith<_DailyGoals> get copyWith => __$DailyGoalsCopyWithImpl<_DailyGoals>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyGoals&&const DeepCollectionEquality().equals(other.picked, _picked));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_picked));
}

@override
String toString() {
    return 'DailyGoals(picked: $picked)';
}


}

/// @nodoc
abstract mixin class _$DailyGoalsCopyWith<$Res> implements $DailyGoalsCopyWith<$Res> {
  factory _$DailyGoalsCopyWith(_DailyGoals value, $Res Function(_DailyGoals) _then) = __$DailyGoalsCopyWithImpl;
@override @useResult
$Res call({
 Map<Nutrient, int> picked
});




}
/// @nodoc
class __$DailyGoalsCopyWithImpl<$Res>
    implements _$DailyGoalsCopyWith<$Res> {
  __$DailyGoalsCopyWithImpl(this._self, this._then);

  final _DailyGoals _self;
  final $Res Function(_DailyGoals) _then;

/// Create a copy of DailyGoals
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? picked = null,}) {
  return _then(_DailyGoals(
picked: null == picked ? _self._picked : picked // ignore: cast_nullable_to_non_nullable
as Map<Nutrient, int>,
  ));
}


}

// dart format on
