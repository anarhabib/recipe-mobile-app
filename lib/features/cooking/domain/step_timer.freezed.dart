// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'step_timer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StepTimer {

 Duration get total; Duration get left; StepTimerStatus get status;/// When the time is up. Null unless the timer runs.
 DateTime? get endsAt;
/// Create a copy of StepTimer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StepTimerCopyWith<StepTimer> get copyWith => _$StepTimerCopyWithImpl<StepTimer>(this as StepTimer, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StepTimer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StepTimer&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.left, _this.left) || other.left == _this.left)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt));
}


@override
int get hashCode {
  final _this = this as StepTimer;
  return Object.hash(runtimeType,_this.total,_this.left,_this.status,_this.endsAt);
}

@override
String toString() {
  final _this = this as StepTimer;
  return 'StepTimer(total: ${_this.total}, left: ${_this.left}, status: ${_this.status}, endsAt: ${_this.endsAt})';
}


}

/// @nodoc
abstract mixin class $StepTimerCopyWith<$Res>  {
  factory $StepTimerCopyWith(StepTimer value, $Res Function(StepTimer) _then) = _$StepTimerCopyWithImpl;
@useResult
$Res call({
 Duration total, Duration left, StepTimerStatus status, DateTime? endsAt
});




}
/// @nodoc
class _$StepTimerCopyWithImpl<$Res>
    implements $StepTimerCopyWith<$Res> {
  _$StepTimerCopyWithImpl(this._self, this._then);

  final StepTimer _self;
  final $Res Function(StepTimer) _then;

/// Create a copy of StepTimer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? total = null,Object? left = null,Object? status = null,Object? endsAt = freezed,}) {
  return _then(StepTimer(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Duration,left: null == left ? _self.left : left // ignore: cast_nullable_to_non_nullable
as Duration,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StepTimerStatus,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [StepTimer].
extension StepTimerPatterns on StepTimer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StepTimer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StepTimer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StepTimer value)  $default,){
final _that = this;
switch (_that) {
case _StepTimer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StepTimer value)?  $default,){
final _that = this;
switch (_that) {
case _StepTimer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Duration total,  Duration left,  StepTimerStatus status,  DateTime? endsAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StepTimer() when $default != null:
return $default(_that.total,_that.left,_that.status,_that.endsAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Duration total,  Duration left,  StepTimerStatus status,  DateTime? endsAt)  $default,) {final _that = this;
switch (_that) {
case _StepTimer():
return $default(_that.total,_that.left,_that.status,_that.endsAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Duration total,  Duration left,  StepTimerStatus status,  DateTime? endsAt)?  $default,) {final _that = this;
switch (_that) {
case _StepTimer() when $default != null:
return $default(_that.total,_that.left,_that.status,_that.endsAt);case _:
  return null;

}
}

}

/// @nodoc


class _StepTimer extends StepTimer {
  const _StepTimer({required this.total, required this.left, this.status = StepTimerStatus.ready, this.endsAt}): super._();
  

@override final  Duration total;
@override final  Duration left;
@override@JsonKey() final  StepTimerStatus status;
/// When the time is up. Null unless the timer runs.
@override final  DateTime? endsAt;

/// Create a copy of StepTimer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StepTimerCopyWith<_StepTimer> get copyWith => __$StepTimerCopyWithImpl<_StepTimer>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StepTimer&&(identical(other.total, total) || other.total == total)&&(identical(other.left, left) || other.left == left)&&(identical(other.status, status) || other.status == status)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,total,left,status,endsAt);
}

@override
String toString() {
    return 'StepTimer(total: $total, left: $left, status: $status, endsAt: $endsAt)';
}


}

/// @nodoc
abstract mixin class _$StepTimerCopyWith<$Res> implements $StepTimerCopyWith<$Res> {
  factory _$StepTimerCopyWith(_StepTimer value, $Res Function(_StepTimer) _then) = __$StepTimerCopyWithImpl;
@override @useResult
$Res call({
 Duration total, Duration left, StepTimerStatus status, DateTime? endsAt
});




}
/// @nodoc
class __$StepTimerCopyWithImpl<$Res>
    implements _$StepTimerCopyWith<$Res> {
  __$StepTimerCopyWithImpl(this._self, this._then);

  final _StepTimer _self;
  final $Res Function(_StepTimer) _then;

/// Create a copy of StepTimer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = null,Object? left = null,Object? status = null,Object? endsAt = freezed,}) {
  return _then(_StepTimer(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Duration,left: null == left ? _self.left : left // ignore: cast_nullable_to_non_nullable
as Duration,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StepTimerStatus,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
