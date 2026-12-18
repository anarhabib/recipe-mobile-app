// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recipe_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecipeDetailState {

 Recipe get recipe; Kitchen get kitchen; int get servings;/// Ingredient ids ticked as "at home".
 Set<String> get haveIds;/// Ingredient ids the user keeps in the pantry, for every recipe.
 Set<String> get pantryIds; bool get inBasket;/// Whether the dish was logged since this screen opened.
 bool get inDiary;/// Whether the last servings change went up, so numbers swap upward.
 bool get servingsRose;
/// Create a copy of RecipeDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeDetailStateCopyWith<RecipeDetailState> get copyWith => _$RecipeDetailStateCopyWithImpl<RecipeDetailState>(this as RecipeDetailState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RecipeDetailState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeDetailState&&(identical(other.recipe, _this.recipe) || other.recipe == _this.recipe)&&(identical(other.kitchen, _this.kitchen) || other.kitchen == _this.kitchen)&&(identical(other.servings, _this.servings) || other.servings == _this.servings)&&const DeepCollectionEquality().equals(other.haveIds, _this.haveIds)&&const DeepCollectionEquality().equals(other.pantryIds, _this.pantryIds)&&(identical(other.inBasket, _this.inBasket) || other.inBasket == _this.inBasket)&&(identical(other.inDiary, _this.inDiary) || other.inDiary == _this.inDiary)&&(identical(other.servingsRose, _this.servingsRose) || other.servingsRose == _this.servingsRose));
}


@override
int get hashCode {
  final _this = this as RecipeDetailState;
  return Object.hash(runtimeType,_this.recipe,_this.kitchen,_this.servings,const DeepCollectionEquality().hash(_this.haveIds),const DeepCollectionEquality().hash(_this.pantryIds),_this.inBasket,_this.inDiary,_this.servingsRose);
}

@override
String toString() {
  final _this = this as RecipeDetailState;
  return 'RecipeDetailState(recipe: ${_this.recipe}, kitchen: ${_this.kitchen}, servings: ${_this.servings}, haveIds: ${_this.haveIds}, pantryIds: ${_this.pantryIds}, inBasket: ${_this.inBasket}, inDiary: ${_this.inDiary}, servingsRose: ${_this.servingsRose})';
}


}

/// @nodoc
abstract mixin class $RecipeDetailStateCopyWith<$Res>  {
  factory $RecipeDetailStateCopyWith(RecipeDetailState value, $Res Function(RecipeDetailState) _then) = _$RecipeDetailStateCopyWithImpl;
@useResult
$Res call({
 Recipe recipe, Kitchen kitchen, int servings, Set<String> haveIds, Set<String> pantryIds, bool inBasket, bool inDiary, bool servingsRose
});


$RecipeCopyWith<$Res> get recipe;$KitchenCopyWith<$Res> get kitchen;

}
/// @nodoc
class _$RecipeDetailStateCopyWithImpl<$Res>
    implements $RecipeDetailStateCopyWith<$Res> {
  _$RecipeDetailStateCopyWithImpl(this._self, this._then);

  final RecipeDetailState _self;
  final $Res Function(RecipeDetailState) _then;

/// Create a copy of RecipeDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? recipe = null,Object? kitchen = null,Object? servings = null,Object? haveIds = null,Object? pantryIds = null,Object? inBasket = null,Object? inDiary = null,Object? servingsRose = null,}) {
  return _then(RecipeDetailState(
recipe: null == recipe ? _self.recipe : recipe // ignore: cast_nullable_to_non_nullable
as Recipe,kitchen: null == kitchen ? _self.kitchen : kitchen // ignore: cast_nullable_to_non_nullable
as Kitchen,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,haveIds: null == haveIds ? _self.haveIds : haveIds // ignore: cast_nullable_to_non_nullable
as Set<String>,pantryIds: null == pantryIds ? _self.pantryIds : pantryIds // ignore: cast_nullable_to_non_nullable
as Set<String>,inBasket: null == inBasket ? _self.inBasket : inBasket // ignore: cast_nullable_to_non_nullable
as bool,inDiary: null == inDiary ? _self.inDiary : inDiary // ignore: cast_nullable_to_non_nullable
as bool,servingsRose: null == servingsRose ? _self.servingsRose : servingsRose // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of RecipeDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeCopyWith<$Res> get recipe {
  
  return $RecipeCopyWith<$Res>(_self.recipe, (value) {
    return _then(_self.copyWith(recipe: value));
  });
}/// Create a copy of RecipeDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$KitchenCopyWith<$Res> get kitchen {
  
  return $KitchenCopyWith<$Res>(_self.kitchen, (value) {
    return _then(_self.copyWith(kitchen: value));
  });
}
}


/// Adds pattern-matching-related methods to [RecipeDetailState].
extension RecipeDetailStatePatterns on RecipeDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeDetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeDetailState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeDetailState value)  $default,){
final _that = this;
switch (_that) {
case _RecipeDetailState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeDetailState value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeDetailState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Recipe recipe,  Kitchen kitchen,  int servings,  Set<String> haveIds,  Set<String> pantryIds,  bool inBasket,  bool inDiary,  bool servingsRose)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeDetailState() when $default != null:
return $default(_that.recipe,_that.kitchen,_that.servings,_that.haveIds,_that.pantryIds,_that.inBasket,_that.inDiary,_that.servingsRose);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Recipe recipe,  Kitchen kitchen,  int servings,  Set<String> haveIds,  Set<String> pantryIds,  bool inBasket,  bool inDiary,  bool servingsRose)  $default,) {final _that = this;
switch (_that) {
case _RecipeDetailState():
return $default(_that.recipe,_that.kitchen,_that.servings,_that.haveIds,_that.pantryIds,_that.inBasket,_that.inDiary,_that.servingsRose);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Recipe recipe,  Kitchen kitchen,  int servings,  Set<String> haveIds,  Set<String> pantryIds,  bool inBasket,  bool inDiary,  bool servingsRose)?  $default,) {final _that = this;
switch (_that) {
case _RecipeDetailState() when $default != null:
return $default(_that.recipe,_that.kitchen,_that.servings,_that.haveIds,_that.pantryIds,_that.inBasket,_that.inDiary,_that.servingsRose);case _:
  return null;

}
}

}

/// @nodoc


class _RecipeDetailState extends RecipeDetailState {
  const _RecipeDetailState({required this.recipe, required this.kitchen, required this.servings,  Set<String> haveIds = const <String>{},  Set<String> pantryIds = const <String>{}, this.inBasket = false, this.inDiary = false, this.servingsRose = true}): _haveIds = haveIds,_pantryIds = pantryIds,super._();
  

@override final  Recipe recipe;
@override final  Kitchen kitchen;
@override final  int servings;
/// Ingredient ids ticked as "at home".
 final  Set<String> _haveIds;
/// Ingredient ids ticked as "at home".
@override@JsonKey() Set<String> get haveIds {
  if (_haveIds is EqualUnmodifiableSetView) return _haveIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_haveIds);
}

/// Ingredient ids the user keeps in the pantry, for every recipe.
 final  Set<String> _pantryIds;
/// Ingredient ids the user keeps in the pantry, for every recipe.
@override@JsonKey() Set<String> get pantryIds {
  if (_pantryIds is EqualUnmodifiableSetView) return _pantryIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pantryIds);
}

@override@JsonKey() final  bool inBasket;
/// Whether the dish was logged since this screen opened.
@override@JsonKey() final  bool inDiary;
/// Whether the last servings change went up, so numbers swap upward.
@override@JsonKey() final  bool servingsRose;

/// Create a copy of RecipeDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeDetailStateCopyWith<_RecipeDetailState> get copyWith => __$RecipeDetailStateCopyWithImpl<_RecipeDetailState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeDetailState&&(identical(other.recipe, recipe) || other.recipe == recipe)&&(identical(other.kitchen, kitchen) || other.kitchen == kitchen)&&(identical(other.servings, servings) || other.servings == servings)&&const DeepCollectionEquality().equals(other.haveIds, _haveIds)&&const DeepCollectionEquality().equals(other.pantryIds, _pantryIds)&&(identical(other.inBasket, inBasket) || other.inBasket == inBasket)&&(identical(other.inDiary, inDiary) || other.inDiary == inDiary)&&(identical(other.servingsRose, servingsRose) || other.servingsRose == servingsRose));
}


@override
int get hashCode {
    return Object.hash(runtimeType,recipe,kitchen,servings,const DeepCollectionEquality().hash(_haveIds),const DeepCollectionEquality().hash(_pantryIds),inBasket,inDiary,servingsRose);
}

@override
String toString() {
    return 'RecipeDetailState(recipe: $recipe, kitchen: $kitchen, servings: $servings, haveIds: $haveIds, pantryIds: $pantryIds, inBasket: $inBasket, inDiary: $inDiary, servingsRose: $servingsRose)';
}


}

/// @nodoc
abstract mixin class _$RecipeDetailStateCopyWith<$Res> implements $RecipeDetailStateCopyWith<$Res> {
  factory _$RecipeDetailStateCopyWith(_RecipeDetailState value, $Res Function(_RecipeDetailState) _then) = __$RecipeDetailStateCopyWithImpl;
@override @useResult
$Res call({
 Recipe recipe, Kitchen kitchen, int servings, Set<String> haveIds, Set<String> pantryIds, bool inBasket, bool inDiary, bool servingsRose
});


@override $RecipeCopyWith<$Res> get recipe;@override $KitchenCopyWith<$Res> get kitchen;

}
/// @nodoc
class __$RecipeDetailStateCopyWithImpl<$Res>
    implements _$RecipeDetailStateCopyWith<$Res> {
  __$RecipeDetailStateCopyWithImpl(this._self, this._then);

  final _RecipeDetailState _self;
  final $Res Function(_RecipeDetailState) _then;

/// Create a copy of RecipeDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? recipe = null,Object? kitchen = null,Object? servings = null,Object? haveIds = null,Object? pantryIds = null,Object? inBasket = null,Object? inDiary = null,Object? servingsRose = null,}) {
  return _then(_RecipeDetailState(
recipe: null == recipe ? _self.recipe : recipe // ignore: cast_nullable_to_non_nullable
as Recipe,kitchen: null == kitchen ? _self.kitchen : kitchen // ignore: cast_nullable_to_non_nullable
as Kitchen,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,haveIds: null == haveIds ? _self._haveIds : haveIds // ignore: cast_nullable_to_non_nullable
as Set<String>,pantryIds: null == pantryIds ? _self._pantryIds : pantryIds // ignore: cast_nullable_to_non_nullable
as Set<String>,inBasket: null == inBasket ? _self.inBasket : inBasket // ignore: cast_nullable_to_non_nullable
as bool,inDiary: null == inDiary ? _self.inDiary : inDiary // ignore: cast_nullable_to_non_nullable
as bool,servingsRose: null == servingsRose ? _self.servingsRose : servingsRose // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of RecipeDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeCopyWith<$Res> get recipe {
  
  return $RecipeCopyWith<$Res>(_self.recipe, (value) {
    return _then(_self.copyWith(recipe: value));
  });
}/// Create a copy of RecipeDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$KitchenCopyWith<$Res> get kitchen {
  
  return $KitchenCopyWith<$Res>(_self.kitchen, (value) {
    return _then(_self.copyWith(kitchen: value));
  });
}
}

// dart format on
