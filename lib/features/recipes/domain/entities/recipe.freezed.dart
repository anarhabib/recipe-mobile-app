// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recipe.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Recipe {

 String get id; String get kitchenId;/// The kinds of dish it is, such as a bowl. Fit is not stored here.
 Set<RecipeCategory> get categories; LocalizedText get title; int get timeMinutes; Difficulty get difficulty;/// How many people the ingredient amounts feed.
 int get servings; Set<Diet> get diets;/// The colors of the drawn plate, as ARGB (`0xFFRRGGBB`).
 List<int> get plateColors; List<RecipeIngredient> get ingredients;/// In cooking order. Empty until it is cooked: the steps are loaded with
/// `RecipeRepository.recipeSteps`.
 List<RecipeStep> get steps;/// The photo's file name, such as `shah-plov.jpg?v=2`. The version grows
/// when the photo is replaced, so the app loads the new one at once.
 String? get image;/// True for a recipe that was published without a photo, which gets our
/// own drawing. Not for a user's own recipe.
 bool get hasNoPhoto;/// Null for the recipes that came with the app.
 RecipeCredit? get credit;/// Who the dish comes from. Null for our own recipes.
 RecipeSource? get source;
/// Create a copy of Recipe
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeCopyWith<Recipe> get copyWith => _$RecipeCopyWithImpl<Recipe>(this as Recipe, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Recipe;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Recipe&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kitchenId, _this.kitchenId) || other.kitchenId == _this.kitchenId)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.timeMinutes, _this.timeMinutes) || other.timeMinutes == _this.timeMinutes)&&(identical(other.difficulty, _this.difficulty) || other.difficulty == _this.difficulty)&&(identical(other.servings, _this.servings) || other.servings == _this.servings)&&const DeepCollectionEquality().equals(other.diets, _this.diets)&&const DeepCollectionEquality().equals(other.plateColors, _this.plateColors)&&const DeepCollectionEquality().equals(other.ingredients, _this.ingredients)&&const DeepCollectionEquality().equals(other.steps, _this.steps)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.hasNoPhoto, _this.hasNoPhoto) || other.hasNoPhoto == _this.hasNoPhoto)&&(identical(other.credit, _this.credit) || other.credit == _this.credit)&&(identical(other.source, _this.source) || other.source == _this.source));
}


@override
int get hashCode {
  final _this = this as Recipe;
  return Object.hash(runtimeType,_this.id,_this.kitchenId,const DeepCollectionEquality().hash(_this.categories),_this.title,_this.timeMinutes,_this.difficulty,_this.servings,const DeepCollectionEquality().hash(_this.diets),const DeepCollectionEquality().hash(_this.plateColors),const DeepCollectionEquality().hash(_this.ingredients),const DeepCollectionEquality().hash(_this.steps),_this.image,_this.hasNoPhoto,_this.credit,_this.source);
}

@override
String toString() {
  final _this = this as Recipe;
  return 'Recipe(id: ${_this.id}, kitchenId: ${_this.kitchenId}, categories: ${_this.categories}, title: ${_this.title}, timeMinutes: ${_this.timeMinutes}, difficulty: ${_this.difficulty}, servings: ${_this.servings}, diets: ${_this.diets}, plateColors: ${_this.plateColors}, ingredients: ${_this.ingredients}, steps: ${_this.steps}, image: ${_this.image}, hasNoPhoto: ${_this.hasNoPhoto}, credit: ${_this.credit}, source: ${_this.source})';
}


}

/// @nodoc
abstract mixin class $RecipeCopyWith<$Res>  {
  factory $RecipeCopyWith(Recipe value, $Res Function(Recipe) _then) = _$RecipeCopyWithImpl;
@useResult
$Res call({
 String id, String kitchenId, Set<RecipeCategory> categories, LocalizedText title, int timeMinutes, Difficulty difficulty, int servings, Set<Diet> diets, List<int> plateColors, List<RecipeIngredient> ingredients, List<RecipeStep> steps, String? image, bool hasNoPhoto, RecipeCredit? credit, RecipeSource? source
});


$LocalizedTextCopyWith<$Res> get title;$RecipeCreditCopyWith<$Res>? get credit;$RecipeSourceCopyWith<$Res>? get source;

}
/// @nodoc
class _$RecipeCopyWithImpl<$Res>
    implements $RecipeCopyWith<$Res> {
  _$RecipeCopyWithImpl(this._self, this._then);

  final Recipe _self;
  final $Res Function(Recipe) _then;

/// Create a copy of Recipe
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kitchenId = null,Object? categories = null,Object? title = null,Object? timeMinutes = null,Object? difficulty = null,Object? servings = null,Object? diets = null,Object? plateColors = null,Object? ingredients = null,Object? steps = null,Object? image = freezed,Object? hasNoPhoto = null,Object? credit = freezed,Object? source = freezed,}) {
  return _then(Recipe(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kitchenId: null == kitchenId ? _self.kitchenId : kitchenId // ignore: cast_nullable_to_non_nullable
as String,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as Set<RecipeCategory>,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedText,timeMinutes: null == timeMinutes ? _self.timeMinutes : timeMinutes // ignore: cast_nullable_to_non_nullable
as int,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as Difficulty,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,diets: null == diets ? _self.diets : diets // ignore: cast_nullable_to_non_nullable
as Set<Diet>,plateColors: null == plateColors ? _self.plateColors : plateColors // ignore: cast_nullable_to_non_nullable
as List<int>,ingredients: null == ingredients ? _self.ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<RecipeIngredient>,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<RecipeStep>,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,hasNoPhoto: null == hasNoPhoto ? _self.hasNoPhoto : hasNoPhoto // ignore: cast_nullable_to_non_nullable
as bool,credit: freezed == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as RecipeCredit?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as RecipeSource?,
  ));
}
/// Create a copy of Recipe
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get title {
  
  return $LocalizedTextCopyWith<$Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}/// Create a copy of Recipe
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeCreditCopyWith<$Res>? get credit {
    if (_self.credit == null) {
    return null;
  }

  return $RecipeCreditCopyWith<$Res>(_self.credit!, (value) {
    return _then(_self.copyWith(credit: value));
  });
}/// Create a copy of Recipe
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeSourceCopyWith<$Res>? get source {
    if (_self.source == null) {
    return null;
  }

  return $RecipeSourceCopyWith<$Res>(_self.source!, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}


/// Adds pattern-matching-related methods to [Recipe].
extension RecipePatterns on Recipe {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Recipe value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Recipe() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Recipe value)  $default,){
final _that = this;
switch (_that) {
case _Recipe():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Recipe value)?  $default,){
final _that = this;
switch (_that) {
case _Recipe() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String kitchenId,  Set<RecipeCategory> categories,  LocalizedText title,  int timeMinutes,  Difficulty difficulty,  int servings,  Set<Diet> diets,  List<int> plateColors,  List<RecipeIngredient> ingredients,  List<RecipeStep> steps,  String? image,  bool hasNoPhoto,  RecipeCredit? credit,  RecipeSource? source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Recipe() when $default != null:
return $default(_that.id,_that.kitchenId,_that.categories,_that.title,_that.timeMinutes,_that.difficulty,_that.servings,_that.diets,_that.plateColors,_that.ingredients,_that.steps,_that.image,_that.hasNoPhoto,_that.credit,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String kitchenId,  Set<RecipeCategory> categories,  LocalizedText title,  int timeMinutes,  Difficulty difficulty,  int servings,  Set<Diet> diets,  List<int> plateColors,  List<RecipeIngredient> ingredients,  List<RecipeStep> steps,  String? image,  bool hasNoPhoto,  RecipeCredit? credit,  RecipeSource? source)  $default,) {final _that = this;
switch (_that) {
case _Recipe():
return $default(_that.id,_that.kitchenId,_that.categories,_that.title,_that.timeMinutes,_that.difficulty,_that.servings,_that.diets,_that.plateColors,_that.ingredients,_that.steps,_that.image,_that.hasNoPhoto,_that.credit,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String kitchenId,  Set<RecipeCategory> categories,  LocalizedText title,  int timeMinutes,  Difficulty difficulty,  int servings,  Set<Diet> diets,  List<int> plateColors,  List<RecipeIngredient> ingredients,  List<RecipeStep> steps,  String? image,  bool hasNoPhoto,  RecipeCredit? credit,  RecipeSource? source)?  $default,) {final _that = this;
switch (_that) {
case _Recipe() when $default != null:
return $default(_that.id,_that.kitchenId,_that.categories,_that.title,_that.timeMinutes,_that.difficulty,_that.servings,_that.diets,_that.plateColors,_that.ingredients,_that.steps,_that.image,_that.hasNoPhoto,_that.credit,_that.source);case _:
  return null;

}
}

}

/// @nodoc


class _Recipe extends Recipe {
  const _Recipe({required this.id, required this.kitchenId, required  Set<RecipeCategory> categories, required this.title, required this.timeMinutes, required this.difficulty, required this.servings, required  Set<Diet> diets, required  List<int> plateColors, required  List<RecipeIngredient> ingredients,  List<RecipeStep> steps = const <RecipeStep>[], this.image, this.hasNoPhoto = false, this.credit, this.source}): _categories = categories,_diets = diets,_plateColors = plateColors,_ingredients = ingredients,_steps = steps,super._();
  

@override final  String id;
@override final  String kitchenId;
/// The kinds of dish it is, such as a bowl. Fit is not stored here.
 final  Set<RecipeCategory> _categories;
/// The kinds of dish it is, such as a bowl. Fit is not stored here.
@override Set<RecipeCategory> get categories {
  if (_categories is EqualUnmodifiableSetView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_categories);
}

@override final  LocalizedText title;
@override final  int timeMinutes;
@override final  Difficulty difficulty;
/// How many people the ingredient amounts feed.
@override final  int servings;
 final  Set<Diet> _diets;
@override Set<Diet> get diets {
  if (_diets is EqualUnmodifiableSetView) return _diets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_diets);
}

/// The colors of the drawn plate, as ARGB (`0xFFRRGGBB`).
 final  List<int> _plateColors;
/// The colors of the drawn plate, as ARGB (`0xFFRRGGBB`).
@override List<int> get plateColors {
  if (_plateColors is EqualUnmodifiableListView) return _plateColors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_plateColors);
}

 final  List<RecipeIngredient> _ingredients;
@override List<RecipeIngredient> get ingredients {
  if (_ingredients is EqualUnmodifiableListView) return _ingredients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ingredients);
}

/// In cooking order. Empty until it is cooked: the steps are loaded with
/// `RecipeRepository.recipeSteps`.
 final  List<RecipeStep> _steps;
/// In cooking order. Empty until it is cooked: the steps are loaded with
/// `RecipeRepository.recipeSteps`.
@override@JsonKey() List<RecipeStep> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}

/// The photo's file name, such as `shah-plov.jpg?v=2`. The version grows
/// when the photo is replaced, so the app loads the new one at once.
@override final  String? image;
/// True for a recipe that was published without a photo, which gets our
/// own drawing. Not for a user's own recipe.
@override@JsonKey() final  bool hasNoPhoto;
/// Null for the recipes that came with the app.
@override final  RecipeCredit? credit;
/// Who the dish comes from. Null for our own recipes.
@override final  RecipeSource? source;

/// Create a copy of Recipe
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeCopyWith<_Recipe> get copyWith => __$RecipeCopyWithImpl<_Recipe>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Recipe&&(identical(other.id, id) || other.id == id)&&(identical(other.kitchenId, kitchenId) || other.kitchenId == kitchenId)&&const DeepCollectionEquality().equals(other.categories, _categories)&&(identical(other.title, title) || other.title == title)&&(identical(other.timeMinutes, timeMinutes) || other.timeMinutes == timeMinutes)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.servings, servings) || other.servings == servings)&&const DeepCollectionEquality().equals(other.diets, _diets)&&const DeepCollectionEquality().equals(other.plateColors, _plateColors)&&const DeepCollectionEquality().equals(other.ingredients, _ingredients)&&const DeepCollectionEquality().equals(other.steps, _steps)&&(identical(other.image, image) || other.image == image)&&(identical(other.hasNoPhoto, hasNoPhoto) || other.hasNoPhoto == hasNoPhoto)&&(identical(other.credit, credit) || other.credit == credit)&&(identical(other.source, source) || other.source == source));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,kitchenId,const DeepCollectionEquality().hash(_categories),title,timeMinutes,difficulty,servings,const DeepCollectionEquality().hash(_diets),const DeepCollectionEquality().hash(_plateColors),const DeepCollectionEquality().hash(_ingredients),const DeepCollectionEquality().hash(_steps),image,hasNoPhoto,credit,source);
}

@override
String toString() {
    return 'Recipe(id: $id, kitchenId: $kitchenId, categories: $categories, title: $title, timeMinutes: $timeMinutes, difficulty: $difficulty, servings: $servings, diets: $diets, plateColors: $plateColors, ingredients: $ingredients, steps: $steps, image: $image, hasNoPhoto: $hasNoPhoto, credit: $credit, source: $source)';
}


}

/// @nodoc
abstract mixin class _$RecipeCopyWith<$Res> implements $RecipeCopyWith<$Res> {
  factory _$RecipeCopyWith(_Recipe value, $Res Function(_Recipe) _then) = __$RecipeCopyWithImpl;
@override @useResult
$Res call({
 String id, String kitchenId, Set<RecipeCategory> categories, LocalizedText title, int timeMinutes, Difficulty difficulty, int servings, Set<Diet> diets, List<int> plateColors, List<RecipeIngredient> ingredients, List<RecipeStep> steps, String? image, bool hasNoPhoto, RecipeCredit? credit, RecipeSource? source
});


@override $LocalizedTextCopyWith<$Res> get title;@override $RecipeCreditCopyWith<$Res>? get credit;@override $RecipeSourceCopyWith<$Res>? get source;

}
/// @nodoc
class __$RecipeCopyWithImpl<$Res>
    implements _$RecipeCopyWith<$Res> {
  __$RecipeCopyWithImpl(this._self, this._then);

  final _Recipe _self;
  final $Res Function(_Recipe) _then;

/// Create a copy of Recipe
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kitchenId = null,Object? categories = null,Object? title = null,Object? timeMinutes = null,Object? difficulty = null,Object? servings = null,Object? diets = null,Object? plateColors = null,Object? ingredients = null,Object? steps = null,Object? image = freezed,Object? hasNoPhoto = null,Object? credit = freezed,Object? source = freezed,}) {
  return _then(_Recipe(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kitchenId: null == kitchenId ? _self.kitchenId : kitchenId // ignore: cast_nullable_to_non_nullable
as String,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as Set<RecipeCategory>,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedText,timeMinutes: null == timeMinutes ? _self.timeMinutes : timeMinutes // ignore: cast_nullable_to_non_nullable
as int,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as Difficulty,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,diets: null == diets ? _self._diets : diets // ignore: cast_nullable_to_non_nullable
as Set<Diet>,plateColors: null == plateColors ? _self._plateColors : plateColors // ignore: cast_nullable_to_non_nullable
as List<int>,ingredients: null == ingredients ? _self._ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<RecipeIngredient>,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<RecipeStep>,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,hasNoPhoto: null == hasNoPhoto ? _self.hasNoPhoto : hasNoPhoto // ignore: cast_nullable_to_non_nullable
as bool,credit: freezed == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as RecipeCredit?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as RecipeSource?,
  ));
}

/// Create a copy of Recipe
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get title {
  
  return $LocalizedTextCopyWith<$Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}/// Create a copy of Recipe
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeCreditCopyWith<$Res>? get credit {
    if (_self.credit == null) {
    return null;
  }

  return $RecipeCreditCopyWith<$Res>(_self.credit!, (value) {
    return _then(_self.copyWith(credit: value));
  });
}/// Create a copy of Recipe
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeSourceCopyWith<$Res>? get source {
    if (_self.source == null) {
    return null;
  }

  return $RecipeSourceCopyWith<$Res>(_self.source!, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}

// dart format on
