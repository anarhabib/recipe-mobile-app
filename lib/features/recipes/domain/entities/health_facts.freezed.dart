// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'health_facts.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HealthFacts {

 FoodGroup get group;/// Saturated fat.
 double get saturates;/// All sugars, also the ones in fruit and milk.
 double get sugars; double get salt;
/// Create a copy of HealthFacts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HealthFactsCopyWith<HealthFacts> get copyWith => _$HealthFactsCopyWithImpl<HealthFacts>(this as HealthFacts, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HealthFacts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HealthFacts&&(identical(other.group, _this.group) || other.group == _this.group)&&(identical(other.saturates, _this.saturates) || other.saturates == _this.saturates)&&(identical(other.sugars, _this.sugars) || other.sugars == _this.sugars)&&(identical(other.salt, _this.salt) || other.salt == _this.salt));
}


@override
int get hashCode {
  final _this = this as HealthFacts;
  return Object.hash(runtimeType,_this.group,_this.saturates,_this.sugars,_this.salt);
}

@override
String toString() {
  final _this = this as HealthFacts;
  return 'HealthFacts(group: ${_this.group}, saturates: ${_this.saturates}, sugars: ${_this.sugars}, salt: ${_this.salt})';
}


}

/// @nodoc
abstract mixin class $HealthFactsCopyWith<$Res>  {
  factory $HealthFactsCopyWith(HealthFacts value, $Res Function(HealthFacts) _then) = _$HealthFactsCopyWithImpl;
@useResult
$Res call({
 FoodGroup group, double saturates, double sugars, double salt
});




}
/// @nodoc
class _$HealthFactsCopyWithImpl<$Res>
    implements $HealthFactsCopyWith<$Res> {
  _$HealthFactsCopyWithImpl(this._self, this._then);

  final HealthFacts _self;
  final $Res Function(HealthFacts) _then;

/// Create a copy of HealthFacts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? group = null,Object? saturates = null,Object? sugars = null,Object? salt = null,}) {
  return _then(HealthFacts(
group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as FoodGroup,saturates: null == saturates ? _self.saturates : saturates // ignore: cast_nullable_to_non_nullable
as double,sugars: null == sugars ? _self.sugars : sugars // ignore: cast_nullable_to_non_nullable
as double,salt: null == salt ? _self.salt : salt // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [HealthFacts].
extension HealthFactsPatterns on HealthFacts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HealthFacts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HealthFacts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HealthFacts value)  $default,){
final _that = this;
switch (_that) {
case _HealthFacts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HealthFacts value)?  $default,){
final _that = this;
switch (_that) {
case _HealthFacts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FoodGroup group,  double saturates,  double sugars,  double salt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HealthFacts() when $default != null:
return $default(_that.group,_that.saturates,_that.sugars,_that.salt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FoodGroup group,  double saturates,  double sugars,  double salt)  $default,) {final _that = this;
switch (_that) {
case _HealthFacts():
return $default(_that.group,_that.saturates,_that.sugars,_that.salt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FoodGroup group,  double saturates,  double sugars,  double salt)?  $default,) {final _that = this;
switch (_that) {
case _HealthFacts() when $default != null:
return $default(_that.group,_that.saturates,_that.sugars,_that.salt);case _:
  return null;

}
}

}

/// @nodoc


class _HealthFacts implements HealthFacts {
  const _HealthFacts({required this.group, required this.saturates, required this.sugars, required this.salt});
  

@override final  FoodGroup group;
/// Saturated fat.
@override final  double saturates;
/// All sugars, also the ones in fruit and milk.
@override final  double sugars;
@override final  double salt;

/// Create a copy of HealthFacts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HealthFactsCopyWith<_HealthFacts> get copyWith => __$HealthFactsCopyWithImpl<_HealthFacts>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HealthFacts&&(identical(other.group, group) || other.group == group)&&(identical(other.saturates, saturates) || other.saturates == saturates)&&(identical(other.sugars, sugars) || other.sugars == sugars)&&(identical(other.salt, salt) || other.salt == salt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,group,saturates,sugars,salt);
}

@override
String toString() {
    return 'HealthFacts(group: $group, saturates: $saturates, sugars: $sugars, salt: $salt)';
}


}

/// @nodoc
abstract mixin class _$HealthFactsCopyWith<$Res> implements $HealthFactsCopyWith<$Res> {
  factory _$HealthFactsCopyWith(_HealthFacts value, $Res Function(_HealthFacts) _then) = __$HealthFactsCopyWithImpl;
@override @useResult
$Res call({
 FoodGroup group, double saturates, double sugars, double salt
});




}
/// @nodoc
class __$HealthFactsCopyWithImpl<$Res>
    implements _$HealthFactsCopyWith<$Res> {
  __$HealthFactsCopyWithImpl(this._self, this._then);

  final _HealthFacts _self;
  final $Res Function(_HealthFacts) _then;

/// Create a copy of HealthFacts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? group = null,Object? saturates = null,Object? sugars = null,Object? salt = null,}) {
  return _then(_HealthFacts(
group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as FoodGroup,saturates: null == saturates ? _self.saturates : saturates // ignore: cast_nullable_to_non_nullable
as double,sugars: null == sugars ? _self.sugars : sugars // ignore: cast_nullable_to_non_nullable
as double,salt: null == salt ? _self.salt : salt // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
