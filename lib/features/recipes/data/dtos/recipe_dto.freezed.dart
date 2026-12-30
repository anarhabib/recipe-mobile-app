// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recipe_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RecipeDto {

 String get id; String get kitchenId; List<String> get categories; LocalizedText get title; int get timeMinutes; String get difficulty; int get servings; List<String> get diets; List<String> get plateColors; List<RecipeIngredientDto> get ingredients; List<RecipeStepDto> get steps; String? get image; int? get photoVersion; RecipeCreditDto? get credit; String? get creditName; String? get creditUrl; String? get creditCovers;
/// Create a copy of RecipeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeDtoCopyWith<RecipeDto> get copyWith => _$RecipeDtoCopyWithImpl<RecipeDto>(this as RecipeDto, _$identity);

  /// Serializes this RecipeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipeDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kitchenId, _this.kitchenId) || other.kitchenId == _this.kitchenId)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.timeMinutes, _this.timeMinutes) || other.timeMinutes == _this.timeMinutes)&&(identical(other.difficulty, _this.difficulty) || other.difficulty == _this.difficulty)&&(identical(other.servings, _this.servings) || other.servings == _this.servings)&&const DeepCollectionEquality().equals(other.diets, _this.diets)&&const DeepCollectionEquality().equals(other.plateColors, _this.plateColors)&&const DeepCollectionEquality().equals(other.ingredients, _this.ingredients)&&const DeepCollectionEquality().equals(other.steps, _this.steps)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.photoVersion, _this.photoVersion) || other.photoVersion == _this.photoVersion)&&(identical(other.credit, _this.credit) || other.credit == _this.credit)&&(identical(other.creditName, _this.creditName) || other.creditName == _this.creditName)&&(identical(other.creditUrl, _this.creditUrl) || other.creditUrl == _this.creditUrl)&&(identical(other.creditCovers, _this.creditCovers) || other.creditCovers == _this.creditCovers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipeDto;
  return Object.hash(runtimeType,_this.id,_this.kitchenId,const DeepCollectionEquality().hash(_this.categories),_this.title,_this.timeMinutes,_this.difficulty,_this.servings,const DeepCollectionEquality().hash(_this.diets),const DeepCollectionEquality().hash(_this.plateColors),const DeepCollectionEquality().hash(_this.ingredients),const DeepCollectionEquality().hash(_this.steps),_this.image,_this.photoVersion,_this.credit,_this.creditName,_this.creditUrl,_this.creditCovers);
}

@override
String toString() {
  final _this = this as RecipeDto;
  return 'RecipeDto(id: ${_this.id}, kitchenId: ${_this.kitchenId}, categories: ${_this.categories}, title: ${_this.title}, timeMinutes: ${_this.timeMinutes}, difficulty: ${_this.difficulty}, servings: ${_this.servings}, diets: ${_this.diets}, plateColors: ${_this.plateColors}, ingredients: ${_this.ingredients}, steps: ${_this.steps}, image: ${_this.image}, photoVersion: ${_this.photoVersion}, credit: ${_this.credit}, creditName: ${_this.creditName}, creditUrl: ${_this.creditUrl}, creditCovers: ${_this.creditCovers})';
}


}

/// @nodoc
abstract mixin class $RecipeDtoCopyWith<$Res>  {
  factory $RecipeDtoCopyWith(RecipeDto value, $Res Function(RecipeDto) _then) = _$RecipeDtoCopyWithImpl;
@useResult
$Res call({
 String id, String kitchenId, List<String> categories, LocalizedText title, int timeMinutes, String difficulty, int servings, List<String> diets, List<String> plateColors, List<RecipeIngredientDto> ingredients, List<RecipeStepDto> steps, String? image, int? photoVersion, RecipeCreditDto? credit, String? creditName, String? creditUrl, String? creditCovers
});


$LocalizedTextCopyWith<$Res> get title;$RecipeCreditDtoCopyWith<$Res>? get credit;

}
/// @nodoc
class _$RecipeDtoCopyWithImpl<$Res>
    implements $RecipeDtoCopyWith<$Res> {
  _$RecipeDtoCopyWithImpl(this._self, this._then);

  final RecipeDto _self;
  final $Res Function(RecipeDto) _then;

/// Create a copy of RecipeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kitchenId = null,Object? categories = null,Object? title = null,Object? timeMinutes = null,Object? difficulty = null,Object? servings = null,Object? diets = null,Object? plateColors = null,Object? ingredients = null,Object? steps = null,Object? image = freezed,Object? photoVersion = freezed,Object? credit = freezed,Object? creditName = freezed,Object? creditUrl = freezed,Object? creditCovers = freezed,}) {
  return _then(RecipeDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kitchenId: null == kitchenId ? _self.kitchenId : kitchenId // ignore: cast_nullable_to_non_nullable
as String,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<String>,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedText,timeMinutes: null == timeMinutes ? _self.timeMinutes : timeMinutes // ignore: cast_nullable_to_non_nullable
as int,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,diets: null == diets ? _self.diets : diets // ignore: cast_nullable_to_non_nullable
as List<String>,plateColors: null == plateColors ? _self.plateColors : plateColors // ignore: cast_nullable_to_non_nullable
as List<String>,ingredients: null == ingredients ? _self.ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<RecipeIngredientDto>,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<RecipeStepDto>,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,photoVersion: freezed == photoVersion ? _self.photoVersion : photoVersion // ignore: cast_nullable_to_non_nullable
as int?,credit: freezed == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as RecipeCreditDto?,creditName: freezed == creditName ? _self.creditName : creditName // ignore: cast_nullable_to_non_nullable
as String?,creditUrl: freezed == creditUrl ? _self.creditUrl : creditUrl // ignore: cast_nullable_to_non_nullable
as String?,creditCovers: freezed == creditCovers ? _self.creditCovers : creditCovers // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of RecipeDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get title {
  
  return $LocalizedTextCopyWith<$Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}/// Create a copy of RecipeDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeCreditDtoCopyWith<$Res>? get credit {
    if (_self.credit == null) {
    return null;
  }

  return $RecipeCreditDtoCopyWith<$Res>(_self.credit!, (value) {
    return _then(_self.copyWith(credit: value));
  });
}
}


/// Adds pattern-matching-related methods to [RecipeDto].
extension RecipeDtoPatterns on RecipeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeDto value)  $default,){
final _that = this;
switch (_that) {
case _RecipeDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeDto value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String kitchenId,  List<String> categories,  LocalizedText title,  int timeMinutes,  String difficulty,  int servings,  List<String> diets,  List<String> plateColors,  List<RecipeIngredientDto> ingredients,  List<RecipeStepDto> steps,  String? image,  int? photoVersion,  RecipeCreditDto? credit,  String? creditName,  String? creditUrl,  String? creditCovers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeDto() when $default != null:
return $default(_that.id,_that.kitchenId,_that.categories,_that.title,_that.timeMinutes,_that.difficulty,_that.servings,_that.diets,_that.plateColors,_that.ingredients,_that.steps,_that.image,_that.photoVersion,_that.credit,_that.creditName,_that.creditUrl,_that.creditCovers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String kitchenId,  List<String> categories,  LocalizedText title,  int timeMinutes,  String difficulty,  int servings,  List<String> diets,  List<String> plateColors,  List<RecipeIngredientDto> ingredients,  List<RecipeStepDto> steps,  String? image,  int? photoVersion,  RecipeCreditDto? credit,  String? creditName,  String? creditUrl,  String? creditCovers)  $default,) {final _that = this;
switch (_that) {
case _RecipeDto():
return $default(_that.id,_that.kitchenId,_that.categories,_that.title,_that.timeMinutes,_that.difficulty,_that.servings,_that.diets,_that.plateColors,_that.ingredients,_that.steps,_that.image,_that.photoVersion,_that.credit,_that.creditName,_that.creditUrl,_that.creditCovers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String kitchenId,  List<String> categories,  LocalizedText title,  int timeMinutes,  String difficulty,  int servings,  List<String> diets,  List<String> plateColors,  List<RecipeIngredientDto> ingredients,  List<RecipeStepDto> steps,  String? image,  int? photoVersion,  RecipeCreditDto? credit,  String? creditName,  String? creditUrl,  String? creditCovers)?  $default,) {final _that = this;
switch (_that) {
case _RecipeDto() when $default != null:
return $default(_that.id,_that.kitchenId,_that.categories,_that.title,_that.timeMinutes,_that.difficulty,_that.servings,_that.diets,_that.plateColors,_that.ingredients,_that.steps,_that.image,_that.photoVersion,_that.credit,_that.creditName,_that.creditUrl,_that.creditCovers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecipeDto extends RecipeDto {
  const _RecipeDto({required this.id, required this.kitchenId, required  List<String> categories, required this.title, required this.timeMinutes, required this.difficulty, required this.servings, required  List<String> diets, required  List<String> plateColors, required  List<RecipeIngredientDto> ingredients,  List<RecipeStepDto> steps = const <RecipeStepDto>[], this.image, this.photoVersion, this.credit, this.creditName, this.creditUrl, this.creditCovers}): _categories = categories,_diets = diets,_plateColors = plateColors,_ingredients = ingredients,_steps = steps,super._();
  factory _RecipeDto.fromJson(Map<String, dynamic> json) => _$RecipeDtoFromJson(json);

@override final  String id;
@override final  String kitchenId;
 final  List<String> _categories;
@override List<String> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override final  LocalizedText title;
@override final  int timeMinutes;
@override final  String difficulty;
@override final  int servings;
 final  List<String> _diets;
@override List<String> get diets {
  if (_diets is EqualUnmodifiableListView) return _diets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_diets);
}

 final  List<String> _plateColors;
@override List<String> get plateColors {
  if (_plateColors is EqualUnmodifiableListView) return _plateColors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_plateColors);
}

 final  List<RecipeIngredientDto> _ingredients;
@override List<RecipeIngredientDto> get ingredients {
  if (_ingredients is EqualUnmodifiableListView) return _ingredients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ingredients);
}

 final  List<RecipeStepDto> _steps;
@override@JsonKey() List<RecipeStepDto> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}

@override final  String? image;
@override final  int? photoVersion;
@override final  RecipeCreditDto? credit;
@override final  String? creditName;
@override final  String? creditUrl;
@override final  String? creditCovers;

/// Create a copy of RecipeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeDtoCopyWith<_RecipeDto> get copyWith => __$RecipeDtoCopyWithImpl<_RecipeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeDto&&(identical(other.id, id) || other.id == id)&&(identical(other.kitchenId, kitchenId) || other.kitchenId == kitchenId)&&const DeepCollectionEquality().equals(other.categories, _categories)&&(identical(other.title, title) || other.title == title)&&(identical(other.timeMinutes, timeMinutes) || other.timeMinutes == timeMinutes)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.servings, servings) || other.servings == servings)&&const DeepCollectionEquality().equals(other.diets, _diets)&&const DeepCollectionEquality().equals(other.plateColors, _plateColors)&&const DeepCollectionEquality().equals(other.ingredients, _ingredients)&&const DeepCollectionEquality().equals(other.steps, _steps)&&(identical(other.image, image) || other.image == image)&&(identical(other.photoVersion, photoVersion) || other.photoVersion == photoVersion)&&(identical(other.credit, credit) || other.credit == credit)&&(identical(other.creditName, creditName) || other.creditName == creditName)&&(identical(other.creditUrl, creditUrl) || other.creditUrl == creditUrl)&&(identical(other.creditCovers, creditCovers) || other.creditCovers == creditCovers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kitchenId,const DeepCollectionEquality().hash(_categories),title,timeMinutes,difficulty,servings,const DeepCollectionEquality().hash(_diets),const DeepCollectionEquality().hash(_plateColors),const DeepCollectionEquality().hash(_ingredients),const DeepCollectionEquality().hash(_steps),image,photoVersion,credit,creditName,creditUrl,creditCovers);
}

@override
String toString() {
    return 'RecipeDto(id: $id, kitchenId: $kitchenId, categories: $categories, title: $title, timeMinutes: $timeMinutes, difficulty: $difficulty, servings: $servings, diets: $diets, plateColors: $plateColors, ingredients: $ingredients, steps: $steps, image: $image, photoVersion: $photoVersion, credit: $credit, creditName: $creditName, creditUrl: $creditUrl, creditCovers: $creditCovers)';
}


}

/// @nodoc
abstract mixin class _$RecipeDtoCopyWith<$Res> implements $RecipeDtoCopyWith<$Res> {
  factory _$RecipeDtoCopyWith(_RecipeDto value, $Res Function(_RecipeDto) _then) = __$RecipeDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String kitchenId, List<String> categories, LocalizedText title, int timeMinutes, String difficulty, int servings, List<String> diets, List<String> plateColors, List<RecipeIngredientDto> ingredients, List<RecipeStepDto> steps, String? image, int? photoVersion, RecipeCreditDto? credit, String? creditName, String? creditUrl, String? creditCovers
});


@override $LocalizedTextCopyWith<$Res> get title;@override $RecipeCreditDtoCopyWith<$Res>? get credit;

}
/// @nodoc
class __$RecipeDtoCopyWithImpl<$Res>
    implements _$RecipeDtoCopyWith<$Res> {
  __$RecipeDtoCopyWithImpl(this._self, this._then);

  final _RecipeDto _self;
  final $Res Function(_RecipeDto) _then;

/// Create a copy of RecipeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kitchenId = null,Object? categories = null,Object? title = null,Object? timeMinutes = null,Object? difficulty = null,Object? servings = null,Object? diets = null,Object? plateColors = null,Object? ingredients = null,Object? steps = null,Object? image = freezed,Object? photoVersion = freezed,Object? credit = freezed,Object? creditName = freezed,Object? creditUrl = freezed,Object? creditCovers = freezed,}) {
  return _then(_RecipeDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kitchenId: null == kitchenId ? _self.kitchenId : kitchenId // ignore: cast_nullable_to_non_nullable
as String,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<String>,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedText,timeMinutes: null == timeMinutes ? _self.timeMinutes : timeMinutes // ignore: cast_nullable_to_non_nullable
as int,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,diets: null == diets ? _self._diets : diets // ignore: cast_nullable_to_non_nullable
as List<String>,plateColors: null == plateColors ? _self._plateColors : plateColors // ignore: cast_nullable_to_non_nullable
as List<String>,ingredients: null == ingredients ? _self._ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<RecipeIngredientDto>,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<RecipeStepDto>,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,photoVersion: freezed == photoVersion ? _self.photoVersion : photoVersion // ignore: cast_nullable_to_non_nullable
as int?,credit: freezed == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as RecipeCreditDto?,creditName: freezed == creditName ? _self.creditName : creditName // ignore: cast_nullable_to_non_nullable
as String?,creditUrl: freezed == creditUrl ? _self.creditUrl : creditUrl // ignore: cast_nullable_to_non_nullable
as String?,creditCovers: freezed == creditCovers ? _self.creditCovers : creditCovers // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of RecipeDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get title {
  
  return $LocalizedTextCopyWith<$Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}/// Create a copy of RecipeDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeCreditDtoCopyWith<$Res>? get credit {
    if (_self.credit == null) {
    return null;
  }

  return $RecipeCreditDtoCopyWith<$Res>(_self.credit!, (value) {
    return _then(_self.copyWith(credit: value));
  });
}
}

// dart format on
