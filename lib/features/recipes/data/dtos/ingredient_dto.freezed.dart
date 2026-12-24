// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ingredient_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$IngredientDto {

 String get id; LocalizedText get name; String get unit; double get gramsPerUnit;@JsonKey(name: 'calories_per_100g') double get caloriesPer100g; double get protein; double get carbs; double get fat; double get fiber; String get color; String get icon; double? get saturates; double? get sugars; double? get salt; String? get foodGroup; SoldDto? get sold; bool get isApproximate; List<String>? get allergens; List<String>? get mayContain;
/// Create a copy of IngredientDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IngredientDtoCopyWith<IngredientDto> get copyWith => _$IngredientDtoCopyWithImpl<IngredientDto>(this as IngredientDto, _$identity);

  /// Serializes this IngredientDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as IngredientDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IngredientDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.gramsPerUnit, _this.gramsPerUnit) || other.gramsPerUnit == _this.gramsPerUnit)&&(identical(other.caloriesPer100g, _this.caloriesPer100g) || other.caloriesPer100g == _this.caloriesPer100g)&&(identical(other.protein, _this.protein) || other.protein == _this.protein)&&(identical(other.carbs, _this.carbs) || other.carbs == _this.carbs)&&(identical(other.fat, _this.fat) || other.fat == _this.fat)&&(identical(other.fiber, _this.fiber) || other.fiber == _this.fiber)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.saturates, _this.saturates) || other.saturates == _this.saturates)&&(identical(other.sugars, _this.sugars) || other.sugars == _this.sugars)&&(identical(other.salt, _this.salt) || other.salt == _this.salt)&&(identical(other.foodGroup, _this.foodGroup) || other.foodGroup == _this.foodGroup)&&(identical(other.sold, _this.sold) || other.sold == _this.sold)&&(identical(other.isApproximate, _this.isApproximate) || other.isApproximate == _this.isApproximate)&&const DeepCollectionEquality().equals(other.allergens, _this.allergens)&&const DeepCollectionEquality().equals(other.mayContain, _this.mayContain));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as IngredientDto;
  return Object.hashAll([runtimeType,_this.id,_this.name,_this.unit,_this.gramsPerUnit,_this.caloriesPer100g,_this.protein,_this.carbs,_this.fat,_this.fiber,_this.color,_this.icon,_this.saturates,_this.sugars,_this.salt,_this.foodGroup,_this.sold,_this.isApproximate,const DeepCollectionEquality().hash(_this.allergens),const DeepCollectionEquality().hash(_this.mayContain)]);
}

@override
String toString() {
  final _this = this as IngredientDto;
  return 'IngredientDto(id: ${_this.id}, name: ${_this.name}, unit: ${_this.unit}, gramsPerUnit: ${_this.gramsPerUnit}, caloriesPer100g: ${_this.caloriesPer100g}, protein: ${_this.protein}, carbs: ${_this.carbs}, fat: ${_this.fat}, fiber: ${_this.fiber}, color: ${_this.color}, icon: ${_this.icon}, saturates: ${_this.saturates}, sugars: ${_this.sugars}, salt: ${_this.salt}, foodGroup: ${_this.foodGroup}, sold: ${_this.sold}, isApproximate: ${_this.isApproximate}, allergens: ${_this.allergens}, mayContain: ${_this.mayContain})';
}


}

/// @nodoc
abstract mixin class $IngredientDtoCopyWith<$Res>  {
  factory $IngredientDtoCopyWith(IngredientDto value, $Res Function(IngredientDto) _then) = _$IngredientDtoCopyWithImpl;
@useResult
$Res call({
 String id, LocalizedText name, String unit, double gramsPerUnit,@JsonKey(name: 'calories_per_100g') double caloriesPer100g, double protein, double carbs, double fat, double fiber, String color, String icon, double? saturates, double? sugars, double? salt, String? foodGroup, SoldDto? sold, bool isApproximate, List<String>? allergens, List<String>? mayContain
});


$LocalizedTextCopyWith<$Res> get name;$SoldDtoCopyWith<$Res>? get sold;

}
/// @nodoc
class _$IngredientDtoCopyWithImpl<$Res>
    implements $IngredientDtoCopyWith<$Res> {
  _$IngredientDtoCopyWithImpl(this._self, this._then);

  final IngredientDto _self;
  final $Res Function(IngredientDto) _then;

/// Create a copy of IngredientDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? unit = null,Object? gramsPerUnit = null,Object? caloriesPer100g = null,Object? protein = null,Object? carbs = null,Object? fat = null,Object? fiber = null,Object? color = null,Object? icon = null,Object? saturates = freezed,Object? sugars = freezed,Object? salt = freezed,Object? foodGroup = freezed,Object? sold = freezed,Object? isApproximate = null,Object? allergens = freezed,Object? mayContain = freezed,}) {
  return _then(IngredientDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as LocalizedText,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,gramsPerUnit: null == gramsPerUnit ? _self.gramsPerUnit : gramsPerUnit // ignore: cast_nullable_to_non_nullable
as double,caloriesPer100g: null == caloriesPer100g ? _self.caloriesPer100g : caloriesPer100g // ignore: cast_nullable_to_non_nullable
as double,protein: null == protein ? _self.protein : protein // ignore: cast_nullable_to_non_nullable
as double,carbs: null == carbs ? _self.carbs : carbs // ignore: cast_nullable_to_non_nullable
as double,fat: null == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as double,fiber: null == fiber ? _self.fiber : fiber // ignore: cast_nullable_to_non_nullable
as double,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,saturates: freezed == saturates ? _self.saturates : saturates // ignore: cast_nullable_to_non_nullable
as double?,sugars: freezed == sugars ? _self.sugars : sugars // ignore: cast_nullable_to_non_nullable
as double?,salt: freezed == salt ? _self.salt : salt // ignore: cast_nullable_to_non_nullable
as double?,foodGroup: freezed == foodGroup ? _self.foodGroup : foodGroup // ignore: cast_nullable_to_non_nullable
as String?,sold: freezed == sold ? _self.sold : sold // ignore: cast_nullable_to_non_nullable
as SoldDto?,isApproximate: null == isApproximate ? _self.isApproximate : isApproximate // ignore: cast_nullable_to_non_nullable
as bool,allergens: freezed == allergens ? _self.allergens : allergens // ignore: cast_nullable_to_non_nullable
as List<String>?,mayContain: freezed == mayContain ? _self.mayContain : mayContain // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}
/// Create a copy of IngredientDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get name {
  
  return $LocalizedTextCopyWith<$Res>(_self.name, (value) {
    return _then(_self.copyWith(name: value));
  });
}/// Create a copy of IngredientDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SoldDtoCopyWith<$Res>? get sold {
    if (_self.sold == null) {
    return null;
  }

  return $SoldDtoCopyWith<$Res>(_self.sold!, (value) {
    return _then(_self.copyWith(sold: value));
  });
}
}


/// Adds pattern-matching-related methods to [IngredientDto].
extension IngredientDtoPatterns on IngredientDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IngredientDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IngredientDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IngredientDto value)  $default,){
final _that = this;
switch (_that) {
case _IngredientDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IngredientDto value)?  $default,){
final _that = this;
switch (_that) {
case _IngredientDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  LocalizedText name,  String unit,  double gramsPerUnit, @JsonKey(name: 'calories_per_100g')  double caloriesPer100g,  double protein,  double carbs,  double fat,  double fiber,  String color,  String icon,  double? saturates,  double? sugars,  double? salt,  String? foodGroup,  SoldDto? sold,  bool isApproximate,  List<String>? allergens,  List<String>? mayContain)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IngredientDto() when $default != null:
return $default(_that.id,_that.name,_that.unit,_that.gramsPerUnit,_that.caloriesPer100g,_that.protein,_that.carbs,_that.fat,_that.fiber,_that.color,_that.icon,_that.saturates,_that.sugars,_that.salt,_that.foodGroup,_that.sold,_that.isApproximate,_that.allergens,_that.mayContain);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  LocalizedText name,  String unit,  double gramsPerUnit, @JsonKey(name: 'calories_per_100g')  double caloriesPer100g,  double protein,  double carbs,  double fat,  double fiber,  String color,  String icon,  double? saturates,  double? sugars,  double? salt,  String? foodGroup,  SoldDto? sold,  bool isApproximate,  List<String>? allergens,  List<String>? mayContain)  $default,) {final _that = this;
switch (_that) {
case _IngredientDto():
return $default(_that.id,_that.name,_that.unit,_that.gramsPerUnit,_that.caloriesPer100g,_that.protein,_that.carbs,_that.fat,_that.fiber,_that.color,_that.icon,_that.saturates,_that.sugars,_that.salt,_that.foodGroup,_that.sold,_that.isApproximate,_that.allergens,_that.mayContain);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  LocalizedText name,  String unit,  double gramsPerUnit, @JsonKey(name: 'calories_per_100g')  double caloriesPer100g,  double protein,  double carbs,  double fat,  double fiber,  String color,  String icon,  double? saturates,  double? sugars,  double? salt,  String? foodGroup,  SoldDto? sold,  bool isApproximate,  List<String>? allergens,  List<String>? mayContain)?  $default,) {final _that = this;
switch (_that) {
case _IngredientDto() when $default != null:
return $default(_that.id,_that.name,_that.unit,_that.gramsPerUnit,_that.caloriesPer100g,_that.protein,_that.carbs,_that.fat,_that.fiber,_that.color,_that.icon,_that.saturates,_that.sugars,_that.salt,_that.foodGroup,_that.sold,_that.isApproximate,_that.allergens,_that.mayContain);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IngredientDto extends IngredientDto {
  const _IngredientDto({required this.id, required this.name, required this.unit, required this.gramsPerUnit, @JsonKey(name: 'calories_per_100g') required this.caloriesPer100g, required this.protein, required this.carbs, required this.fat, required this.fiber, required this.color, required this.icon, this.saturates, this.sugars, this.salt, this.foodGroup, this.sold, this.isApproximate = false,  List<String>? allergens,  List<String>? mayContain}): _allergens = allergens,_mayContain = mayContain,super._();
  factory _IngredientDto.fromJson(Map<String, dynamic> json) => _$IngredientDtoFromJson(json);

@override final  String id;
@override final  LocalizedText name;
@override final  String unit;
@override final  double gramsPerUnit;
@override@JsonKey(name: 'calories_per_100g') final  double caloriesPer100g;
@override final  double protein;
@override final  double carbs;
@override final  double fat;
@override final  double fiber;
@override final  String color;
@override final  String icon;
@override final  double? saturates;
@override final  double? sugars;
@override final  double? salt;
@override final  String? foodGroup;
@override final  SoldDto? sold;
@override@JsonKey() final  bool isApproximate;
 final  List<String>? _allergens;
@override List<String>? get allergens {
  final value = _allergens;
  if (value == null) return null;
  if (_allergens is EqualUnmodifiableListView) return _allergens;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _mayContain;
@override List<String>? get mayContain {
  final value = _mayContain;
  if (value == null) return null;
  if (_mayContain is EqualUnmodifiableListView) return _mayContain;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of IngredientDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IngredientDtoCopyWith<_IngredientDto> get copyWith => __$IngredientDtoCopyWithImpl<_IngredientDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IngredientDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IngredientDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.gramsPerUnit, gramsPerUnit) || other.gramsPerUnit == gramsPerUnit)&&(identical(other.caloriesPer100g, caloriesPer100g) || other.caloriesPer100g == caloriesPer100g)&&(identical(other.protein, protein) || other.protein == protein)&&(identical(other.carbs, carbs) || other.carbs == carbs)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.fiber, fiber) || other.fiber == fiber)&&(identical(other.color, color) || other.color == color)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.saturates, saturates) || other.saturates == saturates)&&(identical(other.sugars, sugars) || other.sugars == sugars)&&(identical(other.salt, salt) || other.salt == salt)&&(identical(other.foodGroup, foodGroup) || other.foodGroup == foodGroup)&&(identical(other.sold, sold) || other.sold == sold)&&(identical(other.isApproximate, isApproximate) || other.isApproximate == isApproximate)&&const DeepCollectionEquality().equals(other.allergens, _allergens)&&const DeepCollectionEquality().equals(other.mayContain, _mayContain));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,name,unit,gramsPerUnit,caloriesPer100g,protein,carbs,fat,fiber,color,icon,saturates,sugars,salt,foodGroup,sold,isApproximate,const DeepCollectionEquality().hash(_allergens),const DeepCollectionEquality().hash(_mayContain)]);
}

@override
String toString() {
    return 'IngredientDto(id: $id, name: $name, unit: $unit, gramsPerUnit: $gramsPerUnit, caloriesPer100g: $caloriesPer100g, protein: $protein, carbs: $carbs, fat: $fat, fiber: $fiber, color: $color, icon: $icon, saturates: $saturates, sugars: $sugars, salt: $salt, foodGroup: $foodGroup, sold: $sold, isApproximate: $isApproximate, allergens: $allergens, mayContain: $mayContain)';
}


}

/// @nodoc
abstract mixin class _$IngredientDtoCopyWith<$Res> implements $IngredientDtoCopyWith<$Res> {
  factory _$IngredientDtoCopyWith(_IngredientDto value, $Res Function(_IngredientDto) _then) = __$IngredientDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, LocalizedText name, String unit, double gramsPerUnit,@JsonKey(name: 'calories_per_100g') double caloriesPer100g, double protein, double carbs, double fat, double fiber, String color, String icon, double? saturates, double? sugars, double? salt, String? foodGroup, SoldDto? sold, bool isApproximate, List<String>? allergens, List<String>? mayContain
});


@override $LocalizedTextCopyWith<$Res> get name;@override $SoldDtoCopyWith<$Res>? get sold;

}
/// @nodoc
class __$IngredientDtoCopyWithImpl<$Res>
    implements _$IngredientDtoCopyWith<$Res> {
  __$IngredientDtoCopyWithImpl(this._self, this._then);

  final _IngredientDto _self;
  final $Res Function(_IngredientDto) _then;

/// Create a copy of IngredientDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? unit = null,Object? gramsPerUnit = null,Object? caloriesPer100g = null,Object? protein = null,Object? carbs = null,Object? fat = null,Object? fiber = null,Object? color = null,Object? icon = null,Object? saturates = freezed,Object? sugars = freezed,Object? salt = freezed,Object? foodGroup = freezed,Object? sold = freezed,Object? isApproximate = null,Object? allergens = freezed,Object? mayContain = freezed,}) {
  return _then(_IngredientDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as LocalizedText,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,gramsPerUnit: null == gramsPerUnit ? _self.gramsPerUnit : gramsPerUnit // ignore: cast_nullable_to_non_nullable
as double,caloriesPer100g: null == caloriesPer100g ? _self.caloriesPer100g : caloriesPer100g // ignore: cast_nullable_to_non_nullable
as double,protein: null == protein ? _self.protein : protein // ignore: cast_nullable_to_non_nullable
as double,carbs: null == carbs ? _self.carbs : carbs // ignore: cast_nullable_to_non_nullable
as double,fat: null == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as double,fiber: null == fiber ? _self.fiber : fiber // ignore: cast_nullable_to_non_nullable
as double,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,saturates: freezed == saturates ? _self.saturates : saturates // ignore: cast_nullable_to_non_nullable
as double?,sugars: freezed == sugars ? _self.sugars : sugars // ignore: cast_nullable_to_non_nullable
as double?,salt: freezed == salt ? _self.salt : salt // ignore: cast_nullable_to_non_nullable
as double?,foodGroup: freezed == foodGroup ? _self.foodGroup : foodGroup // ignore: cast_nullable_to_non_nullable
as String?,sold: freezed == sold ? _self.sold : sold // ignore: cast_nullable_to_non_nullable
as SoldDto?,isApproximate: null == isApproximate ? _self.isApproximate : isApproximate // ignore: cast_nullable_to_non_nullable
as bool,allergens: freezed == allergens ? _self._allergens : allergens // ignore: cast_nullable_to_non_nullable
as List<String>?,mayContain: freezed == mayContain ? _self._mayContain : mayContain // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

/// Create a copy of IngredientDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get name {
  
  return $LocalizedTextCopyWith<$Res>(_self.name, (value) {
    return _then(_self.copyWith(name: value));
  });
}/// Create a copy of IngredientDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SoldDtoCopyWith<$Res>? get sold {
    if (_self.sold == null) {
    return null;
  }

  return $SoldDtoCopyWith<$Res>(_self.sold!, (value) {
    return _then(_self.copyWith(sold: value));
  });
}
}

// dart format on
