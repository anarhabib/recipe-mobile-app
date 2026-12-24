// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ingredient.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Ingredient {

 String get id; LocalizedText get name; IngredientUnit get unit;/// How many grams one [unit] weighs: 50 for a sheet of lavash, 1 when
/// the unit is grams. Nutrition needs grams.
 double get gramsPerUnit;/// Energy and nutrients in 100 g.
 Nutrition get nutritionPer100g;/// The tint behind the ingredient's icon, as ARGB (`0xFFRRGGBB`).
 int get color; IngredientIcon get icon;/// For `HealthyCheck`. Null when it isn't known.
 HealthFacts? get healthPer100g;/// How a market sells it. Null when no real pack size is known yet.
 SoldAs? get sold;/// True when USDA doesn't have it and its numbers are a similar food's,
/// so every number made from it is shown with ≈.
 bool get isApproximate;/// The allergens it always has. Null when nobody has looked, which is
/// never the same as none.
 Set<Allergen>? get allergens;/// The allergens that only some brands of it have.
 Set<Allergen> get mayContain;
/// Create a copy of Ingredient
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IngredientCopyWith<Ingredient> get copyWith => _$IngredientCopyWithImpl<Ingredient>(this as Ingredient, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Ingredient;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Ingredient&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.gramsPerUnit, _this.gramsPerUnit) || other.gramsPerUnit == _this.gramsPerUnit)&&(identical(other.nutritionPer100g, _this.nutritionPer100g) || other.nutritionPer100g == _this.nutritionPer100g)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.healthPer100g, _this.healthPer100g) || other.healthPer100g == _this.healthPer100g)&&(identical(other.sold, _this.sold) || other.sold == _this.sold)&&(identical(other.isApproximate, _this.isApproximate) || other.isApproximate == _this.isApproximate)&&const DeepCollectionEquality().equals(other.allergens, _this.allergens)&&const DeepCollectionEquality().equals(other.mayContain, _this.mayContain));
}


@override
int get hashCode {
  final _this = this as Ingredient;
  return Object.hash(runtimeType,_this.id,_this.name,_this.unit,_this.gramsPerUnit,_this.nutritionPer100g,_this.color,_this.icon,_this.healthPer100g,_this.sold,_this.isApproximate,const DeepCollectionEquality().hash(_this.allergens),const DeepCollectionEquality().hash(_this.mayContain));
}

@override
String toString() {
  final _this = this as Ingredient;
  return 'Ingredient(id: ${_this.id}, name: ${_this.name}, unit: ${_this.unit}, gramsPerUnit: ${_this.gramsPerUnit}, nutritionPer100g: ${_this.nutritionPer100g}, color: ${_this.color}, icon: ${_this.icon}, healthPer100g: ${_this.healthPer100g}, sold: ${_this.sold}, isApproximate: ${_this.isApproximate}, allergens: ${_this.allergens}, mayContain: ${_this.mayContain})';
}


}

/// @nodoc
abstract mixin class $IngredientCopyWith<$Res>  {
  factory $IngredientCopyWith(Ingredient value, $Res Function(Ingredient) _then) = _$IngredientCopyWithImpl;
@useResult
$Res call({
 String id, LocalizedText name, IngredientUnit unit, double gramsPerUnit, Nutrition nutritionPer100g, int color, IngredientIcon icon, HealthFacts? healthPer100g, SoldAs? sold, bool isApproximate, Set<Allergen>? allergens, Set<Allergen> mayContain
});


$LocalizedTextCopyWith<$Res> get name;$NutritionCopyWith<$Res> get nutritionPer100g;$HealthFactsCopyWith<$Res>? get healthPer100g;$SoldAsCopyWith<$Res>? get sold;

}
/// @nodoc
class _$IngredientCopyWithImpl<$Res>
    implements $IngredientCopyWith<$Res> {
  _$IngredientCopyWithImpl(this._self, this._then);

  final Ingredient _self;
  final $Res Function(Ingredient) _then;

/// Create a copy of Ingredient
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? unit = null,Object? gramsPerUnit = null,Object? nutritionPer100g = null,Object? color = null,Object? icon = null,Object? healthPer100g = freezed,Object? sold = freezed,Object? isApproximate = null,Object? allergens = freezed,Object? mayContain = null,}) {
  return _then(Ingredient(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as LocalizedText,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as IngredientUnit,gramsPerUnit: null == gramsPerUnit ? _self.gramsPerUnit : gramsPerUnit // ignore: cast_nullable_to_non_nullable
as double,nutritionPer100g: null == nutritionPer100g ? _self.nutritionPer100g : nutritionPer100g // ignore: cast_nullable_to_non_nullable
as Nutrition,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as IngredientIcon,healthPer100g: freezed == healthPer100g ? _self.healthPer100g : healthPer100g // ignore: cast_nullable_to_non_nullable
as HealthFacts?,sold: freezed == sold ? _self.sold : sold // ignore: cast_nullable_to_non_nullable
as SoldAs?,isApproximate: null == isApproximate ? _self.isApproximate : isApproximate // ignore: cast_nullable_to_non_nullable
as bool,allergens: freezed == allergens ? _self.allergens : allergens // ignore: cast_nullable_to_non_nullable
as Set<Allergen>?,mayContain: null == mayContain ? _self.mayContain : mayContain // ignore: cast_nullable_to_non_nullable
as Set<Allergen>,
  ));
}
/// Create a copy of Ingredient
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get name {
  
  return $LocalizedTextCopyWith<$Res>(_self.name, (value) {
    return _then(_self.copyWith(name: value));
  });
}/// Create a copy of Ingredient
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionCopyWith<$Res> get nutritionPer100g {
  
  return $NutritionCopyWith<$Res>(_self.nutritionPer100g, (value) {
    return _then(_self.copyWith(nutritionPer100g: value));
  });
}/// Create a copy of Ingredient
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HealthFactsCopyWith<$Res>? get healthPer100g {
    if (_self.healthPer100g == null) {
    return null;
  }

  return $HealthFactsCopyWith<$Res>(_self.healthPer100g!, (value) {
    return _then(_self.copyWith(healthPer100g: value));
  });
}/// Create a copy of Ingredient
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SoldAsCopyWith<$Res>? get sold {
    if (_self.sold == null) {
    return null;
  }

  return $SoldAsCopyWith<$Res>(_self.sold!, (value) {
    return _then(_self.copyWith(sold: value));
  });
}
}


/// Adds pattern-matching-related methods to [Ingredient].
extension IngredientPatterns on Ingredient {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Ingredient value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Ingredient() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Ingredient value)  $default,){
final _that = this;
switch (_that) {
case _Ingredient():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Ingredient value)?  $default,){
final _that = this;
switch (_that) {
case _Ingredient() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  LocalizedText name,  IngredientUnit unit,  double gramsPerUnit,  Nutrition nutritionPer100g,  int color,  IngredientIcon icon,  HealthFacts? healthPer100g,  SoldAs? sold,  bool isApproximate,  Set<Allergen>? allergens,  Set<Allergen> mayContain)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Ingredient() when $default != null:
return $default(_that.id,_that.name,_that.unit,_that.gramsPerUnit,_that.nutritionPer100g,_that.color,_that.icon,_that.healthPer100g,_that.sold,_that.isApproximate,_that.allergens,_that.mayContain);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  LocalizedText name,  IngredientUnit unit,  double gramsPerUnit,  Nutrition nutritionPer100g,  int color,  IngredientIcon icon,  HealthFacts? healthPer100g,  SoldAs? sold,  bool isApproximate,  Set<Allergen>? allergens,  Set<Allergen> mayContain)  $default,) {final _that = this;
switch (_that) {
case _Ingredient():
return $default(_that.id,_that.name,_that.unit,_that.gramsPerUnit,_that.nutritionPer100g,_that.color,_that.icon,_that.healthPer100g,_that.sold,_that.isApproximate,_that.allergens,_that.mayContain);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  LocalizedText name,  IngredientUnit unit,  double gramsPerUnit,  Nutrition nutritionPer100g,  int color,  IngredientIcon icon,  HealthFacts? healthPer100g,  SoldAs? sold,  bool isApproximate,  Set<Allergen>? allergens,  Set<Allergen> mayContain)?  $default,) {final _that = this;
switch (_that) {
case _Ingredient() when $default != null:
return $default(_that.id,_that.name,_that.unit,_that.gramsPerUnit,_that.nutritionPer100g,_that.color,_that.icon,_that.healthPer100g,_that.sold,_that.isApproximate,_that.allergens,_that.mayContain);case _:
  return null;

}
}

}

/// @nodoc


class _Ingredient extends Ingredient {
  const _Ingredient({required this.id, required this.name, required this.unit, required this.gramsPerUnit, required this.nutritionPer100g, required this.color, required this.icon, this.healthPer100g, this.sold, this.isApproximate = false,  Set<Allergen>? allergens,  Set<Allergen> mayContain = const <Allergen>{}}): _allergens = allergens,_mayContain = mayContain,super._();
  

@override final  String id;
@override final  LocalizedText name;
@override final  IngredientUnit unit;
/// How many grams one [unit] weighs: 50 for a sheet of lavash, 1 when
/// the unit is grams. Nutrition needs grams.
@override final  double gramsPerUnit;
/// Energy and nutrients in 100 g.
@override final  Nutrition nutritionPer100g;
/// The tint behind the ingredient's icon, as ARGB (`0xFFRRGGBB`).
@override final  int color;
@override final  IngredientIcon icon;
/// For `HealthyCheck`. Null when it isn't known.
@override final  HealthFacts? healthPer100g;
/// How a market sells it. Null when no real pack size is known yet.
@override final  SoldAs? sold;
/// True when USDA doesn't have it and its numbers are a similar food's,
/// so every number made from it is shown with ≈.
@override@JsonKey() final  bool isApproximate;
/// The allergens it always has. Null when nobody has looked, which is
/// never the same as none.
 final  Set<Allergen>? _allergens;
/// The allergens it always has. Null when nobody has looked, which is
/// never the same as none.
@override Set<Allergen>? get allergens {
  final value = _allergens;
  if (value == null) return null;
  if (_allergens is EqualUnmodifiableSetView) return _allergens;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(value);
}

/// The allergens that only some brands of it have.
 final  Set<Allergen> _mayContain;
/// The allergens that only some brands of it have.
@override@JsonKey() Set<Allergen> get mayContain {
  if (_mayContain is EqualUnmodifiableSetView) return _mayContain;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_mayContain);
}


/// Create a copy of Ingredient
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IngredientCopyWith<_Ingredient> get copyWith => __$IngredientCopyWithImpl<_Ingredient>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Ingredient&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.gramsPerUnit, gramsPerUnit) || other.gramsPerUnit == gramsPerUnit)&&(identical(other.nutritionPer100g, nutritionPer100g) || other.nutritionPer100g == nutritionPer100g)&&(identical(other.color, color) || other.color == color)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.healthPer100g, healthPer100g) || other.healthPer100g == healthPer100g)&&(identical(other.sold, sold) || other.sold == sold)&&(identical(other.isApproximate, isApproximate) || other.isApproximate == isApproximate)&&const DeepCollectionEquality().equals(other.allergens, _allergens)&&const DeepCollectionEquality().equals(other.mayContain, _mayContain));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,unit,gramsPerUnit,nutritionPer100g,color,icon,healthPer100g,sold,isApproximate,const DeepCollectionEquality().hash(_allergens),const DeepCollectionEquality().hash(_mayContain));
}

@override
String toString() {
    return 'Ingredient(id: $id, name: $name, unit: $unit, gramsPerUnit: $gramsPerUnit, nutritionPer100g: $nutritionPer100g, color: $color, icon: $icon, healthPer100g: $healthPer100g, sold: $sold, isApproximate: $isApproximate, allergens: $allergens, mayContain: $mayContain)';
}


}

/// @nodoc
abstract mixin class _$IngredientCopyWith<$Res> implements $IngredientCopyWith<$Res> {
  factory _$IngredientCopyWith(_Ingredient value, $Res Function(_Ingredient) _then) = __$IngredientCopyWithImpl;
@override @useResult
$Res call({
 String id, LocalizedText name, IngredientUnit unit, double gramsPerUnit, Nutrition nutritionPer100g, int color, IngredientIcon icon, HealthFacts? healthPer100g, SoldAs? sold, bool isApproximate, Set<Allergen>? allergens, Set<Allergen> mayContain
});


@override $LocalizedTextCopyWith<$Res> get name;@override $NutritionCopyWith<$Res> get nutritionPer100g;@override $HealthFactsCopyWith<$Res>? get healthPer100g;@override $SoldAsCopyWith<$Res>? get sold;

}
/// @nodoc
class __$IngredientCopyWithImpl<$Res>
    implements _$IngredientCopyWith<$Res> {
  __$IngredientCopyWithImpl(this._self, this._then);

  final _Ingredient _self;
  final $Res Function(_Ingredient) _then;

/// Create a copy of Ingredient
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? unit = null,Object? gramsPerUnit = null,Object? nutritionPer100g = null,Object? color = null,Object? icon = null,Object? healthPer100g = freezed,Object? sold = freezed,Object? isApproximate = null,Object? allergens = freezed,Object? mayContain = null,}) {
  return _then(_Ingredient(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as LocalizedText,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as IngredientUnit,gramsPerUnit: null == gramsPerUnit ? _self.gramsPerUnit : gramsPerUnit // ignore: cast_nullable_to_non_nullable
as double,nutritionPer100g: null == nutritionPer100g ? _self.nutritionPer100g : nutritionPer100g // ignore: cast_nullable_to_non_nullable
as Nutrition,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as IngredientIcon,healthPer100g: freezed == healthPer100g ? _self.healthPer100g : healthPer100g // ignore: cast_nullable_to_non_nullable
as HealthFacts?,sold: freezed == sold ? _self.sold : sold // ignore: cast_nullable_to_non_nullable
as SoldAs?,isApproximate: null == isApproximate ? _self.isApproximate : isApproximate // ignore: cast_nullable_to_non_nullable
as bool,allergens: freezed == allergens ? _self._allergens : allergens // ignore: cast_nullable_to_non_nullable
as Set<Allergen>?,mayContain: null == mayContain ? _self._mayContain : mayContain // ignore: cast_nullable_to_non_nullable
as Set<Allergen>,
  ));
}

/// Create a copy of Ingredient
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get name {
  
  return $LocalizedTextCopyWith<$Res>(_self.name, (value) {
    return _then(_self.copyWith(name: value));
  });
}/// Create a copy of Ingredient
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionCopyWith<$Res> get nutritionPer100g {
  
  return $NutritionCopyWith<$Res>(_self.nutritionPer100g, (value) {
    return _then(_self.copyWith(nutritionPer100g: value));
  });
}/// Create a copy of Ingredient
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HealthFactsCopyWith<$Res>? get healthPer100g {
    if (_self.healthPer100g == null) {
    return null;
  }

  return $HealthFactsCopyWith<$Res>(_self.healthPer100g!, (value) {
    return _then(_self.copyWith(healthPer100g: value));
  });
}/// Create a copy of Ingredient
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SoldAsCopyWith<$Res>? get sold {
    if (_self.sold == null) {
    return null;
  }

  return $SoldAsCopyWith<$Res>(_self.sold!, (value) {
    return _then(_self.copyWith(sold: value));
  });
}
}

// dart format on
