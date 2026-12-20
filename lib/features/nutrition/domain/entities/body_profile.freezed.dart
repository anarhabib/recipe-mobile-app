// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'body_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BodyProfile {

 BodySex get sex; int get age; double get heightCm; double get weightKg; ActivityLevel get activity; WeightAim get aim;
/// Create a copy of BodyProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BodyProfileCopyWith<BodyProfile> get copyWith => _$BodyProfileCopyWithImpl<BodyProfile>(this as BodyProfile, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BodyProfile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BodyProfile&&(identical(other.sex, _this.sex) || other.sex == _this.sex)&&(identical(other.age, _this.age) || other.age == _this.age)&&(identical(other.heightCm, _this.heightCm) || other.heightCm == _this.heightCm)&&(identical(other.weightKg, _this.weightKg) || other.weightKg == _this.weightKg)&&(identical(other.activity, _this.activity) || other.activity == _this.activity)&&(identical(other.aim, _this.aim) || other.aim == _this.aim));
}


@override
int get hashCode {
  final _this = this as BodyProfile;
  return Object.hash(runtimeType,_this.sex,_this.age,_this.heightCm,_this.weightKg,_this.activity,_this.aim);
}

@override
String toString() {
  final _this = this as BodyProfile;
  return 'BodyProfile(sex: ${_this.sex}, age: ${_this.age}, heightCm: ${_this.heightCm}, weightKg: ${_this.weightKg}, activity: ${_this.activity}, aim: ${_this.aim})';
}


}

/// @nodoc
abstract mixin class $BodyProfileCopyWith<$Res>  {
  factory $BodyProfileCopyWith(BodyProfile value, $Res Function(BodyProfile) _then) = _$BodyProfileCopyWithImpl;
@useResult
$Res call({
 BodySex sex, int age, double heightCm, double weightKg, ActivityLevel activity, WeightAim aim
});




}
/// @nodoc
class _$BodyProfileCopyWithImpl<$Res>
    implements $BodyProfileCopyWith<$Res> {
  _$BodyProfileCopyWithImpl(this._self, this._then);

  final BodyProfile _self;
  final $Res Function(BodyProfile) _then;

/// Create a copy of BodyProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sex = null,Object? age = null,Object? heightCm = null,Object? weightKg = null,Object? activity = null,Object? aim = null,}) {
  return _then(BodyProfile(
sex: null == sex ? _self.sex : sex // ignore: cast_nullable_to_non_nullable
as BodySex,age: null == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int,heightCm: null == heightCm ? _self.heightCm : heightCm // ignore: cast_nullable_to_non_nullable
as double,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,activity: null == activity ? _self.activity : activity // ignore: cast_nullable_to_non_nullable
as ActivityLevel,aim: null == aim ? _self.aim : aim // ignore: cast_nullable_to_non_nullable
as WeightAim,
  ));
}

}


/// Adds pattern-matching-related methods to [BodyProfile].
extension BodyProfilePatterns on BodyProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BodyProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BodyProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BodyProfile value)  $default,){
final _that = this;
switch (_that) {
case _BodyProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BodyProfile value)?  $default,){
final _that = this;
switch (_that) {
case _BodyProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BodySex sex,  int age,  double heightCm,  double weightKg,  ActivityLevel activity,  WeightAim aim)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BodyProfile() when $default != null:
return $default(_that.sex,_that.age,_that.heightCm,_that.weightKg,_that.activity,_that.aim);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BodySex sex,  int age,  double heightCm,  double weightKg,  ActivityLevel activity,  WeightAim aim)  $default,) {final _that = this;
switch (_that) {
case _BodyProfile():
return $default(_that.sex,_that.age,_that.heightCm,_that.weightKg,_that.activity,_that.aim);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BodySex sex,  int age,  double heightCm,  double weightKg,  ActivityLevel activity,  WeightAim aim)?  $default,) {final _that = this;
switch (_that) {
case _BodyProfile() when $default != null:
return $default(_that.sex,_that.age,_that.heightCm,_that.weightKg,_that.activity,_that.aim);case _:
  return null;

}
}

}

/// @nodoc


class _BodyProfile extends BodyProfile {
  const _BodyProfile({required this.sex, required this.age, required this.heightCm, required this.weightKg, required this.activity, required this.aim}): super._();
  

@override final  BodySex sex;
@override final  int age;
@override final  double heightCm;
@override final  double weightKg;
@override final  ActivityLevel activity;
@override final  WeightAim aim;

/// Create a copy of BodyProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BodyProfileCopyWith<_BodyProfile> get copyWith => __$BodyProfileCopyWithImpl<_BodyProfile>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BodyProfile&&(identical(other.sex, sex) || other.sex == sex)&&(identical(other.age, age) || other.age == age)&&(identical(other.heightCm, heightCm) || other.heightCm == heightCm)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&(identical(other.activity, activity) || other.activity == activity)&&(identical(other.aim, aim) || other.aim == aim));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sex,age,heightCm,weightKg,activity,aim);
}

@override
String toString() {
    return 'BodyProfile(sex: $sex, age: $age, heightCm: $heightCm, weightKg: $weightKg, activity: $activity, aim: $aim)';
}


}

/// @nodoc
abstract mixin class _$BodyProfileCopyWith<$Res> implements $BodyProfileCopyWith<$Res> {
  factory _$BodyProfileCopyWith(_BodyProfile value, $Res Function(_BodyProfile) _then) = __$BodyProfileCopyWithImpl;
@override @useResult
$Res call({
 BodySex sex, int age, double heightCm, double weightKg, ActivityLevel activity, WeightAim aim
});




}
/// @nodoc
class __$BodyProfileCopyWithImpl<$Res>
    implements _$BodyProfileCopyWith<$Res> {
  __$BodyProfileCopyWithImpl(this._self, this._then);

  final _BodyProfile _self;
  final $Res Function(_BodyProfile) _then;

/// Create a copy of BodyProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sex = null,Object? age = null,Object? heightCm = null,Object? weightKg = null,Object? activity = null,Object? aim = null,}) {
  return _then(_BodyProfile(
sex: null == sex ? _self.sex : sex // ignore: cast_nullable_to_non_nullable
as BodySex,age: null == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int,heightCm: null == heightCm ? _self.heightCm : heightCm // ignore: cast_nullable_to_non_nullable
as double,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,activity: null == activity ? _self.activity : activity // ignore: cast_nullable_to_non_nullable
as ActivityLevel,aim: null == aim ? _self.aim : aim // ignore: cast_nullable_to_non_nullable
as WeightAim,
  ));
}


}

// dart format on
