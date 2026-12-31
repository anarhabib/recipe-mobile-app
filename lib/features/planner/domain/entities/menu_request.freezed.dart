// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'menu_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MenuRequest {

/// The days to fill, in order, at midnight.
 List<DateTime> get days;/// The goals for one day.
 Nutrition get goals;/// Already planned on [days]. They stay, and the menu fits around them.
 List<DiaryMeal> get kept;/// Only dishes for this diet. Null means every dish.
 Diet? get diet; bool get isHealthyOnly;/// Whether a dinner is also the next day's lunch.
 bool get cooksAhead;/// Whether no dish is chosen twice, as long as there are enough.
 bool get avoidsRepeats;/// What is at home, when dishes made with it should come first. Null
/// when that doesn't matter.
 Set<String>? get pantryIds;/// Another number gives another menu; the same one the same menu.
 int get variant;
/// Create a copy of MenuRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MenuRequestCopyWith<MenuRequest> get copyWith => _$MenuRequestCopyWithImpl<MenuRequest>(this as MenuRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MenuRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MenuRequest&&const DeepCollectionEquality().equals(other.days, _this.days)&&(identical(other.goals, _this.goals) || other.goals == _this.goals)&&const DeepCollectionEquality().equals(other.kept, _this.kept)&&(identical(other.diet, _this.diet) || other.diet == _this.diet)&&(identical(other.isHealthyOnly, _this.isHealthyOnly) || other.isHealthyOnly == _this.isHealthyOnly)&&(identical(other.cooksAhead, _this.cooksAhead) || other.cooksAhead == _this.cooksAhead)&&(identical(other.avoidsRepeats, _this.avoidsRepeats) || other.avoidsRepeats == _this.avoidsRepeats)&&const DeepCollectionEquality().equals(other.pantryIds, _this.pantryIds)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}


@override
int get hashCode {
  final _this = this as MenuRequest;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.days),_this.goals,const DeepCollectionEquality().hash(_this.kept),_this.diet,_this.isHealthyOnly,_this.cooksAhead,_this.avoidsRepeats,const DeepCollectionEquality().hash(_this.pantryIds),_this.variant);
}

@override
String toString() {
  final _this = this as MenuRequest;
  return 'MenuRequest(days: ${_this.days}, goals: ${_this.goals}, kept: ${_this.kept}, diet: ${_this.diet}, isHealthyOnly: ${_this.isHealthyOnly}, cooksAhead: ${_this.cooksAhead}, avoidsRepeats: ${_this.avoidsRepeats}, pantryIds: ${_this.pantryIds}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $MenuRequestCopyWith<$Res>  {
  factory $MenuRequestCopyWith(MenuRequest value, $Res Function(MenuRequest) _then) = _$MenuRequestCopyWithImpl;
@useResult
$Res call({
 List<DateTime> days, Nutrition goals, List<DiaryMeal> kept, Diet? diet, bool isHealthyOnly, bool cooksAhead, bool avoidsRepeats, Set<String>? pantryIds, int variant
});


$NutritionCopyWith<$Res> get goals;

}
/// @nodoc
class _$MenuRequestCopyWithImpl<$Res>
    implements $MenuRequestCopyWith<$Res> {
  _$MenuRequestCopyWithImpl(this._self, this._then);

  final MenuRequest _self;
  final $Res Function(MenuRequest) _then;

/// Create a copy of MenuRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? days = null,Object? goals = null,Object? kept = null,Object? diet = freezed,Object? isHealthyOnly = null,Object? cooksAhead = null,Object? avoidsRepeats = null,Object? pantryIds = freezed,Object? variant = null,}) {
  return _then(MenuRequest(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<DateTime>,goals: null == goals ? _self.goals : goals // ignore: cast_nullable_to_non_nullable
as Nutrition,kept: null == kept ? _self.kept : kept // ignore: cast_nullable_to_non_nullable
as List<DiaryMeal>,diet: freezed == diet ? _self.diet : diet // ignore: cast_nullable_to_non_nullable
as Diet?,isHealthyOnly: null == isHealthyOnly ? _self.isHealthyOnly : isHealthyOnly // ignore: cast_nullable_to_non_nullable
as bool,cooksAhead: null == cooksAhead ? _self.cooksAhead : cooksAhead // ignore: cast_nullable_to_non_nullable
as bool,avoidsRepeats: null == avoidsRepeats ? _self.avoidsRepeats : avoidsRepeats // ignore: cast_nullable_to_non_nullable
as bool,pantryIds: freezed == pantryIds ? _self.pantryIds : pantryIds // ignore: cast_nullable_to_non_nullable
as Set<String>?,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of MenuRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionCopyWith<$Res> get goals {
  
  return $NutritionCopyWith<$Res>(_self.goals, (value) {
    return _then(_self.copyWith(goals: value));
  });
}
}


/// Adds pattern-matching-related methods to [MenuRequest].
extension MenuRequestPatterns on MenuRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MenuRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MenuRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MenuRequest value)  $default,){
final _that = this;
switch (_that) {
case _MenuRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MenuRequest value)?  $default,){
final _that = this;
switch (_that) {
case _MenuRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<DateTime> days,  Nutrition goals,  List<DiaryMeal> kept,  Diet? diet,  bool isHealthyOnly,  bool cooksAhead,  bool avoidsRepeats,  Set<String>? pantryIds,  int variant)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MenuRequest() when $default != null:
return $default(_that.days,_that.goals,_that.kept,_that.diet,_that.isHealthyOnly,_that.cooksAhead,_that.avoidsRepeats,_that.pantryIds,_that.variant);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<DateTime> days,  Nutrition goals,  List<DiaryMeal> kept,  Diet? diet,  bool isHealthyOnly,  bool cooksAhead,  bool avoidsRepeats,  Set<String>? pantryIds,  int variant)  $default,) {final _that = this;
switch (_that) {
case _MenuRequest():
return $default(_that.days,_that.goals,_that.kept,_that.diet,_that.isHealthyOnly,_that.cooksAhead,_that.avoidsRepeats,_that.pantryIds,_that.variant);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<DateTime> days,  Nutrition goals,  List<DiaryMeal> kept,  Diet? diet,  bool isHealthyOnly,  bool cooksAhead,  bool avoidsRepeats,  Set<String>? pantryIds,  int variant)?  $default,) {final _that = this;
switch (_that) {
case _MenuRequest() when $default != null:
return $default(_that.days,_that.goals,_that.kept,_that.diet,_that.isHealthyOnly,_that.cooksAhead,_that.avoidsRepeats,_that.pantryIds,_that.variant);case _:
  return null;

}
}

}

/// @nodoc


class _MenuRequest implements MenuRequest {
  const _MenuRequest({required  List<DateTime> days, required this.goals,  List<DiaryMeal> kept = const <DiaryMeal>[], this.diet, this.isHealthyOnly = false, this.cooksAhead = true, this.avoidsRepeats = false,  Set<String>? pantryIds, this.variant = 0}): _days = days,_kept = kept,_pantryIds = pantryIds;
  

/// The days to fill, in order, at midnight.
 final  List<DateTime> _days;
/// The days to fill, in order, at midnight.
@override List<DateTime> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

/// The goals for one day.
@override final  Nutrition goals;
/// Already planned on [days]. They stay, and the menu fits around them.
 final  List<DiaryMeal> _kept;
/// Already planned on [days]. They stay, and the menu fits around them.
@override@JsonKey() List<DiaryMeal> get kept {
  if (_kept is EqualUnmodifiableListView) return _kept;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_kept);
}

/// Only dishes for this diet. Null means every dish.
@override final  Diet? diet;
@override@JsonKey() final  bool isHealthyOnly;
/// Whether a dinner is also the next day's lunch.
@override@JsonKey() final  bool cooksAhead;
/// Whether no dish is chosen twice, as long as there are enough.
@override@JsonKey() final  bool avoidsRepeats;
/// What is at home, when dishes made with it should come first. Null
/// when that doesn't matter.
 final  Set<String>? _pantryIds;
/// What is at home, when dishes made with it should come first. Null
/// when that doesn't matter.
@override Set<String>? get pantryIds {
  final value = _pantryIds;
  if (value == null) return null;
  if (_pantryIds is EqualUnmodifiableSetView) return _pantryIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(value);
}

/// Another number gives another menu; the same one the same menu.
@override@JsonKey() final  int variant;

/// Create a copy of MenuRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MenuRequestCopyWith<_MenuRequest> get copyWith => __$MenuRequestCopyWithImpl<_MenuRequest>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MenuRequest&&const DeepCollectionEquality().equals(other.days, _days)&&(identical(other.goals, goals) || other.goals == goals)&&const DeepCollectionEquality().equals(other.kept, _kept)&&(identical(other.diet, diet) || other.diet == diet)&&(identical(other.isHealthyOnly, isHealthyOnly) || other.isHealthyOnly == isHealthyOnly)&&(identical(other.cooksAhead, cooksAhead) || other.cooksAhead == cooksAhead)&&(identical(other.avoidsRepeats, avoidsRepeats) || other.avoidsRepeats == avoidsRepeats)&&const DeepCollectionEquality().equals(other.pantryIds, _pantryIds)&&(identical(other.variant, variant) || other.variant == variant));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_days),goals,const DeepCollectionEquality().hash(_kept),diet,isHealthyOnly,cooksAhead,avoidsRepeats,const DeepCollectionEquality().hash(_pantryIds),variant);
}

@override
String toString() {
    return 'MenuRequest(days: $days, goals: $goals, kept: $kept, diet: $diet, isHealthyOnly: $isHealthyOnly, cooksAhead: $cooksAhead, avoidsRepeats: $avoidsRepeats, pantryIds: $pantryIds, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$MenuRequestCopyWith<$Res> implements $MenuRequestCopyWith<$Res> {
  factory _$MenuRequestCopyWith(_MenuRequest value, $Res Function(_MenuRequest) _then) = __$MenuRequestCopyWithImpl;
@override @useResult
$Res call({
 List<DateTime> days, Nutrition goals, List<DiaryMeal> kept, Diet? diet, bool isHealthyOnly, bool cooksAhead, bool avoidsRepeats, Set<String>? pantryIds, int variant
});


@override $NutritionCopyWith<$Res> get goals;

}
/// @nodoc
class __$MenuRequestCopyWithImpl<$Res>
    implements _$MenuRequestCopyWith<$Res> {
  __$MenuRequestCopyWithImpl(this._self, this._then);

  final _MenuRequest _self;
  final $Res Function(_MenuRequest) _then;

/// Create a copy of MenuRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? days = null,Object? goals = null,Object? kept = null,Object? diet = freezed,Object? isHealthyOnly = null,Object? cooksAhead = null,Object? avoidsRepeats = null,Object? pantryIds = freezed,Object? variant = null,}) {
  return _then(_MenuRequest(
days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<DateTime>,goals: null == goals ? _self.goals : goals // ignore: cast_nullable_to_non_nullable
as Nutrition,kept: null == kept ? _self._kept : kept // ignore: cast_nullable_to_non_nullable
as List<DiaryMeal>,diet: freezed == diet ? _self.diet : diet // ignore: cast_nullable_to_non_nullable
as Diet?,isHealthyOnly: null == isHealthyOnly ? _self.isHealthyOnly : isHealthyOnly // ignore: cast_nullable_to_non_nullable
as bool,cooksAhead: null == cooksAhead ? _self.cooksAhead : cooksAhead // ignore: cast_nullable_to_non_nullable
as bool,avoidsRepeats: null == avoidsRepeats ? _self.avoidsRepeats : avoidsRepeats // ignore: cast_nullable_to_non_nullable
as bool,pantryIds: freezed == pantryIds ? _self._pantryIds : pantryIds // ignore: cast_nullable_to_non_nullable
as Set<String>?,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of MenuRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionCopyWith<$Res> get goals {
  
  return $NutritionCopyWith<$Res>(_self.goals, (value) {
    return _then(_self.copyWith(goals: value));
  });
}
}

// dart format on
