// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'food_preferences.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FoodPreferences {

 Set<Allergen> get allergens;/// Single ingredients to leave out, by id.
 Set<String> get ingredientIds;/// World kitchens the user picked, by id.
 Set<String> get kitchenIds;/// Whether only the picked kitchens are wanted. When false the picked
/// ones are left out.
 bool get onlyKitchens;/// Whether a dish that only may have a picked allergen is hidden. When
/// false it is shown with a warning.
 bool get hidesUncertain;
/// Create a copy of FoodPreferences
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodPreferencesCopyWith<FoodPreferences> get copyWith => _$FoodPreferencesCopyWithImpl<FoodPreferences>(this as FoodPreferences, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FoodPreferences;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodPreferences&&const DeepCollectionEquality().equals(other.allergens, _this.allergens)&&const DeepCollectionEquality().equals(other.ingredientIds, _this.ingredientIds)&&const DeepCollectionEquality().equals(other.kitchenIds, _this.kitchenIds)&&(identical(other.onlyKitchens, _this.onlyKitchens) || other.onlyKitchens == _this.onlyKitchens)&&(identical(other.hidesUncertain, _this.hidesUncertain) || other.hidesUncertain == _this.hidesUncertain));
}


@override
int get hashCode {
  final _this = this as FoodPreferences;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.allergens),const DeepCollectionEquality().hash(_this.ingredientIds),const DeepCollectionEquality().hash(_this.kitchenIds),_this.onlyKitchens,_this.hidesUncertain);
}

@override
String toString() {
  final _this = this as FoodPreferences;
  return 'FoodPreferences(allergens: ${_this.allergens}, ingredientIds: ${_this.ingredientIds}, kitchenIds: ${_this.kitchenIds}, onlyKitchens: ${_this.onlyKitchens}, hidesUncertain: ${_this.hidesUncertain})';
}


}

/// @nodoc
abstract mixin class $FoodPreferencesCopyWith<$Res>  {
  factory $FoodPreferencesCopyWith(FoodPreferences value, $Res Function(FoodPreferences) _then) = _$FoodPreferencesCopyWithImpl;
@useResult
$Res call({
 Set<Allergen> allergens, Set<String> ingredientIds, Set<String> kitchenIds, bool onlyKitchens, bool hidesUncertain
});




}
/// @nodoc
class _$FoodPreferencesCopyWithImpl<$Res>
    implements $FoodPreferencesCopyWith<$Res> {
  _$FoodPreferencesCopyWithImpl(this._self, this._then);

  final FoodPreferences _self;
  final $Res Function(FoodPreferences) _then;

/// Create a copy of FoodPreferences
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allergens = null,Object? ingredientIds = null,Object? kitchenIds = null,Object? onlyKitchens = null,Object? hidesUncertain = null,}) {
  return _then(FoodPreferences(
allergens: null == allergens ? _self.allergens : allergens // ignore: cast_nullable_to_non_nullable
as Set<Allergen>,ingredientIds: null == ingredientIds ? _self.ingredientIds : ingredientIds // ignore: cast_nullable_to_non_nullable
as Set<String>,kitchenIds: null == kitchenIds ? _self.kitchenIds : kitchenIds // ignore: cast_nullable_to_non_nullable
as Set<String>,onlyKitchens: null == onlyKitchens ? _self.onlyKitchens : onlyKitchens // ignore: cast_nullable_to_non_nullable
as bool,hidesUncertain: null == hidesUncertain ? _self.hidesUncertain : hidesUncertain // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodPreferences].
extension FoodPreferencesPatterns on FoodPreferences {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodPreferences value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodPreferences() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodPreferences value)  $default,){
final _that = this;
switch (_that) {
case _FoodPreferences():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodPreferences value)?  $default,){
final _that = this;
switch (_that) {
case _FoodPreferences() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Set<Allergen> allergens,  Set<String> ingredientIds,  Set<String> kitchenIds,  bool onlyKitchens,  bool hidesUncertain)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodPreferences() when $default != null:
return $default(_that.allergens,_that.ingredientIds,_that.kitchenIds,_that.onlyKitchens,_that.hidesUncertain);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Set<Allergen> allergens,  Set<String> ingredientIds,  Set<String> kitchenIds,  bool onlyKitchens,  bool hidesUncertain)  $default,) {final _that = this;
switch (_that) {
case _FoodPreferences():
return $default(_that.allergens,_that.ingredientIds,_that.kitchenIds,_that.onlyKitchens,_that.hidesUncertain);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Set<Allergen> allergens,  Set<String> ingredientIds,  Set<String> kitchenIds,  bool onlyKitchens,  bool hidesUncertain)?  $default,) {final _that = this;
switch (_that) {
case _FoodPreferences() when $default != null:
return $default(_that.allergens,_that.ingredientIds,_that.kitchenIds,_that.onlyKitchens,_that.hidesUncertain);case _:
  return null;

}
}

}

/// @nodoc


class _FoodPreferences extends FoodPreferences {
  const _FoodPreferences({ Set<Allergen> allergens = const <Allergen>{},  Set<String> ingredientIds = const <String>{},  Set<String> kitchenIds = const <String>{}, this.onlyKitchens = false, this.hidesUncertain = true}): _allergens = allergens,_ingredientIds = ingredientIds,_kitchenIds = kitchenIds,super._();
  

 final  Set<Allergen> _allergens;
@override@JsonKey() Set<Allergen> get allergens {
  if (_allergens is EqualUnmodifiableSetView) return _allergens;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_allergens);
}

/// Single ingredients to leave out, by id.
 final  Set<String> _ingredientIds;
/// Single ingredients to leave out, by id.
@override@JsonKey() Set<String> get ingredientIds {
  if (_ingredientIds is EqualUnmodifiableSetView) return _ingredientIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_ingredientIds);
}

/// World kitchens the user picked, by id.
 final  Set<String> _kitchenIds;
/// World kitchens the user picked, by id.
@override@JsonKey() Set<String> get kitchenIds {
  if (_kitchenIds is EqualUnmodifiableSetView) return _kitchenIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_kitchenIds);
}

/// Whether only the picked kitchens are wanted. When false the picked
/// ones are left out.
@override@JsonKey() final  bool onlyKitchens;
/// Whether a dish that only may have a picked allergen is hidden. When
/// false it is shown with a warning.
@override@JsonKey() final  bool hidesUncertain;

/// Create a copy of FoodPreferences
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodPreferencesCopyWith<_FoodPreferences> get copyWith => __$FoodPreferencesCopyWithImpl<_FoodPreferences>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodPreferences&&const DeepCollectionEquality().equals(other.allergens, _allergens)&&const DeepCollectionEquality().equals(other.ingredientIds, _ingredientIds)&&const DeepCollectionEquality().equals(other.kitchenIds, _kitchenIds)&&(identical(other.onlyKitchens, onlyKitchens) || other.onlyKitchens == onlyKitchens)&&(identical(other.hidesUncertain, hidesUncertain) || other.hidesUncertain == hidesUncertain));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_allergens),const DeepCollectionEquality().hash(_ingredientIds),const DeepCollectionEquality().hash(_kitchenIds),onlyKitchens,hidesUncertain);
}

@override
String toString() {
    return 'FoodPreferences(allergens: $allergens, ingredientIds: $ingredientIds, kitchenIds: $kitchenIds, onlyKitchens: $onlyKitchens, hidesUncertain: $hidesUncertain)';
}


}

/// @nodoc
abstract mixin class _$FoodPreferencesCopyWith<$Res> implements $FoodPreferencesCopyWith<$Res> {
  factory _$FoodPreferencesCopyWith(_FoodPreferences value, $Res Function(_FoodPreferences) _then) = __$FoodPreferencesCopyWithImpl;
@override @useResult
$Res call({
 Set<Allergen> allergens, Set<String> ingredientIds, Set<String> kitchenIds, bool onlyKitchens, bool hidesUncertain
});




}
/// @nodoc
class __$FoodPreferencesCopyWithImpl<$Res>
    implements _$FoodPreferencesCopyWith<$Res> {
  __$FoodPreferencesCopyWithImpl(this._self, this._then);

  final _FoodPreferences _self;
  final $Res Function(_FoodPreferences) _then;

/// Create a copy of FoodPreferences
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allergens = null,Object? ingredientIds = null,Object? kitchenIds = null,Object? onlyKitchens = null,Object? hidesUncertain = null,}) {
  return _then(_FoodPreferences(
allergens: null == allergens ? _self._allergens : allergens // ignore: cast_nullable_to_non_nullable
as Set<Allergen>,ingredientIds: null == ingredientIds ? _self._ingredientIds : ingredientIds // ignore: cast_nullable_to_non_nullable
as Set<String>,kitchenIds: null == kitchenIds ? _self._kitchenIds : kitchenIds // ignore: cast_nullable_to_non_nullable
as Set<String>,onlyKitchens: null == onlyKitchens ? _self.onlyKitchens : onlyKitchens // ignore: cast_nullable_to_non_nullable
as bool,hidesUncertain: null == hidesUncertain ? _self.hidesUncertain : hidesUncertain // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
