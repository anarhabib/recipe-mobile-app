// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cooking_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CookingSession {

 Recipe get recipe;/// Counts from 0. Always a step the recipe has.
 int get stepIndex;/// Null on a step without a set time, such as chopping herbs.
 StepTimer? get timer;/// Whether the last move went to a later step, so the text slides in
/// from the right side.
 bool get movedForward;
/// Create a copy of CookingSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CookingSessionCopyWith<CookingSession> get copyWith => _$CookingSessionCopyWithImpl<CookingSession>(this as CookingSession, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CookingSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CookingSession&&(identical(other.recipe, _this.recipe) || other.recipe == _this.recipe)&&(identical(other.stepIndex, _this.stepIndex) || other.stepIndex == _this.stepIndex)&&(identical(other.timer, _this.timer) || other.timer == _this.timer)&&(identical(other.movedForward, _this.movedForward) || other.movedForward == _this.movedForward));
}


@override
int get hashCode {
  final _this = this as CookingSession;
  return Object.hash(runtimeType,_this.recipe,_this.stepIndex,_this.timer,_this.movedForward);
}

@override
String toString() {
  final _this = this as CookingSession;
  return 'CookingSession(recipe: ${_this.recipe}, stepIndex: ${_this.stepIndex}, timer: ${_this.timer}, movedForward: ${_this.movedForward})';
}


}

/// @nodoc
abstract mixin class $CookingSessionCopyWith<$Res>  {
  factory $CookingSessionCopyWith(CookingSession value, $Res Function(CookingSession) _then) = _$CookingSessionCopyWithImpl;
@useResult
$Res call({
 Recipe recipe, int stepIndex, StepTimer? timer, bool movedForward
});


$RecipeCopyWith<$Res> get recipe;$StepTimerCopyWith<$Res>? get timer;

}
/// @nodoc
class _$CookingSessionCopyWithImpl<$Res>
    implements $CookingSessionCopyWith<$Res> {
  _$CookingSessionCopyWithImpl(this._self, this._then);

  final CookingSession _self;
  final $Res Function(CookingSession) _then;

/// Create a copy of CookingSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? recipe = null,Object? stepIndex = null,Object? timer = freezed,Object? movedForward = null,}) {
  return _then(CookingSession(
recipe: null == recipe ? _self.recipe : recipe // ignore: cast_nullable_to_non_nullable
as Recipe,stepIndex: null == stepIndex ? _self.stepIndex : stepIndex // ignore: cast_nullable_to_non_nullable
as int,timer: freezed == timer ? _self.timer : timer // ignore: cast_nullable_to_non_nullable
as StepTimer?,movedForward: null == movedForward ? _self.movedForward : movedForward // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of CookingSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeCopyWith<$Res> get recipe {
  
  return $RecipeCopyWith<$Res>(_self.recipe, (value) {
    return _then(_self.copyWith(recipe: value));
  });
}/// Create a copy of CookingSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StepTimerCopyWith<$Res>? get timer {
    if (_self.timer == null) {
    return null;
  }

  return $StepTimerCopyWith<$Res>(_self.timer!, (value) {
    return _then(_self.copyWith(timer: value));
  });
}
}


/// Adds pattern-matching-related methods to [CookingSession].
extension CookingSessionPatterns on CookingSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CookingSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CookingSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CookingSession value)  $default,){
final _that = this;
switch (_that) {
case _CookingSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CookingSession value)?  $default,){
final _that = this;
switch (_that) {
case _CookingSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Recipe recipe,  int stepIndex,  StepTimer? timer,  bool movedForward)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CookingSession() when $default != null:
return $default(_that.recipe,_that.stepIndex,_that.timer,_that.movedForward);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Recipe recipe,  int stepIndex,  StepTimer? timer,  bool movedForward)  $default,) {final _that = this;
switch (_that) {
case _CookingSession():
return $default(_that.recipe,_that.stepIndex,_that.timer,_that.movedForward);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Recipe recipe,  int stepIndex,  StepTimer? timer,  bool movedForward)?  $default,) {final _that = this;
switch (_that) {
case _CookingSession() when $default != null:
return $default(_that.recipe,_that.stepIndex,_that.timer,_that.movedForward);case _:
  return null;

}
}

}

/// @nodoc


class _CookingSession extends CookingSession {
  const _CookingSession({required this.recipe, required this.stepIndex, required this.timer, this.movedForward = true}): super._();
  

@override final  Recipe recipe;
/// Counts from 0. Always a step the recipe has.
@override final  int stepIndex;
/// Null on a step without a set time, such as chopping herbs.
@override final  StepTimer? timer;
/// Whether the last move went to a later step, so the text slides in
/// from the right side.
@override@JsonKey() final  bool movedForward;

/// Create a copy of CookingSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CookingSessionCopyWith<_CookingSession> get copyWith => __$CookingSessionCopyWithImpl<_CookingSession>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CookingSession&&(identical(other.recipe, recipe) || other.recipe == recipe)&&(identical(other.stepIndex, stepIndex) || other.stepIndex == stepIndex)&&(identical(other.timer, timer) || other.timer == timer)&&(identical(other.movedForward, movedForward) || other.movedForward == movedForward));
}


@override
int get hashCode {
    return Object.hash(runtimeType,recipe,stepIndex,timer,movedForward);
}

@override
String toString() {
    return 'CookingSession(recipe: $recipe, stepIndex: $stepIndex, timer: $timer, movedForward: $movedForward)';
}


}

/// @nodoc
abstract mixin class _$CookingSessionCopyWith<$Res> implements $CookingSessionCopyWith<$Res> {
  factory _$CookingSessionCopyWith(_CookingSession value, $Res Function(_CookingSession) _then) = __$CookingSessionCopyWithImpl;
@override @useResult
$Res call({
 Recipe recipe, int stepIndex, StepTimer? timer, bool movedForward
});


@override $RecipeCopyWith<$Res> get recipe;@override $StepTimerCopyWith<$Res>? get timer;

}
/// @nodoc
class __$CookingSessionCopyWithImpl<$Res>
    implements _$CookingSessionCopyWith<$Res> {
  __$CookingSessionCopyWithImpl(this._self, this._then);

  final _CookingSession _self;
  final $Res Function(_CookingSession) _then;

/// Create a copy of CookingSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? recipe = null,Object? stepIndex = null,Object? timer = freezed,Object? movedForward = null,}) {
  return _then(_CookingSession(
recipe: null == recipe ? _self.recipe : recipe // ignore: cast_nullable_to_non_nullable
as Recipe,stepIndex: null == stepIndex ? _self.stepIndex : stepIndex // ignore: cast_nullable_to_non_nullable
as int,timer: freezed == timer ? _self.timer : timer // ignore: cast_nullable_to_non_nullable
as StepTimer?,movedForward: null == movedForward ? _self.movedForward : movedForward // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of CookingSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeCopyWith<$Res> get recipe {
  
  return $RecipeCopyWith<$Res>(_self.recipe, (value) {
    return _then(_self.copyWith(recipe: value));
  });
}/// Create a copy of CookingSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StepTimerCopyWith<$Res>? get timer {
    if (_self.timer == null) {
    return null;
  }

  return $StepTimerCopyWith<$Res>(_self.timer!, (value) {
    return _then(_self.copyWith(timer: value));
  });
}
}

// dart format on
