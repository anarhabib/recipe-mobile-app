// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'own_recipe_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OwnRecipeDto {

 String get id; String get name; String? get photo; String get kitchenId; String? get category; String get difficulty; int get timeMinutes; int get servings; List<OwnMealLineDto> get lines; List<OwnStepDto> get steps; bool get isHidden;/// Recipes saved before there was a choice are private.
 String get visibility;/// The id of the recipe a remix was made from, and its author's name.
 String? get remixOf; String? get remixHandle;
/// Create a copy of OwnRecipeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OwnRecipeDtoCopyWith<OwnRecipeDto> get copyWith => _$OwnRecipeDtoCopyWithImpl<OwnRecipeDto>(this as OwnRecipeDto, _$identity);

  /// Serializes this OwnRecipeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OwnRecipeDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OwnRecipeDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.photo, _this.photo) || other.photo == _this.photo)&&(identical(other.kitchenId, _this.kitchenId) || other.kitchenId == _this.kitchenId)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.difficulty, _this.difficulty) || other.difficulty == _this.difficulty)&&(identical(other.timeMinutes, _this.timeMinutes) || other.timeMinutes == _this.timeMinutes)&&(identical(other.servings, _this.servings) || other.servings == _this.servings)&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&const DeepCollectionEquality().equals(other.steps, _this.steps)&&(identical(other.isHidden, _this.isHidden) || other.isHidden == _this.isHidden)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility)&&(identical(other.remixOf, _this.remixOf) || other.remixOf == _this.remixOf)&&(identical(other.remixHandle, _this.remixHandle) || other.remixHandle == _this.remixHandle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OwnRecipeDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.photo,_this.kitchenId,_this.category,_this.difficulty,_this.timeMinutes,_this.servings,const DeepCollectionEquality().hash(_this.lines),const DeepCollectionEquality().hash(_this.steps),_this.isHidden,_this.visibility,_this.remixOf,_this.remixHandle);
}

@override
String toString() {
  final _this = this as OwnRecipeDto;
  return 'OwnRecipeDto(id: ${_this.id}, name: ${_this.name}, photo: ${_this.photo}, kitchenId: ${_this.kitchenId}, category: ${_this.category}, difficulty: ${_this.difficulty}, timeMinutes: ${_this.timeMinutes}, servings: ${_this.servings}, lines: ${_this.lines}, steps: ${_this.steps}, isHidden: ${_this.isHidden}, visibility: ${_this.visibility}, remixOf: ${_this.remixOf}, remixHandle: ${_this.remixHandle})';
}


}

/// @nodoc
abstract mixin class $OwnRecipeDtoCopyWith<$Res>  {
  factory $OwnRecipeDtoCopyWith(OwnRecipeDto value, $Res Function(OwnRecipeDto) _then) = _$OwnRecipeDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? photo, String kitchenId, String? category, String difficulty, int timeMinutes, int servings, List<OwnMealLineDto> lines, List<OwnStepDto> steps, bool isHidden, String visibility, String? remixOf, String? remixHandle
});




}
/// @nodoc
class _$OwnRecipeDtoCopyWithImpl<$Res>
    implements $OwnRecipeDtoCopyWith<$Res> {
  _$OwnRecipeDtoCopyWithImpl(this._self, this._then);

  final OwnRecipeDto _self;
  final $Res Function(OwnRecipeDto) _then;

/// Create a copy of OwnRecipeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? photo = freezed,Object? kitchenId = null,Object? category = freezed,Object? difficulty = null,Object? timeMinutes = null,Object? servings = null,Object? lines = null,Object? steps = null,Object? isHidden = null,Object? visibility = null,Object? remixOf = freezed,Object? remixHandle = freezed,}) {
  return _then(OwnRecipeDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,photo: freezed == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as String?,kitchenId: null == kitchenId ? _self.kitchenId : kitchenId // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,timeMinutes: null == timeMinutes ? _self.timeMinutes : timeMinutes // ignore: cast_nullable_to_non_nullable
as int,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<OwnMealLineDto>,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<OwnStepDto>,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,remixOf: freezed == remixOf ? _self.remixOf : remixOf // ignore: cast_nullable_to_non_nullable
as String?,remixHandle: freezed == remixHandle ? _self.remixHandle : remixHandle // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OwnRecipeDto].
extension OwnRecipeDtoPatterns on OwnRecipeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OwnRecipeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OwnRecipeDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OwnRecipeDto value)  $default,){
final _that = this;
switch (_that) {
case _OwnRecipeDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OwnRecipeDto value)?  $default,){
final _that = this;
switch (_that) {
case _OwnRecipeDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? photo,  String kitchenId,  String? category,  String difficulty,  int timeMinutes,  int servings,  List<OwnMealLineDto> lines,  List<OwnStepDto> steps,  bool isHidden,  String visibility,  String? remixOf,  String? remixHandle)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OwnRecipeDto() when $default != null:
return $default(_that.id,_that.name,_that.photo,_that.kitchenId,_that.category,_that.difficulty,_that.timeMinutes,_that.servings,_that.lines,_that.steps,_that.isHidden,_that.visibility,_that.remixOf,_that.remixHandle);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? photo,  String kitchenId,  String? category,  String difficulty,  int timeMinutes,  int servings,  List<OwnMealLineDto> lines,  List<OwnStepDto> steps,  bool isHidden,  String visibility,  String? remixOf,  String? remixHandle)  $default,) {final _that = this;
switch (_that) {
case _OwnRecipeDto():
return $default(_that.id,_that.name,_that.photo,_that.kitchenId,_that.category,_that.difficulty,_that.timeMinutes,_that.servings,_that.lines,_that.steps,_that.isHidden,_that.visibility,_that.remixOf,_that.remixHandle);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? photo,  String kitchenId,  String? category,  String difficulty,  int timeMinutes,  int servings,  List<OwnMealLineDto> lines,  List<OwnStepDto> steps,  bool isHidden,  String visibility,  String? remixOf,  String? remixHandle)?  $default,) {final _that = this;
switch (_that) {
case _OwnRecipeDto() when $default != null:
return $default(_that.id,_that.name,_that.photo,_that.kitchenId,_that.category,_that.difficulty,_that.timeMinutes,_that.servings,_that.lines,_that.steps,_that.isHidden,_that.visibility,_that.remixOf,_that.remixHandle);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OwnRecipeDto extends OwnRecipeDto {
  const _OwnRecipeDto({required this.id, required this.name, required this.photo, required this.kitchenId, required this.category, required this.difficulty, required this.timeMinutes, required this.servings, required  List<OwnMealLineDto> lines, required  List<OwnStepDto> steps, required this.isHidden, this.visibility = 'private', this.remixOf, this.remixHandle}): _lines = lines,_steps = steps,super._();
  factory _OwnRecipeDto.fromJson(Map<String, dynamic> json) => _$OwnRecipeDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? photo;
@override final  String kitchenId;
@override final  String? category;
@override final  String difficulty;
@override final  int timeMinutes;
@override final  int servings;
 final  List<OwnMealLineDto> _lines;
@override List<OwnMealLineDto> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

 final  List<OwnStepDto> _steps;
@override List<OwnStepDto> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}

@override final  bool isHidden;
/// Recipes saved before there was a choice are private.
@override@JsonKey() final  String visibility;
/// The id of the recipe a remix was made from, and its author's name.
@override final  String? remixOf;
@override final  String? remixHandle;

/// Create a copy of OwnRecipeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OwnRecipeDtoCopyWith<_OwnRecipeDto> get copyWith => __$OwnRecipeDtoCopyWithImpl<_OwnRecipeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OwnRecipeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OwnRecipeDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.photo, photo) || other.photo == photo)&&(identical(other.kitchenId, kitchenId) || other.kitchenId == kitchenId)&&(identical(other.category, category) || other.category == category)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.timeMinutes, timeMinutes) || other.timeMinutes == timeMinutes)&&(identical(other.servings, servings) || other.servings == servings)&&const DeepCollectionEquality().equals(other.lines, _lines)&&const DeepCollectionEquality().equals(other.steps, _steps)&&(identical(other.isHidden, isHidden) || other.isHidden == isHidden)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.remixOf, remixOf) || other.remixOf == remixOf)&&(identical(other.remixHandle, remixHandle) || other.remixHandle == remixHandle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,photo,kitchenId,category,difficulty,timeMinutes,servings,const DeepCollectionEquality().hash(_lines),const DeepCollectionEquality().hash(_steps),isHidden,visibility,remixOf,remixHandle);
}

@override
String toString() {
    return 'OwnRecipeDto(id: $id, name: $name, photo: $photo, kitchenId: $kitchenId, category: $category, difficulty: $difficulty, timeMinutes: $timeMinutes, servings: $servings, lines: $lines, steps: $steps, isHidden: $isHidden, visibility: $visibility, remixOf: $remixOf, remixHandle: $remixHandle)';
}


}

/// @nodoc
abstract mixin class _$OwnRecipeDtoCopyWith<$Res> implements $OwnRecipeDtoCopyWith<$Res> {
  factory _$OwnRecipeDtoCopyWith(_OwnRecipeDto value, $Res Function(_OwnRecipeDto) _then) = __$OwnRecipeDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? photo, String kitchenId, String? category, String difficulty, int timeMinutes, int servings, List<OwnMealLineDto> lines, List<OwnStepDto> steps, bool isHidden, String visibility, String? remixOf, String? remixHandle
});




}
/// @nodoc
class __$OwnRecipeDtoCopyWithImpl<$Res>
    implements _$OwnRecipeDtoCopyWith<$Res> {
  __$OwnRecipeDtoCopyWithImpl(this._self, this._then);

  final _OwnRecipeDto _self;
  final $Res Function(_OwnRecipeDto) _then;

/// Create a copy of OwnRecipeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? photo = freezed,Object? kitchenId = null,Object? category = freezed,Object? difficulty = null,Object? timeMinutes = null,Object? servings = null,Object? lines = null,Object? steps = null,Object? isHidden = null,Object? visibility = null,Object? remixOf = freezed,Object? remixHandle = freezed,}) {
  return _then(_OwnRecipeDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,photo: freezed == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as String?,kitchenId: null == kitchenId ? _self.kitchenId : kitchenId // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,timeMinutes: null == timeMinutes ? _self.timeMinutes : timeMinutes // ignore: cast_nullable_to_non_nullable
as int,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<OwnMealLineDto>,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<OwnStepDto>,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,remixOf: freezed == remixOf ? _self.remixOf : remixOf // ignore: cast_nullable_to_non_nullable
as String?,remixHandle: freezed == remixHandle ? _self.remixHandle : remixHandle // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
