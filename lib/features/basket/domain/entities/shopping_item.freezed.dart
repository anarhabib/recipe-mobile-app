// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shopping_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ShoppingItem {

 Ingredient get ingredient;/// What the recipes need together, in the ingredient's unit, rounded for
/// the cook.
 double get needed; Purchase get purchase; List<Recipe> get recipes; bool get isBought;
/// Create a copy of ShoppingItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShoppingItemCopyWith<ShoppingItem> get copyWith => _$ShoppingItemCopyWithImpl<ShoppingItem>(this as ShoppingItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ShoppingItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShoppingItem&&(identical(other.ingredient, _this.ingredient) || other.ingredient == _this.ingredient)&&(identical(other.needed, _this.needed) || other.needed == _this.needed)&&(identical(other.purchase, _this.purchase) || other.purchase == _this.purchase)&&const DeepCollectionEquality().equals(other.recipes, _this.recipes)&&(identical(other.isBought, _this.isBought) || other.isBought == _this.isBought));
}


@override
int get hashCode {
  final _this = this as ShoppingItem;
  return Object.hash(runtimeType,_this.ingredient,_this.needed,_this.purchase,const DeepCollectionEquality().hash(_this.recipes),_this.isBought);
}

@override
String toString() {
  final _this = this as ShoppingItem;
  return 'ShoppingItem(ingredient: ${_this.ingredient}, needed: ${_this.needed}, purchase: ${_this.purchase}, recipes: ${_this.recipes}, isBought: ${_this.isBought})';
}


}

/// @nodoc
abstract mixin class $ShoppingItemCopyWith<$Res>  {
  factory $ShoppingItemCopyWith(ShoppingItem value, $Res Function(ShoppingItem) _then) = _$ShoppingItemCopyWithImpl;
@useResult
$Res call({
 Ingredient ingredient, double needed, Purchase purchase, List<Recipe> recipes, bool isBought
});


$IngredientCopyWith<$Res> get ingredient;$PurchaseCopyWith<$Res> get purchase;

}
/// @nodoc
class _$ShoppingItemCopyWithImpl<$Res>
    implements $ShoppingItemCopyWith<$Res> {
  _$ShoppingItemCopyWithImpl(this._self, this._then);

  final ShoppingItem _self;
  final $Res Function(ShoppingItem) _then;

/// Create a copy of ShoppingItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ingredient = null,Object? needed = null,Object? purchase = null,Object? recipes = null,Object? isBought = null,}) {
  return _then(ShoppingItem(
ingredient: null == ingredient ? _self.ingredient : ingredient // ignore: cast_nullable_to_non_nullable
as Ingredient,needed: null == needed ? _self.needed : needed // ignore: cast_nullable_to_non_nullable
as double,purchase: null == purchase ? _self.purchase : purchase // ignore: cast_nullable_to_non_nullable
as Purchase,recipes: null == recipes ? _self.recipes : recipes // ignore: cast_nullable_to_non_nullable
as List<Recipe>,isBought: null == isBought ? _self.isBought : isBought // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ShoppingItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IngredientCopyWith<$Res> get ingredient {
  
  return $IngredientCopyWith<$Res>(_self.ingredient, (value) {
    return _then(_self.copyWith(ingredient: value));
  });
}/// Create a copy of ShoppingItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PurchaseCopyWith<$Res> get purchase {
  
  return $PurchaseCopyWith<$Res>(_self.purchase, (value) {
    return _then(_self.copyWith(purchase: value));
  });
}
}


/// Adds pattern-matching-related methods to [ShoppingItem].
extension ShoppingItemPatterns on ShoppingItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShoppingItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShoppingItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShoppingItem value)  $default,){
final _that = this;
switch (_that) {
case _ShoppingItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShoppingItem value)?  $default,){
final _that = this;
switch (_that) {
case _ShoppingItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Ingredient ingredient,  double needed,  Purchase purchase,  List<Recipe> recipes,  bool isBought)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShoppingItem() when $default != null:
return $default(_that.ingredient,_that.needed,_that.purchase,_that.recipes,_that.isBought);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Ingredient ingredient,  double needed,  Purchase purchase,  List<Recipe> recipes,  bool isBought)  $default,) {final _that = this;
switch (_that) {
case _ShoppingItem():
return $default(_that.ingredient,_that.needed,_that.purchase,_that.recipes,_that.isBought);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Ingredient ingredient,  double needed,  Purchase purchase,  List<Recipe> recipes,  bool isBought)?  $default,) {final _that = this;
switch (_that) {
case _ShoppingItem() when $default != null:
return $default(_that.ingredient,_that.needed,_that.purchase,_that.recipes,_that.isBought);case _:
  return null;

}
}

}

/// @nodoc


class _ShoppingItem implements ShoppingItem {
  const _ShoppingItem({required this.ingredient, required this.needed, required this.purchase, required  List<Recipe> recipes, this.isBought = false}): _recipes = recipes;
  

@override final  Ingredient ingredient;
/// What the recipes need together, in the ingredient's unit, rounded for
/// the cook.
@override final  double needed;
@override final  Purchase purchase;
 final  List<Recipe> _recipes;
@override List<Recipe> get recipes {
  if (_recipes is EqualUnmodifiableListView) return _recipes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recipes);
}

@override@JsonKey() final  bool isBought;

/// Create a copy of ShoppingItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShoppingItemCopyWith<_ShoppingItem> get copyWith => __$ShoppingItemCopyWithImpl<_ShoppingItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShoppingItem&&(identical(other.ingredient, ingredient) || other.ingredient == ingredient)&&(identical(other.needed, needed) || other.needed == needed)&&(identical(other.purchase, purchase) || other.purchase == purchase)&&const DeepCollectionEquality().equals(other.recipes, _recipes)&&(identical(other.isBought, isBought) || other.isBought == isBought));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ingredient,needed,purchase,const DeepCollectionEquality().hash(_recipes),isBought);
}

@override
String toString() {
    return 'ShoppingItem(ingredient: $ingredient, needed: $needed, purchase: $purchase, recipes: $recipes, isBought: $isBought)';
}


}

/// @nodoc
abstract mixin class _$ShoppingItemCopyWith<$Res> implements $ShoppingItemCopyWith<$Res> {
  factory _$ShoppingItemCopyWith(_ShoppingItem value, $Res Function(_ShoppingItem) _then) = __$ShoppingItemCopyWithImpl;
@override @useResult
$Res call({
 Ingredient ingredient, double needed, Purchase purchase, List<Recipe> recipes, bool isBought
});


@override $IngredientCopyWith<$Res> get ingredient;@override $PurchaseCopyWith<$Res> get purchase;

}
/// @nodoc
class __$ShoppingItemCopyWithImpl<$Res>
    implements _$ShoppingItemCopyWith<$Res> {
  __$ShoppingItemCopyWithImpl(this._self, this._then);

  final _ShoppingItem _self;
  final $Res Function(_ShoppingItem) _then;

/// Create a copy of ShoppingItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ingredient = null,Object? needed = null,Object? purchase = null,Object? recipes = null,Object? isBought = null,}) {
  return _then(_ShoppingItem(
ingredient: null == ingredient ? _self.ingredient : ingredient // ignore: cast_nullable_to_non_nullable
as Ingredient,needed: null == needed ? _self.needed : needed // ignore: cast_nullable_to_non_nullable
as double,purchase: null == purchase ? _self.purchase : purchase // ignore: cast_nullable_to_non_nullable
as Purchase,recipes: null == recipes ? _self._recipes : recipes // ignore: cast_nullable_to_non_nullable
as List<Recipe>,isBought: null == isBought ? _self.isBought : isBought // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ShoppingItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IngredientCopyWith<$Res> get ingredient {
  
  return $IngredientCopyWith<$Res>(_self.ingredient, (value) {
    return _then(_self.copyWith(ingredient: value));
  });
}/// Create a copy of ShoppingItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PurchaseCopyWith<$Res> get purchase {
  
  return $PurchaseCopyWith<$Res>(_self.purchase, (value) {
    return _then(_self.copyWith(purchase: value));
  });
}
}

// dart format on
