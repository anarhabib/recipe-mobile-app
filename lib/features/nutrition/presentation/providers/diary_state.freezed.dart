// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'diary_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DiaryState {

/// Monday to Sunday.
 List<DateTime> get week; List<DiaryMeal> get weekMeals;/// The picked day's place in [week], from 0.
 int get selectedIndex;
/// Create a copy of DiaryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiaryStateCopyWith<DiaryState> get copyWith => _$DiaryStateCopyWithImpl<DiaryState>(this as DiaryState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DiaryState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiaryState&&const DeepCollectionEquality().equals(other.week, _this.week)&&const DeepCollectionEquality().equals(other.weekMeals, _this.weekMeals)&&(identical(other.selectedIndex, _this.selectedIndex) || other.selectedIndex == _this.selectedIndex));
}


@override
int get hashCode {
  final _this = this as DiaryState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.week),const DeepCollectionEquality().hash(_this.weekMeals),_this.selectedIndex);
}

@override
String toString() {
  final _this = this as DiaryState;
  return 'DiaryState(week: ${_this.week}, weekMeals: ${_this.weekMeals}, selectedIndex: ${_this.selectedIndex})';
}


}

/// @nodoc
abstract mixin class $DiaryStateCopyWith<$Res>  {
  factory $DiaryStateCopyWith(DiaryState value, $Res Function(DiaryState) _then) = _$DiaryStateCopyWithImpl;
@useResult
$Res call({
 List<DateTime> week, List<DiaryMeal> weekMeals, int selectedIndex
});




}
/// @nodoc
class _$DiaryStateCopyWithImpl<$Res>
    implements $DiaryStateCopyWith<$Res> {
  _$DiaryStateCopyWithImpl(this._self, this._then);

  final DiaryState _self;
  final $Res Function(DiaryState) _then;

/// Create a copy of DiaryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? week = null,Object? weekMeals = null,Object? selectedIndex = null,}) {
  return _then(DiaryState(
week: null == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as List<DateTime>,weekMeals: null == weekMeals ? _self.weekMeals : weekMeals // ignore: cast_nullable_to_non_nullable
as List<DiaryMeal>,selectedIndex: null == selectedIndex ? _self.selectedIndex : selectedIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DiaryState].
extension DiaryStatePatterns on DiaryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiaryState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiaryState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiaryState value)  $default,){
final _that = this;
switch (_that) {
case _DiaryState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiaryState value)?  $default,){
final _that = this;
switch (_that) {
case _DiaryState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<DateTime> week,  List<DiaryMeal> weekMeals,  int selectedIndex)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiaryState() when $default != null:
return $default(_that.week,_that.weekMeals,_that.selectedIndex);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<DateTime> week,  List<DiaryMeal> weekMeals,  int selectedIndex)  $default,) {final _that = this;
switch (_that) {
case _DiaryState():
return $default(_that.week,_that.weekMeals,_that.selectedIndex);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<DateTime> week,  List<DiaryMeal> weekMeals,  int selectedIndex)?  $default,) {final _that = this;
switch (_that) {
case _DiaryState() when $default != null:
return $default(_that.week,_that.weekMeals,_that.selectedIndex);case _:
  return null;

}
}

}

/// @nodoc


class _DiaryState extends DiaryState {
  const _DiaryState({required  List<DateTime> week, required  List<DiaryMeal> weekMeals, required this.selectedIndex}): _week = week,_weekMeals = weekMeals,super._();
  

/// Monday to Sunday.
 final  List<DateTime> _week;
/// Monday to Sunday.
@override List<DateTime> get week {
  if (_week is EqualUnmodifiableListView) return _week;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_week);
}

 final  List<DiaryMeal> _weekMeals;
@override List<DiaryMeal> get weekMeals {
  if (_weekMeals is EqualUnmodifiableListView) return _weekMeals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_weekMeals);
}

/// The picked day's place in [week], from 0.
@override final  int selectedIndex;

/// Create a copy of DiaryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiaryStateCopyWith<_DiaryState> get copyWith => __$DiaryStateCopyWithImpl<_DiaryState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiaryState&&const DeepCollectionEquality().equals(other.week, _week)&&const DeepCollectionEquality().equals(other.weekMeals, _weekMeals)&&(identical(other.selectedIndex, selectedIndex) || other.selectedIndex == selectedIndex));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_week),const DeepCollectionEquality().hash(_weekMeals),selectedIndex);
}

@override
String toString() {
    return 'DiaryState(week: $week, weekMeals: $weekMeals, selectedIndex: $selectedIndex)';
}


}

/// @nodoc
abstract mixin class _$DiaryStateCopyWith<$Res> implements $DiaryStateCopyWith<$Res> {
  factory _$DiaryStateCopyWith(_DiaryState value, $Res Function(_DiaryState) _then) = __$DiaryStateCopyWithImpl;
@override @useResult
$Res call({
 List<DateTime> week, List<DiaryMeal> weekMeals, int selectedIndex
});




}
/// @nodoc
class __$DiaryStateCopyWithImpl<$Res>
    implements _$DiaryStateCopyWith<$Res> {
  __$DiaryStateCopyWithImpl(this._self, this._then);

  final _DiaryState _self;
  final $Res Function(_DiaryState) _then;

/// Create a copy of DiaryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? week = null,Object? weekMeals = null,Object? selectedIndex = null,}) {
  return _then(_DiaryState(
week: null == week ? _self._week : week // ignore: cast_nullable_to_non_nullable
as List<DateTime>,weekMeals: null == weekMeals ? _self._weekMeals : weekMeals // ignore: cast_nullable_to_non_nullable
as List<DiaryMeal>,selectedIndex: null == selectedIndex ? _self.selectedIndex : selectedIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
