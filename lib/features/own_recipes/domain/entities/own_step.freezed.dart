// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'own_step.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OwnStep {

 String get text;/// How long the step's timer runs, or null for a step without one.
 int? get timerMinutes;
/// Create a copy of OwnStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OwnStepCopyWith<OwnStep> get copyWith => _$OwnStepCopyWithImpl<OwnStep>(this as OwnStep, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OwnStep;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OwnStep&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.timerMinutes, _this.timerMinutes) || other.timerMinutes == _this.timerMinutes));
}


@override
int get hashCode {
  final _this = this as OwnStep;
  return Object.hash(runtimeType,_this.text,_this.timerMinutes);
}

@override
String toString() {
  final _this = this as OwnStep;
  return 'OwnStep(text: ${_this.text}, timerMinutes: ${_this.timerMinutes})';
}


}

/// @nodoc
abstract mixin class $OwnStepCopyWith<$Res>  {
  factory $OwnStepCopyWith(OwnStep value, $Res Function(OwnStep) _then) = _$OwnStepCopyWithImpl;
@useResult
$Res call({
 String text, int? timerMinutes
});




}
/// @nodoc
class _$OwnStepCopyWithImpl<$Res>
    implements $OwnStepCopyWith<$Res> {
  _$OwnStepCopyWithImpl(this._self, this._then);

  final OwnStep _self;
  final $Res Function(OwnStep) _then;

/// Create a copy of OwnStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? timerMinutes = freezed,}) {
  return _then(OwnStep(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,timerMinutes: freezed == timerMinutes ? _self.timerMinutes : timerMinutes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [OwnStep].
extension OwnStepPatterns on OwnStep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OwnStep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OwnStep() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OwnStep value)  $default,){
final _that = this;
switch (_that) {
case _OwnStep():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OwnStep value)?  $default,){
final _that = this;
switch (_that) {
case _OwnStep() when $default != null:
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
case _OwnStep() when $default != null:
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
case _OwnStep():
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
case _OwnStep() when $default != null:
return $default(_that.text,_that.timerMinutes);case _:
  return null;

}
}

}

/// @nodoc


class _OwnStep implements OwnStep {
  const _OwnStep({required this.text, this.timerMinutes});
  

@override final  String text;
/// How long the step's timer runs, or null for a step without one.
@override final  int? timerMinutes;

/// Create a copy of OwnStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OwnStepCopyWith<_OwnStep> get copyWith => __$OwnStepCopyWithImpl<_OwnStep>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OwnStep&&(identical(other.text, text) || other.text == text)&&(identical(other.timerMinutes, timerMinutes) || other.timerMinutes == timerMinutes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,text,timerMinutes);
}

@override
String toString() {
    return 'OwnStep(text: $text, timerMinutes: $timerMinutes)';
}


}

/// @nodoc
abstract mixin class _$OwnStepCopyWith<$Res> implements $OwnStepCopyWith<$Res> {
  factory _$OwnStepCopyWith(_OwnStep value, $Res Function(_OwnStep) _then) = __$OwnStepCopyWithImpl;
@override @useResult
$Res call({
 String text, int? timerMinutes
});




}
/// @nodoc
class __$OwnStepCopyWithImpl<$Res>
    implements _$OwnStepCopyWith<$Res> {
  __$OwnStepCopyWithImpl(this._self, this._then);

  final _OwnStep _self;
  final $Res Function(_OwnStep) _then;

/// Create a copy of OwnStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? timerMinutes = freezed,}) {
  return _then(_OwnStep(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,timerMinutes: freezed == timerMinutes ? _self.timerMinutes : timerMinutes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
