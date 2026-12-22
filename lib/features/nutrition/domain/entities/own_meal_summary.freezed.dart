// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'own_meal_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OwnMealSummary {

 OwnMeal get meal;/// The lines whose ingredient is known, in the meal's order.
 List<RecipeIngredient> get lines;/// For one serving.
 Nutrition get perServing;/// For all the servings together.
 Nutrition get total;/// True when one of [lines] has a similar food's numbers, or a photo
/// gave the amounts, so the numbers are shown with ≈.
 bool get isApproximate;/// The tints of the heaviest ingredients first, for the place of the
/// photo, as ARGB.
 List<int> get colors;/// The heaviest ingredient's icon, or null for an empty meal.
 IngredientIcon? get icon;
/// Create a copy of OwnMealSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OwnMealSummaryCopyWith<OwnMealSummary> get copyWith => _$OwnMealSummaryCopyWithImpl<OwnMealSummary>(this as OwnMealSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OwnMealSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OwnMealSummary&&(identical(other.meal, _this.meal) || other.meal == _this.meal)&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&(identical(other.perServing, _this.perServing) || other.perServing == _this.perServing)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.isApproximate, _this.isApproximate) || other.isApproximate == _this.isApproximate)&&const DeepCollectionEquality().equals(other.colors, _this.colors)&&(identical(other.icon, _this.icon) || other.icon == _this.icon));
}


@override
int get hashCode {
  final _this = this as OwnMealSummary;
  return Object.hash(runtimeType,_this.meal,const DeepCollectionEquality().hash(_this.lines),_this.perServing,_this.total,_this.isApproximate,const DeepCollectionEquality().hash(_this.colors),_this.icon);
}

@override
String toString() {
  final _this = this as OwnMealSummary;
  return 'OwnMealSummary(meal: ${_this.meal}, lines: ${_this.lines}, perServing: ${_this.perServing}, total: ${_this.total}, isApproximate: ${_this.isApproximate}, colors: ${_this.colors}, icon: ${_this.icon})';
}


}

/// @nodoc
abstract mixin class $OwnMealSummaryCopyWith<$Res>  {
  factory $OwnMealSummaryCopyWith(OwnMealSummary value, $Res Function(OwnMealSummary) _then) = _$OwnMealSummaryCopyWithImpl;
@useResult
$Res call({
 OwnMeal meal, List<RecipeIngredient> lines, Nutrition perServing, Nutrition total, bool isApproximate, List<int> colors, IngredientIcon? icon
});


$OwnMealCopyWith<$Res> get meal;$NutritionCopyWith<$Res> get perServing;$NutritionCopyWith<$Res> get total;

}
/// @nodoc
class _$OwnMealSummaryCopyWithImpl<$Res>
    implements $OwnMealSummaryCopyWith<$Res> {
  _$OwnMealSummaryCopyWithImpl(this._self, this._then);

  final OwnMealSummary _self;
  final $Res Function(OwnMealSummary) _then;

/// Create a copy of OwnMealSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? meal = null,Object? lines = null,Object? perServing = null,Object? total = null,Object? isApproximate = null,Object? colors = null,Object? icon = freezed,}) {
  return _then(OwnMealSummary(
meal: null == meal ? _self.meal : meal // ignore: cast_nullable_to_non_nullable
as OwnMeal,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<RecipeIngredient>,perServing: null == perServing ? _self.perServing : perServing // ignore: cast_nullable_to_non_nullable
as Nutrition,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Nutrition,isApproximate: null == isApproximate ? _self.isApproximate : isApproximate // ignore: cast_nullable_to_non_nullable
as bool,colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as List<int>,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as IngredientIcon?,
  ));
}
/// Create a copy of OwnMealSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OwnMealCopyWith<$Res> get meal {
  
  return $OwnMealCopyWith<$Res>(_self.meal, (value) {
    return _then(_self.copyWith(meal: value));
  });
}/// Create a copy of OwnMealSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionCopyWith<$Res> get perServing {
  
  return $NutritionCopyWith<$Res>(_self.perServing, (value) {
    return _then(_self.copyWith(perServing: value));
  });
}/// Create a copy of OwnMealSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionCopyWith<$Res> get total {
  
  return $NutritionCopyWith<$Res>(_self.total, (value) {
    return _then(_self.copyWith(total: value));
  });
}
}


/// Adds pattern-matching-related methods to [OwnMealSummary].
extension OwnMealSummaryPatterns on OwnMealSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OwnMealSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OwnMealSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OwnMealSummary value)  $default,){
final _that = this;
switch (_that) {
case _OwnMealSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OwnMealSummary value)?  $default,){
final _that = this;
switch (_that) {
case _OwnMealSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OwnMeal meal,  List<RecipeIngredient> lines,  Nutrition perServing,  Nutrition total,  bool isApproximate,  List<int> colors,  IngredientIcon? icon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OwnMealSummary() when $default != null:
return $default(_that.meal,_that.lines,_that.perServing,_that.total,_that.isApproximate,_that.colors,_that.icon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OwnMeal meal,  List<RecipeIngredient> lines,  Nutrition perServing,  Nutrition total,  bool isApproximate,  List<int> colors,  IngredientIcon? icon)  $default,) {final _that = this;
switch (_that) {
case _OwnMealSummary():
return $default(_that.meal,_that.lines,_that.perServing,_that.total,_that.isApproximate,_that.colors,_that.icon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OwnMeal meal,  List<RecipeIngredient> lines,  Nutrition perServing,  Nutrition total,  bool isApproximate,  List<int> colors,  IngredientIcon? icon)?  $default,) {final _that = this;
switch (_that) {
case _OwnMealSummary() when $default != null:
return $default(_that.meal,_that.lines,_that.perServing,_that.total,_that.isApproximate,_that.colors,_that.icon);case _:
  return null;

}
}

}

/// @nodoc


class _OwnMealSummary implements OwnMealSummary {
  const _OwnMealSummary({required this.meal, required  List<RecipeIngredient> lines, required this.perServing, required this.total, required this.isApproximate, required  List<int> colors, this.icon}): _lines = lines,_colors = colors;
  

@override final  OwnMeal meal;
/// The lines whose ingredient is known, in the meal's order.
 final  List<RecipeIngredient> _lines;
/// The lines whose ingredient is known, in the meal's order.
@override List<RecipeIngredient> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

/// For one serving.
@override final  Nutrition perServing;
/// For all the servings together.
@override final  Nutrition total;
/// True when one of [lines] has a similar food's numbers, or a photo
/// gave the amounts, so the numbers are shown with ≈.
@override final  bool isApproximate;
/// The tints of the heaviest ingredients first, for the place of the
/// photo, as ARGB.
 final  List<int> _colors;
/// The tints of the heaviest ingredients first, for the place of the
/// photo, as ARGB.
@override List<int> get colors {
  if (_colors is EqualUnmodifiableListView) return _colors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_colors);
}

/// The heaviest ingredient's icon, or null for an empty meal.
@override final  IngredientIcon? icon;

/// Create a copy of OwnMealSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OwnMealSummaryCopyWith<_OwnMealSummary> get copyWith => __$OwnMealSummaryCopyWithImpl<_OwnMealSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OwnMealSummary&&(identical(other.meal, meal) || other.meal == meal)&&const DeepCollectionEquality().equals(other.lines, _lines)&&(identical(other.perServing, perServing) || other.perServing == perServing)&&(identical(other.total, total) || other.total == total)&&(identical(other.isApproximate, isApproximate) || other.isApproximate == isApproximate)&&const DeepCollectionEquality().equals(other.colors, _colors)&&(identical(other.icon, icon) || other.icon == icon));
}


@override
int get hashCode {
    return Object.hash(runtimeType,meal,const DeepCollectionEquality().hash(_lines),perServing,total,isApproximate,const DeepCollectionEquality().hash(_colors),icon);
}

@override
String toString() {
    return 'OwnMealSummary(meal: $meal, lines: $lines, perServing: $perServing, total: $total, isApproximate: $isApproximate, colors: $colors, icon: $icon)';
}


}

/// @nodoc
abstract mixin class _$OwnMealSummaryCopyWith<$Res> implements $OwnMealSummaryCopyWith<$Res> {
  factory _$OwnMealSummaryCopyWith(_OwnMealSummary value, $Res Function(_OwnMealSummary) _then) = __$OwnMealSummaryCopyWithImpl;
@override @useResult
$Res call({
 OwnMeal meal, List<RecipeIngredient> lines, Nutrition perServing, Nutrition total, bool isApproximate, List<int> colors, IngredientIcon? icon
});


@override $OwnMealCopyWith<$Res> get meal;@override $NutritionCopyWith<$Res> get perServing;@override $NutritionCopyWith<$Res> get total;

}
/// @nodoc
class __$OwnMealSummaryCopyWithImpl<$Res>
    implements _$OwnMealSummaryCopyWith<$Res> {
  __$OwnMealSummaryCopyWithImpl(this._self, this._then);

  final _OwnMealSummary _self;
  final $Res Function(_OwnMealSummary) _then;

/// Create a copy of OwnMealSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? meal = null,Object? lines = null,Object? perServing = null,Object? total = null,Object? isApproximate = null,Object? colors = null,Object? icon = freezed,}) {
  return _then(_OwnMealSummary(
meal: null == meal ? _self.meal : meal // ignore: cast_nullable_to_non_nullable
as OwnMeal,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<RecipeIngredient>,perServing: null == perServing ? _self.perServing : perServing // ignore: cast_nullable_to_non_nullable
as Nutrition,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Nutrition,isApproximate: null == isApproximate ? _self.isApproximate : isApproximate // ignore: cast_nullable_to_non_nullable
as bool,colors: null == colors ? _self._colors : colors // ignore: cast_nullable_to_non_nullable
as List<int>,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as IngredientIcon?,
  ));
}

/// Create a copy of OwnMealSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OwnMealCopyWith<$Res> get meal {
  
  return $OwnMealCopyWith<$Res>(_self.meal, (value) {
    return _then(_self.copyWith(meal: value));
  });
}/// Create a copy of OwnMealSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionCopyWith<$Res> get perServing {
  
  return $NutritionCopyWith<$Res>(_self.perServing, (value) {
    return _then(_self.copyWith(perServing: value));
  });
}/// Create a copy of OwnMealSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionCopyWith<$Res> get total {
  
  return $NutritionCopyWith<$Res>(_self.total, (value) {
    return _then(_self.copyWith(total: value));
  });
}
}

// dart format on
