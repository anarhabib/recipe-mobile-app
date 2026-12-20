// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CatalogDto {

 List<KitchenDto> get kitchens; List<IngredientDto> get ingredients; List<RecipeDto> get recipes; int? get version;
/// Create a copy of CatalogDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogDtoCopyWith<CatalogDto> get copyWith => _$CatalogDtoCopyWithImpl<CatalogDto>(this as CatalogDto, _$identity);

  /// Serializes this CatalogDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogDto&&const DeepCollectionEquality().equals(other.kitchens, _this.kitchens)&&const DeepCollectionEquality().equals(other.ingredients, _this.ingredients)&&const DeepCollectionEquality().equals(other.recipes, _this.recipes)&&(identical(other.version, _this.version) || other.version == _this.version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.kitchens),const DeepCollectionEquality().hash(_this.ingredients),const DeepCollectionEquality().hash(_this.recipes),_this.version);
}

@override
String toString() {
  final _this = this as CatalogDto;
  return 'CatalogDto(kitchens: ${_this.kitchens}, ingredients: ${_this.ingredients}, recipes: ${_this.recipes}, version: ${_this.version})';
}


}

/// @nodoc
abstract mixin class $CatalogDtoCopyWith<$Res>  {
  factory $CatalogDtoCopyWith(CatalogDto value, $Res Function(CatalogDto) _then) = _$CatalogDtoCopyWithImpl;
@useResult
$Res call({
 List<KitchenDto> kitchens, List<IngredientDto> ingredients, List<RecipeDto> recipes, int? version
});




}
/// @nodoc
class _$CatalogDtoCopyWithImpl<$Res>
    implements $CatalogDtoCopyWith<$Res> {
  _$CatalogDtoCopyWithImpl(this._self, this._then);

  final CatalogDto _self;
  final $Res Function(CatalogDto) _then;

/// Create a copy of CatalogDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kitchens = null,Object? ingredients = null,Object? recipes = null,Object? version = freezed,}) {
  return _then(CatalogDto(
kitchens: null == kitchens ? _self.kitchens : kitchens // ignore: cast_nullable_to_non_nullable
as List<KitchenDto>,ingredients: null == ingredients ? _self.ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<IngredientDto>,recipes: null == recipes ? _self.recipes : recipes // ignore: cast_nullable_to_non_nullable
as List<RecipeDto>,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogDto].
extension CatalogDtoPatterns on CatalogDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogDto value)  $default,){
final _that = this;
switch (_that) {
case _CatalogDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogDto value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<KitchenDto> kitchens,  List<IngredientDto> ingredients,  List<RecipeDto> recipes,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogDto() when $default != null:
return $default(_that.kitchens,_that.ingredients,_that.recipes,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<KitchenDto> kitchens,  List<IngredientDto> ingredients,  List<RecipeDto> recipes,  int? version)  $default,) {final _that = this;
switch (_that) {
case _CatalogDto():
return $default(_that.kitchens,_that.ingredients,_that.recipes,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<KitchenDto> kitchens,  List<IngredientDto> ingredients,  List<RecipeDto> recipes,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _CatalogDto() when $default != null:
return $default(_that.kitchens,_that.ingredients,_that.recipes,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogDto implements CatalogDto {
  const _CatalogDto({required  List<KitchenDto> kitchens, required  List<IngredientDto> ingredients, required  List<RecipeDto> recipes, this.version}): _kitchens = kitchens,_ingredients = ingredients,_recipes = recipes;
  factory _CatalogDto.fromJson(Map<String, dynamic> json) => _$CatalogDtoFromJson(json);

 final  List<KitchenDto> _kitchens;
@override List<KitchenDto> get kitchens {
  if (_kitchens is EqualUnmodifiableListView) return _kitchens;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_kitchens);
}

 final  List<IngredientDto> _ingredients;
@override List<IngredientDto> get ingredients {
  if (_ingredients is EqualUnmodifiableListView) return _ingredients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ingredients);
}

 final  List<RecipeDto> _recipes;
@override List<RecipeDto> get recipes {
  if (_recipes is EqualUnmodifiableListView) return _recipes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recipes);
}

@override final  int? version;

/// Create a copy of CatalogDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogDtoCopyWith<_CatalogDto> get copyWith => __$CatalogDtoCopyWithImpl<_CatalogDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogDto&&const DeepCollectionEquality().equals(other.kitchens, _kitchens)&&const DeepCollectionEquality().equals(other.ingredients, _ingredients)&&const DeepCollectionEquality().equals(other.recipes, _recipes)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_kitchens),const DeepCollectionEquality().hash(_ingredients),const DeepCollectionEquality().hash(_recipes),version);
}

@override
String toString() {
    return 'CatalogDto(kitchens: $kitchens, ingredients: $ingredients, recipes: $recipes, version: $version)';
}


}

/// @nodoc
abstract mixin class _$CatalogDtoCopyWith<$Res> implements $CatalogDtoCopyWith<$Res> {
  factory _$CatalogDtoCopyWith(_CatalogDto value, $Res Function(_CatalogDto) _then) = __$CatalogDtoCopyWithImpl;
@override @useResult
$Res call({
 List<KitchenDto> kitchens, List<IngredientDto> ingredients, List<RecipeDto> recipes, int? version
});




}
/// @nodoc
class __$CatalogDtoCopyWithImpl<$Res>
    implements _$CatalogDtoCopyWith<$Res> {
  __$CatalogDtoCopyWithImpl(this._self, this._then);

  final _CatalogDto _self;
  final $Res Function(_CatalogDto) _then;

/// Create a copy of CatalogDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kitchens = null,Object? ingredients = null,Object? recipes = null,Object? version = freezed,}) {
  return _then(_CatalogDto(
kitchens: null == kitchens ? _self._kitchens : kitchens // ignore: cast_nullable_to_non_nullable
as List<KitchenDto>,ingredients: null == ingredients ? _self._ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<IngredientDto>,recipes: null == recipes ? _self._recipes : recipes // ignore: cast_nullable_to_non_nullable
as List<RecipeDto>,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
