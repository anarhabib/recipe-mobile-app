// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'week_menu_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WeekMenuState {

 List<DateTime> get days; List<MenuItem> get items;/// What the user had planned on [days].
 List<DiaryMeal> get kept;/// Counts the menus made, so a new one plays its entrance.
 int get variant;/// What is at home, when the menu was made from it.
 Set<String>? get pantryIds;
/// Create a copy of WeekMenuState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeekMenuStateCopyWith<WeekMenuState> get copyWith => _$WeekMenuStateCopyWithImpl<WeekMenuState>(this as WeekMenuState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WeekMenuState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeekMenuState&&const DeepCollectionEquality().equals(other.days, _this.days)&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.kept, _this.kept)&&(identical(other.variant, _this.variant) || other.variant == _this.variant)&&const DeepCollectionEquality().equals(other.pantryIds, _this.pantryIds));
}


@override
int get hashCode {
  final _this = this as WeekMenuState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.days),const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.kept),_this.variant,const DeepCollectionEquality().hash(_this.pantryIds));
}

@override
String toString() {
  final _this = this as WeekMenuState;
  return 'WeekMenuState(days: ${_this.days}, items: ${_this.items}, kept: ${_this.kept}, variant: ${_this.variant}, pantryIds: ${_this.pantryIds})';
}


}

/// @nodoc
abstract mixin class $WeekMenuStateCopyWith<$Res>  {
  factory $WeekMenuStateCopyWith(WeekMenuState value, $Res Function(WeekMenuState) _then) = _$WeekMenuStateCopyWithImpl;
@useResult
$Res call({
 List<DateTime> days, List<MenuItem> items, List<DiaryMeal> kept, int variant, Set<String>? pantryIds
});




}
/// @nodoc
class _$WeekMenuStateCopyWithImpl<$Res>
    implements $WeekMenuStateCopyWith<$Res> {
  _$WeekMenuStateCopyWithImpl(this._self, this._then);

  final WeekMenuState _self;
  final $Res Function(WeekMenuState) _then;

/// Create a copy of WeekMenuState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? days = null,Object? items = null,Object? kept = null,Object? variant = null,Object? pantryIds = freezed,}) {
  return _then(WeekMenuState(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<DateTime>,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<MenuItem>,kept: null == kept ? _self.kept : kept // ignore: cast_nullable_to_non_nullable
as List<DiaryMeal>,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as int,pantryIds: freezed == pantryIds ? _self.pantryIds : pantryIds // ignore: cast_nullable_to_non_nullable
as Set<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [WeekMenuState].
extension WeekMenuStatePatterns on WeekMenuState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeekMenuState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeekMenuState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeekMenuState value)  $default,){
final _that = this;
switch (_that) {
case _WeekMenuState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeekMenuState value)?  $default,){
final _that = this;
switch (_that) {
case _WeekMenuState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<DateTime> days,  List<MenuItem> items,  List<DiaryMeal> kept,  int variant,  Set<String>? pantryIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeekMenuState() when $default != null:
return $default(_that.days,_that.items,_that.kept,_that.variant,_that.pantryIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<DateTime> days,  List<MenuItem> items,  List<DiaryMeal> kept,  int variant,  Set<String>? pantryIds)  $default,) {final _that = this;
switch (_that) {
case _WeekMenuState():
return $default(_that.days,_that.items,_that.kept,_that.variant,_that.pantryIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<DateTime> days,  List<MenuItem> items,  List<DiaryMeal> kept,  int variant,  Set<String>? pantryIds)?  $default,) {final _that = this;
switch (_that) {
case _WeekMenuState() when $default != null:
return $default(_that.days,_that.items,_that.kept,_that.variant,_that.pantryIds);case _:
  return null;

}
}

}

/// @nodoc


class _WeekMenuState extends WeekMenuState {
  const _WeekMenuState({required  List<DateTime> days, required  List<MenuItem> items, required  List<DiaryMeal> kept, this.variant = 0,  Set<String>? pantryIds}): _days = days,_items = items,_kept = kept,_pantryIds = pantryIds,super._();
  

 final  List<DateTime> _days;
@override List<DateTime> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

 final  List<MenuItem> _items;
@override List<MenuItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

/// What the user had planned on [days].
 final  List<DiaryMeal> _kept;
/// What the user had planned on [days].
@override List<DiaryMeal> get kept {
  if (_kept is EqualUnmodifiableListView) return _kept;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_kept);
}

/// Counts the menus made, so a new one plays its entrance.
@override@JsonKey() final  int variant;
/// What is at home, when the menu was made from it.
 final  Set<String>? _pantryIds;
/// What is at home, when the menu was made from it.
@override Set<String>? get pantryIds {
  final value = _pantryIds;
  if (value == null) return null;
  if (_pantryIds is EqualUnmodifiableSetView) return _pantryIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(value);
}


/// Create a copy of WeekMenuState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeekMenuStateCopyWith<_WeekMenuState> get copyWith => __$WeekMenuStateCopyWithImpl<_WeekMenuState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeekMenuState&&const DeepCollectionEquality().equals(other.days, _days)&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.kept, _kept)&&(identical(other.variant, variant) || other.variant == variant)&&const DeepCollectionEquality().equals(other.pantryIds, _pantryIds));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_days),const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_kept),variant,const DeepCollectionEquality().hash(_pantryIds));
}

@override
String toString() {
    return 'WeekMenuState(days: $days, items: $items, kept: $kept, variant: $variant, pantryIds: $pantryIds)';
}


}

/// @nodoc
abstract mixin class _$WeekMenuStateCopyWith<$Res> implements $WeekMenuStateCopyWith<$Res> {
  factory _$WeekMenuStateCopyWith(_WeekMenuState value, $Res Function(_WeekMenuState) _then) = __$WeekMenuStateCopyWithImpl;
@override @useResult
$Res call({
 List<DateTime> days, List<MenuItem> items, List<DiaryMeal> kept, int variant, Set<String>? pantryIds
});




}
/// @nodoc
class __$WeekMenuStateCopyWithImpl<$Res>
    implements _$WeekMenuStateCopyWith<$Res> {
  __$WeekMenuStateCopyWithImpl(this._self, this._then);

  final _WeekMenuState _self;
  final $Res Function(_WeekMenuState) _then;

/// Create a copy of WeekMenuState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? days = null,Object? items = null,Object? kept = null,Object? variant = null,Object? pantryIds = freezed,}) {
  return _then(_WeekMenuState(
days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<DateTime>,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<MenuItem>,kept: null == kept ? _self._kept : kept // ignore: cast_nullable_to_non_nullable
as List<DiaryMeal>,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as int,pantryIds: freezed == pantryIds ? _self._pantryIds : pantryIds // ignore: cast_nullable_to_non_nullable
as Set<String>?,
  ));
}


}

// dart format on
