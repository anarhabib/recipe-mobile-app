// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'seed_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SeedDto {

 int get version; List<KitchenDto> get kitchens; List<IngredientDto> get ingredients; List<RecipeDto> get recipes;
/// Create a copy of SeedDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeedDtoCopyWith<SeedDto> get copyWith => _$SeedDtoCopyWithImpl<SeedDto>(this as SeedDto, _$identity);

  /// Serializes this SeedDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SeedDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeedDto&&(identical(other.version, _this.version) || other.version == _this.version)&&const DeepCollectionEquality().equals(other.kitchens, _this.kitchens)&&const DeepCollectionEquality().equals(other.ingredients, _this.ingredients)&&const DeepCollectionEquality().equals(other.recipes, _this.recipes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SeedDto;
  return Object.hash(runtimeType,_this.version,const DeepCollectionEquality().hash(_this.kitchens),const DeepCollectionEquality().hash(_this.ingredients),const DeepCollectionEquality().hash(_this.recipes));
}

@override
String toString() {
  final _this = this as SeedDto;
  return 'SeedDto(version: ${_this.version}, kitchens: ${_this.kitchens}, ingredients: ${_this.ingredients}, recipes: ${_this.recipes})';
}


}

/// @nodoc
abstract mixin class $SeedDtoCopyWith<$Res>  {
  factory $SeedDtoCopyWith(SeedDto value, $Res Function(SeedDto) _then) = _$SeedDtoCopyWithImpl;
@useResult
$Res call({
 int version, List<KitchenDto> kitchens, List<IngredientDto> ingredients, List<RecipeDto> recipes
});




}
/// @nodoc
class _$SeedDtoCopyWithImpl<$Res>
    implements $SeedDtoCopyWith<$Res> {
  _$SeedDtoCopyWithImpl(this._self, this._then);

  final SeedDto _self;
  final $Res Function(SeedDto) _then;

/// Create a copy of SeedDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,Object? kitchens = null,Object? ingredients = null,Object? recipes = null,}) {
  return _then(SeedDto(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,kitchens: null == kitchens ? _self.kitchens : kitchens // ignore: cast_nullable_to_non_nullable
as List<KitchenDto>,ingredients: null == ingredients ? _self.ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<IngredientDto>,recipes: null == recipes ? _self.recipes : recipes // ignore: cast_nullable_to_non_nullable
as List<RecipeDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [SeedDto].
extension SeedDtoPatterns on SeedDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SeedDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SeedDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SeedDto value)  $default,){
final _that = this;
switch (_that) {
case _SeedDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SeedDto value)?  $default,){
final _that = this;
switch (_that) {
case _SeedDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int version,  List<KitchenDto> kitchens,  List<IngredientDto> ingredients,  List<RecipeDto> recipes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SeedDto() when $default != null:
return $default(_that.version,_that.kitchens,_that.ingredients,_that.recipes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int version,  List<KitchenDto> kitchens,  List<IngredientDto> ingredients,  List<RecipeDto> recipes)  $default,) {final _that = this;
switch (_that) {
case _SeedDto():
return $default(_that.version,_that.kitchens,_that.ingredients,_that.recipes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int version,  List<KitchenDto> kitchens,  List<IngredientDto> ingredients,  List<RecipeDto> recipes)?  $default,) {final _that = this;
switch (_that) {
case _SeedDto() when $default != null:
return $default(_that.version,_that.kitchens,_that.ingredients,_that.recipes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SeedDto implements SeedDto {
  const _SeedDto({required this.version, required  List<KitchenDto> kitchens, required  List<IngredientDto> ingredients, required  List<RecipeDto> recipes}): _kitchens = kitchens,_ingredients = ingredients,_recipes = recipes;
  factory _SeedDto.fromJson(Map<String, dynamic> json) => _$SeedDtoFromJson(json);

@override final  int version;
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


/// Create a copy of SeedDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SeedDtoCopyWith<_SeedDto> get copyWith => __$SeedDtoCopyWithImpl<_SeedDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SeedDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SeedDto&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other.kitchens, _kitchens)&&const DeepCollectionEquality().equals(other.ingredients, _ingredients)&&const DeepCollectionEquality().equals(other.recipes, _recipes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,version,const DeepCollectionEquality().hash(_kitchens),const DeepCollectionEquality().hash(_ingredients),const DeepCollectionEquality().hash(_recipes));
}

@override
String toString() {
    return 'SeedDto(version: $version, kitchens: $kitchens, ingredients: $ingredients, recipes: $recipes)';
}


}

/// @nodoc
abstract mixin class _$SeedDtoCopyWith<$Res> implements $SeedDtoCopyWith<$Res> {
  factory _$SeedDtoCopyWith(_SeedDto value, $Res Function(_SeedDto) _then) = __$SeedDtoCopyWithImpl;
@override @useResult
$Res call({
 int version, List<KitchenDto> kitchens, List<IngredientDto> ingredients, List<RecipeDto> recipes
});




}
/// @nodoc
class __$SeedDtoCopyWithImpl<$Res>
    implements _$SeedDtoCopyWith<$Res> {
  __$SeedDtoCopyWithImpl(this._self, this._then);

  final _SeedDto _self;
  final $Res Function(_SeedDto) _then;

/// Create a copy of SeedDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,Object? kitchens = null,Object? ingredients = null,Object? recipes = null,}) {
  return _then(_SeedDto(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,kitchens: null == kitchens ? _self._kitchens : kitchens // ignore: cast_nullable_to_non_nullable
as List<KitchenDto>,ingredients: null == ingredients ? _self._ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<IngredientDto>,recipes: null == recipes ? _self._recipes : recipes // ignore: cast_nullable_to_non_nullable
as List<RecipeDto>,
  ));
}


}

// dart format on
