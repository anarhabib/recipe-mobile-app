// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'diary_dish.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DiaryDish {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DiaryDish);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DiaryDish()';
}


}

/// @nodoc
class $DiaryDishCopyWith<$Res>  {
$DiaryDishCopyWith(DiaryDish _, $Res Function(DiaryDish) __);
}


/// Adds pattern-matching-related methods to [DiaryDish].
extension DiaryDishPatterns on DiaryDish {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RecipeDiaryDish value)?  recipe,TResult Function( OwnDiaryDish value)?  own,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RecipeDiaryDish() when recipe != null:
return recipe(_that);case OwnDiaryDish() when own != null:
return own(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RecipeDiaryDish value)  recipe,required TResult Function( OwnDiaryDish value)  own,}){
final _that = this;
switch (_that) {
case RecipeDiaryDish():
return recipe(_that);case OwnDiaryDish():
return own(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RecipeDiaryDish value)?  recipe,TResult? Function( OwnDiaryDish value)?  own,}){
final _that = this;
switch (_that) {
case RecipeDiaryDish() when recipe != null:
return recipe(_that);case OwnDiaryDish() when own != null:
return own(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Recipe recipe)?  recipe,TResult Function( OwnMealSummary summary)?  own,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RecipeDiaryDish() when recipe != null:
return recipe(_that.recipe);case OwnDiaryDish() when own != null:
return own(_that.summary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Recipe recipe)  recipe,required TResult Function( OwnMealSummary summary)  own,}) {final _that = this;
switch (_that) {
case RecipeDiaryDish():
return recipe(_that.recipe);case OwnDiaryDish():
return own(_that.summary);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Recipe recipe)?  recipe,TResult? Function( OwnMealSummary summary)?  own,}) {final _that = this;
switch (_that) {
case RecipeDiaryDish() when recipe != null:
return recipe(_that.recipe);case OwnDiaryDish() when own != null:
return own(_that.summary);case _:
  return null;

}
}

}

/// @nodoc


class RecipeDiaryDish implements DiaryDish {
  const RecipeDiaryDish(this.recipe);
  

 final  Recipe recipe;

/// Create a copy of DiaryDish
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeDiaryDishCopyWith<RecipeDiaryDish> get copyWith => _$RecipeDiaryDishCopyWithImpl<RecipeDiaryDish>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeDiaryDish&&(identical(other.recipe, recipe) || other.recipe == recipe));
}


@override
int get hashCode {
    return Object.hash(runtimeType,recipe);
}

@override
String toString() {
    return 'DiaryDish.recipe(recipe: $recipe)';
}


}

/// @nodoc
abstract mixin class $RecipeDiaryDishCopyWith<$Res> implements $DiaryDishCopyWith<$Res> {
  factory $RecipeDiaryDishCopyWith(RecipeDiaryDish value, $Res Function(RecipeDiaryDish) _then) = _$RecipeDiaryDishCopyWithImpl;
@useResult
$Res call({
 Recipe recipe
});


$RecipeCopyWith<$Res> get recipe;

}
/// @nodoc
class _$RecipeDiaryDishCopyWithImpl<$Res>
    implements $RecipeDiaryDishCopyWith<$Res> {
  _$RecipeDiaryDishCopyWithImpl(this._self, this._then);

  final RecipeDiaryDish _self;
  final $Res Function(RecipeDiaryDish) _then;

/// Create a copy of DiaryDish
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? recipe = null,}) {
  return _then(RecipeDiaryDish(
null == recipe ? _self.recipe : recipe // ignore: cast_nullable_to_non_nullable
as Recipe,
  ));
}

/// Create a copy of DiaryDish
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeCopyWith<$Res> get recipe {
  
  return $RecipeCopyWith<$Res>(_self.recipe, (value) {
    return _then(_self.copyWith(recipe: value));
  });
}
}

/// @nodoc


class OwnDiaryDish implements DiaryDish {
  const OwnDiaryDish(this.summary);
  

 final  OwnMealSummary summary;

/// Create a copy of DiaryDish
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OwnDiaryDishCopyWith<OwnDiaryDish> get copyWith => _$OwnDiaryDishCopyWithImpl<OwnDiaryDish>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OwnDiaryDish&&(identical(other.summary, summary) || other.summary == summary));
}


@override
int get hashCode {
    return Object.hash(runtimeType,summary);
}

@override
String toString() {
    return 'DiaryDish.own(summary: $summary)';
}


}

/// @nodoc
abstract mixin class $OwnDiaryDishCopyWith<$Res> implements $DiaryDishCopyWith<$Res> {
  factory $OwnDiaryDishCopyWith(OwnDiaryDish value, $Res Function(OwnDiaryDish) _then) = _$OwnDiaryDishCopyWithImpl;
@useResult
$Res call({
 OwnMealSummary summary
});


$OwnMealSummaryCopyWith<$Res> get summary;

}
/// @nodoc
class _$OwnDiaryDishCopyWithImpl<$Res>
    implements $OwnDiaryDishCopyWith<$Res> {
  _$OwnDiaryDishCopyWithImpl(this._self, this._then);

  final OwnDiaryDish _self;
  final $Res Function(OwnDiaryDish) _then;

/// Create a copy of DiaryDish
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? summary = null,}) {
  return _then(OwnDiaryDish(
null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as OwnMealSummary,
  ));
}

/// Create a copy of DiaryDish
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OwnMealSummaryCopyWith<$Res> get summary {
  
  return $OwnMealSummaryCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}

// dart format on
