// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plate_answer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlateAnswer {

/// The dish of ours that it looks like, or null.
 Recipe? get recipe;/// How much of [recipe] is on the plate, in servings.
 double get portion;/// The plate as a meal of ingredients, for when it isn't [recipe]. Not
/// saved yet.
 OwnMeal get meal;/// Foods on the plate that [meal] leaves out, because we don't have them.
 List<String> get missing;
/// Create a copy of PlateAnswer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlateAnswerCopyWith<PlateAnswer> get copyWith => _$PlateAnswerCopyWithImpl<PlateAnswer>(this as PlateAnswer, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PlateAnswer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlateAnswer&&(identical(other.recipe, _this.recipe) || other.recipe == _this.recipe)&&(identical(other.portion, _this.portion) || other.portion == _this.portion)&&(identical(other.meal, _this.meal) || other.meal == _this.meal)&&const DeepCollectionEquality().equals(other.missing, _this.missing));
}


@override
int get hashCode {
  final _this = this as PlateAnswer;
  return Object.hash(runtimeType,_this.recipe,_this.portion,_this.meal,const DeepCollectionEquality().hash(_this.missing));
}

@override
String toString() {
  final _this = this as PlateAnswer;
  return 'PlateAnswer(recipe: ${_this.recipe}, portion: ${_this.portion}, meal: ${_this.meal}, missing: ${_this.missing})';
}


}

/// @nodoc
abstract mixin class $PlateAnswerCopyWith<$Res>  {
  factory $PlateAnswerCopyWith(PlateAnswer value, $Res Function(PlateAnswer) _then) = _$PlateAnswerCopyWithImpl;
@useResult
$Res call({
 Recipe? recipe, double portion, OwnMeal meal, List<String> missing
});


$RecipeCopyWith<$Res>? get recipe;$OwnMealCopyWith<$Res> get meal;

}
/// @nodoc
class _$PlateAnswerCopyWithImpl<$Res>
    implements $PlateAnswerCopyWith<$Res> {
  _$PlateAnswerCopyWithImpl(this._self, this._then);

  final PlateAnswer _self;
  final $Res Function(PlateAnswer) _then;

/// Create a copy of PlateAnswer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? recipe = freezed,Object? portion = null,Object? meal = null,Object? missing = null,}) {
  return _then(PlateAnswer(
recipe: freezed == recipe ? _self.recipe : recipe // ignore: cast_nullable_to_non_nullable
as Recipe?,portion: null == portion ? _self.portion : portion // ignore: cast_nullable_to_non_nullable
as double,meal: null == meal ? _self.meal : meal // ignore: cast_nullable_to_non_nullable
as OwnMeal,missing: null == missing ? _self.missing : missing // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of PlateAnswer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeCopyWith<$Res>? get recipe {
    if (_self.recipe == null) {
    return null;
  }

  return $RecipeCopyWith<$Res>(_self.recipe!, (value) {
    return _then(_self.copyWith(recipe: value));
  });
}/// Create a copy of PlateAnswer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OwnMealCopyWith<$Res> get meal {
  
  return $OwnMealCopyWith<$Res>(_self.meal, (value) {
    return _then(_self.copyWith(meal: value));
  });
}
}


/// Adds pattern-matching-related methods to [PlateAnswer].
extension PlateAnswerPatterns on PlateAnswer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlateAnswer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlateAnswer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlateAnswer value)  $default,){
final _that = this;
switch (_that) {
case _PlateAnswer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlateAnswer value)?  $default,){
final _that = this;
switch (_that) {
case _PlateAnswer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Recipe? recipe,  double portion,  OwnMeal meal,  List<String> missing)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlateAnswer() when $default != null:
return $default(_that.recipe,_that.portion,_that.meal,_that.missing);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Recipe? recipe,  double portion,  OwnMeal meal,  List<String> missing)  $default,) {final _that = this;
switch (_that) {
case _PlateAnswer():
return $default(_that.recipe,_that.portion,_that.meal,_that.missing);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Recipe? recipe,  double portion,  OwnMeal meal,  List<String> missing)?  $default,) {final _that = this;
switch (_that) {
case _PlateAnswer() when $default != null:
return $default(_that.recipe,_that.portion,_that.meal,_that.missing);case _:
  return null;

}
}

}

/// @nodoc


class _PlateAnswer implements PlateAnswer {
  const _PlateAnswer({required this.recipe, required this.portion, required this.meal,  List<String> missing = const <String>[]}): _missing = missing;
  

/// The dish of ours that it looks like, or null.
@override final  Recipe? recipe;
/// How much of [recipe] is on the plate, in servings.
@override final  double portion;
/// The plate as a meal of ingredients, for when it isn't [recipe]. Not
/// saved yet.
@override final  OwnMeal meal;
/// Foods on the plate that [meal] leaves out, because we don't have them.
 final  List<String> _missing;
/// Foods on the plate that [meal] leaves out, because we don't have them.
@override@JsonKey() List<String> get missing {
  if (_missing is EqualUnmodifiableListView) return _missing;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_missing);
}


/// Create a copy of PlateAnswer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlateAnswerCopyWith<_PlateAnswer> get copyWith => __$PlateAnswerCopyWithImpl<_PlateAnswer>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlateAnswer&&(identical(other.recipe, recipe) || other.recipe == recipe)&&(identical(other.portion, portion) || other.portion == portion)&&(identical(other.meal, meal) || other.meal == meal)&&const DeepCollectionEquality().equals(other.missing, _missing));
}


@override
int get hashCode {
    return Object.hash(runtimeType,recipe,portion,meal,const DeepCollectionEquality().hash(_missing));
}

@override
String toString() {
    return 'PlateAnswer(recipe: $recipe, portion: $portion, meal: $meal, missing: $missing)';
}


}

/// @nodoc
abstract mixin class _$PlateAnswerCopyWith<$Res> implements $PlateAnswerCopyWith<$Res> {
  factory _$PlateAnswerCopyWith(_PlateAnswer value, $Res Function(_PlateAnswer) _then) = __$PlateAnswerCopyWithImpl;
@override @useResult
$Res call({
 Recipe? recipe, double portion, OwnMeal meal, List<String> missing
});


@override $RecipeCopyWith<$Res>? get recipe;@override $OwnMealCopyWith<$Res> get meal;

}
/// @nodoc
class __$PlateAnswerCopyWithImpl<$Res>
    implements _$PlateAnswerCopyWith<$Res> {
  __$PlateAnswerCopyWithImpl(this._self, this._then);

  final _PlateAnswer _self;
  final $Res Function(_PlateAnswer) _then;

/// Create a copy of PlateAnswer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? recipe = freezed,Object? portion = null,Object? meal = null,Object? missing = null,}) {
  return _then(_PlateAnswer(
recipe: freezed == recipe ? _self.recipe : recipe // ignore: cast_nullable_to_non_nullable
as Recipe?,portion: null == portion ? _self.portion : portion // ignore: cast_nullable_to_non_nullable
as double,meal: null == meal ? _self.meal : meal // ignore: cast_nullable_to_non_nullable
as OwnMeal,missing: null == missing ? _self._missing : missing // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of PlateAnswer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeCopyWith<$Res>? get recipe {
    if (_self.recipe == null) {
    return null;
  }

  return $RecipeCopyWith<$Res>(_self.recipe!, (value) {
    return _then(_self.copyWith(recipe: value));
  });
}/// Create a copy of PlateAnswer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OwnMealCopyWith<$Res> get meal {
  
  return $OwnMealCopyWith<$Res>(_self.meal, (value) {
    return _then(_self.copyWith(meal: value));
  });
}
}

// dart format on
