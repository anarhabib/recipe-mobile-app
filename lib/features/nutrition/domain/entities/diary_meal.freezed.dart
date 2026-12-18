// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'diary_meal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DiaryMeal {

 MealLog get log; Recipe get recipe;/// For the servings that were eaten, not per serving.
 Nutrition get nutrition;
/// Create a copy of DiaryMeal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiaryMealCopyWith<DiaryMeal> get copyWith => _$DiaryMealCopyWithImpl<DiaryMeal>(this as DiaryMeal, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DiaryMeal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiaryMeal&&(identical(other.log, _this.log) || other.log == _this.log)&&(identical(other.recipe, _this.recipe) || other.recipe == _this.recipe)&&(identical(other.nutrition, _this.nutrition) || other.nutrition == _this.nutrition));
}


@override
int get hashCode {
  final _this = this as DiaryMeal;
  return Object.hash(runtimeType,_this.log,_this.recipe,_this.nutrition);
}

@override
String toString() {
  final _this = this as DiaryMeal;
  return 'DiaryMeal(log: ${_this.log}, recipe: ${_this.recipe}, nutrition: ${_this.nutrition})';
}


}

/// @nodoc
abstract mixin class $DiaryMealCopyWith<$Res>  {
  factory $DiaryMealCopyWith(DiaryMeal value, $Res Function(DiaryMeal) _then) = _$DiaryMealCopyWithImpl;
@useResult
$Res call({
 MealLog log, Recipe recipe, Nutrition nutrition
});


$MealLogCopyWith<$Res> get log;$RecipeCopyWith<$Res> get recipe;$NutritionCopyWith<$Res> get nutrition;

}
/// @nodoc
class _$DiaryMealCopyWithImpl<$Res>
    implements $DiaryMealCopyWith<$Res> {
  _$DiaryMealCopyWithImpl(this._self, this._then);

  final DiaryMeal _self;
  final $Res Function(DiaryMeal) _then;

/// Create a copy of DiaryMeal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? log = null,Object? recipe = null,Object? nutrition = null,}) {
  return _then(DiaryMeal(
log: null == log ? _self.log : log // ignore: cast_nullable_to_non_nullable
as MealLog,recipe: null == recipe ? _self.recipe : recipe // ignore: cast_nullable_to_non_nullable
as Recipe,nutrition: null == nutrition ? _self.nutrition : nutrition // ignore: cast_nullable_to_non_nullable
as Nutrition,
  ));
}
/// Create a copy of DiaryMeal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MealLogCopyWith<$Res> get log {
  
  return $MealLogCopyWith<$Res>(_self.log, (value) {
    return _then(_self.copyWith(log: value));
  });
}/// Create a copy of DiaryMeal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeCopyWith<$Res> get recipe {
  
  return $RecipeCopyWith<$Res>(_self.recipe, (value) {
    return _then(_self.copyWith(recipe: value));
  });
}/// Create a copy of DiaryMeal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionCopyWith<$Res> get nutrition {
  
  return $NutritionCopyWith<$Res>(_self.nutrition, (value) {
    return _then(_self.copyWith(nutrition: value));
  });
}
}


/// Adds pattern-matching-related methods to [DiaryMeal].
extension DiaryMealPatterns on DiaryMeal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiaryMeal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiaryMeal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiaryMeal value)  $default,){
final _that = this;
switch (_that) {
case _DiaryMeal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiaryMeal value)?  $default,){
final _that = this;
switch (_that) {
case _DiaryMeal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MealLog log,  Recipe recipe,  Nutrition nutrition)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiaryMeal() when $default != null:
return $default(_that.log,_that.recipe,_that.nutrition);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MealLog log,  Recipe recipe,  Nutrition nutrition)  $default,) {final _that = this;
switch (_that) {
case _DiaryMeal():
return $default(_that.log,_that.recipe,_that.nutrition);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MealLog log,  Recipe recipe,  Nutrition nutrition)?  $default,) {final _that = this;
switch (_that) {
case _DiaryMeal() when $default != null:
return $default(_that.log,_that.recipe,_that.nutrition);case _:
  return null;

}
}

}

/// @nodoc


class _DiaryMeal implements DiaryMeal {
  const _DiaryMeal({required this.log, required this.recipe, required this.nutrition});
  

@override final  MealLog log;
@override final  Recipe recipe;
/// For the servings that were eaten, not per serving.
@override final  Nutrition nutrition;

/// Create a copy of DiaryMeal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiaryMealCopyWith<_DiaryMeal> get copyWith => __$DiaryMealCopyWithImpl<_DiaryMeal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiaryMeal&&(identical(other.log, log) || other.log == log)&&(identical(other.recipe, recipe) || other.recipe == recipe)&&(identical(other.nutrition, nutrition) || other.nutrition == nutrition));
}


@override
int get hashCode {
    return Object.hash(runtimeType,log,recipe,nutrition);
}

@override
String toString() {
    return 'DiaryMeal(log: $log, recipe: $recipe, nutrition: $nutrition)';
}


}

/// @nodoc
abstract mixin class _$DiaryMealCopyWith<$Res> implements $DiaryMealCopyWith<$Res> {
  factory _$DiaryMealCopyWith(_DiaryMeal value, $Res Function(_DiaryMeal) _then) = __$DiaryMealCopyWithImpl;
@override @useResult
$Res call({
 MealLog log, Recipe recipe, Nutrition nutrition
});


@override $MealLogCopyWith<$Res> get log;@override $RecipeCopyWith<$Res> get recipe;@override $NutritionCopyWith<$Res> get nutrition;

}
/// @nodoc
class __$DiaryMealCopyWithImpl<$Res>
    implements _$DiaryMealCopyWith<$Res> {
  __$DiaryMealCopyWithImpl(this._self, this._then);

  final _DiaryMeal _self;
  final $Res Function(_DiaryMeal) _then;

/// Create a copy of DiaryMeal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? log = null,Object? recipe = null,Object? nutrition = null,}) {
  return _then(_DiaryMeal(
log: null == log ? _self.log : log // ignore: cast_nullable_to_non_nullable
as MealLog,recipe: null == recipe ? _self.recipe : recipe // ignore: cast_nullable_to_non_nullable
as Recipe,nutrition: null == nutrition ? _self.nutrition : nutrition // ignore: cast_nullable_to_non_nullable
as Nutrition,
  ));
}

/// Create a copy of DiaryMeal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MealLogCopyWith<$Res> get log {
  
  return $MealLogCopyWith<$Res>(_self.log, (value) {
    return _then(_self.copyWith(log: value));
  });
}/// Create a copy of DiaryMeal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeCopyWith<$Res> get recipe {
  
  return $RecipeCopyWith<$Res>(_self.recipe, (value) {
    return _then(_self.copyWith(recipe: value));
  });
}/// Create a copy of DiaryMeal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionCopyWith<$Res> get nutrition {
  
  return $NutritionCopyWith<$Res>(_self.nutrition, (value) {
    return _then(_self.copyWith(nutrition: value));
  });
}
}

// dart format on
