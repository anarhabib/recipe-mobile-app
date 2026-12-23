// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'own_recipe.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OwnRecipe {

/// Made on the phone when the recipe is started.
 String get id;/// As the user typed it, in their own language.
 String get name; String get kitchenId;/// The file name of the user's photo, or null without one.
 String? get photo; RecipeCategory? get category; Difficulty get difficulty; int get timeMinutes;/// How many servings [lines] make.
 int get servings; List<OwnMealLine> get lines;/// In cooking order.
 List<OwnStep> get steps;/// Who else can see it.
 RecipeAudience get audience;/// The recipe it was made from, or null when the user began it empty.
 RemixSource? get remixOf;/// Deleted by the user. It stays, so the days it was eaten keep their
/// numbers.
 bool get isHidden;
/// Create a copy of OwnRecipe
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OwnRecipeCopyWith<OwnRecipe> get copyWith => _$OwnRecipeCopyWithImpl<OwnRecipe>(this as OwnRecipe, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OwnRecipe;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OwnRecipe&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.kitchenId, _this.kitchenId) || other.kitchenId == _this.kitchenId)&&(identical(other.photo, _this.photo) || other.photo == _this.photo)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.difficulty, _this.difficulty) || other.difficulty == _this.difficulty)&&(identical(other.timeMinutes, _this.timeMinutes) || other.timeMinutes == _this.timeMinutes)&&(identical(other.servings, _this.servings) || other.servings == _this.servings)&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&const DeepCollectionEquality().equals(other.steps, _this.steps)&&(identical(other.audience, _this.audience) || other.audience == _this.audience)&&(identical(other.remixOf, _this.remixOf) || other.remixOf == _this.remixOf)&&(identical(other.isHidden, _this.isHidden) || other.isHidden == _this.isHidden));
}


@override
int get hashCode {
  final _this = this as OwnRecipe;
  return Object.hash(runtimeType,_this.id,_this.name,_this.kitchenId,_this.photo,_this.category,_this.difficulty,_this.timeMinutes,_this.servings,const DeepCollectionEquality().hash(_this.lines),const DeepCollectionEquality().hash(_this.steps),_this.audience,_this.remixOf,_this.isHidden);
}

@override
String toString() {
  final _this = this as OwnRecipe;
  return 'OwnRecipe(id: ${_this.id}, name: ${_this.name}, kitchenId: ${_this.kitchenId}, photo: ${_this.photo}, category: ${_this.category}, difficulty: ${_this.difficulty}, timeMinutes: ${_this.timeMinutes}, servings: ${_this.servings}, lines: ${_this.lines}, steps: ${_this.steps}, audience: ${_this.audience}, remixOf: ${_this.remixOf}, isHidden: ${_this.isHidden})';
}


}

/// @nodoc
abstract mixin class $OwnRecipeCopyWith<$Res>  {
  factory $OwnRecipeCopyWith(OwnRecipe value, $Res Function(OwnRecipe) _then) = _$OwnRecipeCopyWithImpl;
@useResult
$Res call({
 String id, String name, String kitchenId, String? photo, RecipeCategory? category, Difficulty difficulty, int timeMinutes, int servings, List<OwnMealLine> lines, List<OwnStep> steps, RecipeAudience audience, RemixSource? remixOf, bool isHidden
});


$RemixSourceCopyWith<$Res>? get remixOf;

}
/// @nodoc
class _$OwnRecipeCopyWithImpl<$Res>
    implements $OwnRecipeCopyWith<$Res> {
  _$OwnRecipeCopyWithImpl(this._self, this._then);

  final OwnRecipe _self;
  final $Res Function(OwnRecipe) _then;

/// Create a copy of OwnRecipe
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? kitchenId = null,Object? photo = freezed,Object? category = freezed,Object? difficulty = null,Object? timeMinutes = null,Object? servings = null,Object? lines = null,Object? steps = null,Object? audience = null,Object? remixOf = freezed,Object? isHidden = null,}) {
  return _then(OwnRecipe(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kitchenId: null == kitchenId ? _self.kitchenId : kitchenId // ignore: cast_nullable_to_non_nullable
as String,photo: freezed == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as RecipeCategory?,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as Difficulty,timeMinutes: null == timeMinutes ? _self.timeMinutes : timeMinutes // ignore: cast_nullable_to_non_nullable
as int,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<OwnMealLine>,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<OwnStep>,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as RecipeAudience,remixOf: freezed == remixOf ? _self.remixOf : remixOf // ignore: cast_nullable_to_non_nullable
as RemixSource?,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of OwnRecipe
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RemixSourceCopyWith<$Res>? get remixOf {
    if (_self.remixOf == null) {
    return null;
  }

  return $RemixSourceCopyWith<$Res>(_self.remixOf!, (value) {
    return _then(_self.copyWith(remixOf: value));
  });
}
}


/// Adds pattern-matching-related methods to [OwnRecipe].
extension OwnRecipePatterns on OwnRecipe {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OwnRecipe value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OwnRecipe() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OwnRecipe value)  $default,){
final _that = this;
switch (_that) {
case _OwnRecipe():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OwnRecipe value)?  $default,){
final _that = this;
switch (_that) {
case _OwnRecipe() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String kitchenId,  String? photo,  RecipeCategory? category,  Difficulty difficulty,  int timeMinutes,  int servings,  List<OwnMealLine> lines,  List<OwnStep> steps,  RecipeAudience audience,  RemixSource? remixOf,  bool isHidden)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OwnRecipe() when $default != null:
return $default(_that.id,_that.name,_that.kitchenId,_that.photo,_that.category,_that.difficulty,_that.timeMinutes,_that.servings,_that.lines,_that.steps,_that.audience,_that.remixOf,_that.isHidden);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String kitchenId,  String? photo,  RecipeCategory? category,  Difficulty difficulty,  int timeMinutes,  int servings,  List<OwnMealLine> lines,  List<OwnStep> steps,  RecipeAudience audience,  RemixSource? remixOf,  bool isHidden)  $default,) {final _that = this;
switch (_that) {
case _OwnRecipe():
return $default(_that.id,_that.name,_that.kitchenId,_that.photo,_that.category,_that.difficulty,_that.timeMinutes,_that.servings,_that.lines,_that.steps,_that.audience,_that.remixOf,_that.isHidden);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String kitchenId,  String? photo,  RecipeCategory? category,  Difficulty difficulty,  int timeMinutes,  int servings,  List<OwnMealLine> lines,  List<OwnStep> steps,  RecipeAudience audience,  RemixSource? remixOf,  bool isHidden)?  $default,) {final _that = this;
switch (_that) {
case _OwnRecipe() when $default != null:
return $default(_that.id,_that.name,_that.kitchenId,_that.photo,_that.category,_that.difficulty,_that.timeMinutes,_that.servings,_that.lines,_that.steps,_that.audience,_that.remixOf,_that.isHidden);case _:
  return null;

}
}

}

/// @nodoc


class _OwnRecipe extends OwnRecipe {
  const _OwnRecipe({required this.id, required this.name, required this.kitchenId, this.photo, this.category, this.difficulty = Difficulty.easy, this.timeMinutes = 30, this.servings = 2,  List<OwnMealLine> lines = const <OwnMealLine>[],  List<OwnStep> steps = const <OwnStep>[], this.audience = RecipeAudience.onlyMe, this.remixOf, this.isHidden = false}): _lines = lines,_steps = steps,super._();
  

/// Made on the phone when the recipe is started.
@override final  String id;
/// As the user typed it, in their own language.
@override final  String name;
@override final  String kitchenId;
/// The file name of the user's photo, or null without one.
@override final  String? photo;
@override final  RecipeCategory? category;
@override@JsonKey() final  Difficulty difficulty;
@override@JsonKey() final  int timeMinutes;
/// How many servings [lines] make.
@override@JsonKey() final  int servings;
 final  List<OwnMealLine> _lines;
@override@JsonKey() List<OwnMealLine> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

/// In cooking order.
 final  List<OwnStep> _steps;
/// In cooking order.
@override@JsonKey() List<OwnStep> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}

/// Who else can see it.
@override@JsonKey() final  RecipeAudience audience;
/// The recipe it was made from, or null when the user began it empty.
@override final  RemixSource? remixOf;
/// Deleted by the user. It stays, so the days it was eaten keep their
/// numbers.
@override@JsonKey() final  bool isHidden;

/// Create a copy of OwnRecipe
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OwnRecipeCopyWith<_OwnRecipe> get copyWith => __$OwnRecipeCopyWithImpl<_OwnRecipe>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OwnRecipe&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.kitchenId, kitchenId) || other.kitchenId == kitchenId)&&(identical(other.photo, photo) || other.photo == photo)&&(identical(other.category, category) || other.category == category)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.timeMinutes, timeMinutes) || other.timeMinutes == timeMinutes)&&(identical(other.servings, servings) || other.servings == servings)&&const DeepCollectionEquality().equals(other.lines, _lines)&&const DeepCollectionEquality().equals(other.steps, _steps)&&(identical(other.audience, audience) || other.audience == audience)&&(identical(other.remixOf, remixOf) || other.remixOf == remixOf)&&(identical(other.isHidden, isHidden) || other.isHidden == isHidden));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,kitchenId,photo,category,difficulty,timeMinutes,servings,const DeepCollectionEquality().hash(_lines),const DeepCollectionEquality().hash(_steps),audience,remixOf,isHidden);
}

@override
String toString() {
    return 'OwnRecipe(id: $id, name: $name, kitchenId: $kitchenId, photo: $photo, category: $category, difficulty: $difficulty, timeMinutes: $timeMinutes, servings: $servings, lines: $lines, steps: $steps, audience: $audience, remixOf: $remixOf, isHidden: $isHidden)';
}


}

/// @nodoc
abstract mixin class _$OwnRecipeCopyWith<$Res> implements $OwnRecipeCopyWith<$Res> {
  factory _$OwnRecipeCopyWith(_OwnRecipe value, $Res Function(_OwnRecipe) _then) = __$OwnRecipeCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String kitchenId, String? photo, RecipeCategory? category, Difficulty difficulty, int timeMinutes, int servings, List<OwnMealLine> lines, List<OwnStep> steps, RecipeAudience audience, RemixSource? remixOf, bool isHidden
});


@override $RemixSourceCopyWith<$Res>? get remixOf;

}
/// @nodoc
class __$OwnRecipeCopyWithImpl<$Res>
    implements _$OwnRecipeCopyWith<$Res> {
  __$OwnRecipeCopyWithImpl(this._self, this._then);

  final _OwnRecipe _self;
  final $Res Function(_OwnRecipe) _then;

/// Create a copy of OwnRecipe
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? kitchenId = null,Object? photo = freezed,Object? category = freezed,Object? difficulty = null,Object? timeMinutes = null,Object? servings = null,Object? lines = null,Object? steps = null,Object? audience = null,Object? remixOf = freezed,Object? isHidden = null,}) {
  return _then(_OwnRecipe(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kitchenId: null == kitchenId ? _self.kitchenId : kitchenId // ignore: cast_nullable_to_non_nullable
as String,photo: freezed == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as RecipeCategory?,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as Difficulty,timeMinutes: null == timeMinutes ? _self.timeMinutes : timeMinutes // ignore: cast_nullable_to_non_nullable
as int,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<OwnMealLine>,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<OwnStep>,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as RecipeAudience,remixOf: freezed == remixOf ? _self.remixOf : remixOf // ignore: cast_nullable_to_non_nullable
as RemixSource?,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of OwnRecipe
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RemixSourceCopyWith<$Res>? get remixOf {
    if (_self.remixOf == null) {
    return null;
  }

  return $RemixSourceCopyWith<$Res>(_self.remixOf!, (value) {
    return _then(_self.copyWith(remixOf: value));
  });
}
}

// dart format on
