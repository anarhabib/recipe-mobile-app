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
 int get selectedIndex;/// The day it is now, at midnight.
 DateTime get today;/// The meals planned in [week]. Past days' plans are left out.
 List<DiaryMeal> get weekPlans;/// Weeks from this one: -1 is last week.
 int get weekOffset;
/// Create a copy of DiaryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiaryStateCopyWith<DiaryState> get copyWith => _$DiaryStateCopyWithImpl<DiaryState>(this as DiaryState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DiaryState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiaryState&&const DeepCollectionEquality().equals(other.week, _this.week)&&const DeepCollectionEquality().equals(other.weekMeals, _this.weekMeals)&&(identical(other.selectedIndex, _this.selectedIndex) || other.selectedIndex == _this.selectedIndex)&&(identical(other.today, _this.today) || other.today == _this.today)&&const DeepCollectionEquality().equals(other.weekPlans, _this.weekPlans)&&(identical(other.weekOffset, _this.weekOffset) || other.weekOffset == _this.weekOffset));
}


@override
int get hashCode {
  final _this = this as DiaryState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.week),const DeepCollectionEquality().hash(_this.weekMeals),_this.selectedIndex,_this.today,const DeepCollectionEquality().hash(_this.weekPlans),_this.weekOffset);
}

@override
String toString() {
  final _this = this as DiaryState;
  return 'DiaryState(week: ${_this.week}, weekMeals: ${_this.weekMeals}, selectedIndex: ${_this.selectedIndex}, today: ${_this.today}, weekPlans: ${_this.weekPlans}, weekOffset: ${_this.weekOffset})';
}


}

/// @nodoc
abstract mixin class $DiaryStateCopyWith<$Res>  {
  factory $DiaryStateCopyWith(DiaryState value, $Res Function(DiaryState) _then) = _$DiaryStateCopyWithImpl;
@useResult
$Res call({
 List<DateTime> week, List<DiaryMeal> weekMeals, int selectedIndex, DateTime today, List<DiaryMeal> weekPlans, int weekOffset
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
@pragma('vm:prefer-inline') @override $Res call({Object? week = null,Object? weekMeals = null,Object? selectedIndex = null,Object? today = null,Object? weekPlans = null,Object? weekOffset = null,}) {
  return _then(DiaryState(
week: null == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as List<DateTime>,weekMeals: null == weekMeals ? _self.weekMeals : weekMeals // ignore: cast_nullable_to_non_nullable
as List<DiaryMeal>,selectedIndex: null == selectedIndex ? _self.selectedIndex : selectedIndex // ignore: cast_nullable_to_non_nullable
as int,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,weekPlans: null == weekPlans ? _self.weekPlans : weekPlans // ignore: cast_nullable_to_non_nullable
as List<DiaryMeal>,weekOffset: null == weekOffset ? _self.weekOffset : weekOffset // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<DateTime> week,  List<DiaryMeal> weekMeals,  int selectedIndex,  DateTime today,  List<DiaryMeal> weekPlans,  int weekOffset)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiaryState() when $default != null:
return $default(_that.week,_that.weekMeals,_that.selectedIndex,_that.today,_that.weekPlans,_that.weekOffset);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<DateTime> week,  List<DiaryMeal> weekMeals,  int selectedIndex,  DateTime today,  List<DiaryMeal> weekPlans,  int weekOffset)  $default,) {final _that = this;
switch (_that) {
case _DiaryState():
return $default(_that.week,_that.weekMeals,_that.selectedIndex,_that.today,_that.weekPlans,_that.weekOffset);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<DateTime> week,  List<DiaryMeal> weekMeals,  int selectedIndex,  DateTime today,  List<DiaryMeal> weekPlans,  int weekOffset)?  $default,) {final _that = this;
switch (_that) {
case _DiaryState() when $default != null:
return $default(_that.week,_that.weekMeals,_that.selectedIndex,_that.today,_that.weekPlans,_that.weekOffset);case _:
  return null;

}
}

}

/// @nodoc


class _DiaryState extends DiaryState {
  const _DiaryState({required  List<DateTime> week, required  List<DiaryMeal> weekMeals, required this.selectedIndex, required this.today,  List<DiaryMeal> weekPlans = const <DiaryMeal>[], this.weekOffset = 0}): _week = week,_weekMeals = weekMeals,_weekPlans = weekPlans,super._();
  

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
/// The day it is now, at midnight.
@override final  DateTime today;
/// The meals planned in [week]. Past days' plans are left out.
 final  List<DiaryMeal> _weekPlans;
/// The meals planned in [week]. Past days' plans are left out.
@override@JsonKey() List<DiaryMeal> get weekPlans {
  if (_weekPlans is EqualUnmodifiableListView) return _weekPlans;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_weekPlans);
}

/// Weeks from this one: -1 is last week.
@override@JsonKey() final  int weekOffset;

/// Create a copy of DiaryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiaryStateCopyWith<_DiaryState> get copyWith => __$DiaryStateCopyWithImpl<_DiaryState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiaryState&&const DeepCollectionEquality().equals(other.week, _week)&&const DeepCollectionEquality().equals(other.weekMeals, _weekMeals)&&(identical(other.selectedIndex, selectedIndex) || other.selectedIndex == selectedIndex)&&(identical(other.today, today) || other.today == today)&&const DeepCollectionEquality().equals(other.weekPlans, _weekPlans)&&(identical(other.weekOffset, weekOffset) || other.weekOffset == weekOffset));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_week),const DeepCollectionEquality().hash(_weekMeals),selectedIndex,today,const DeepCollectionEquality().hash(_weekPlans),weekOffset);
}

@override
String toString() {
    return 'DiaryState(week: $week, weekMeals: $weekMeals, selectedIndex: $selectedIndex, today: $today, weekPlans: $weekPlans, weekOffset: $weekOffset)';
}


}

/// @nodoc
abstract mixin class _$DiaryStateCopyWith<$Res> implements $DiaryStateCopyWith<$Res> {
  factory _$DiaryStateCopyWith(_DiaryState value, $Res Function(_DiaryState) _then) = __$DiaryStateCopyWithImpl;
@override @useResult
$Res call({
 List<DateTime> week, List<DiaryMeal> weekMeals, int selectedIndex, DateTime today, List<DiaryMeal> weekPlans, int weekOffset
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
@override @pragma('vm:prefer-inline') $Res call({Object? week = null,Object? weekMeals = null,Object? selectedIndex = null,Object? today = null,Object? weekPlans = null,Object? weekOffset = null,}) {
  return _then(_DiaryState(
week: null == week ? _self._week : week // ignore: cast_nullable_to_non_nullable
as List<DateTime>,weekMeals: null == weekMeals ? _self._weekMeals : weekMeals // ignore: cast_nullable_to_non_nullable
as List<DiaryMeal>,selectedIndex: null == selectedIndex ? _self.selectedIndex : selectedIndex // ignore: cast_nullable_to_non_nullable
as int,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,weekPlans: null == weekPlans ? _self._weekPlans : weekPlans // ignore: cast_nullable_to_non_nullable
as List<DiaryMeal>,weekOffset: null == weekOffset ? _self.weekOffset : weekOffset // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
