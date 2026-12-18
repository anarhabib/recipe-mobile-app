// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'basket_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BasketItem {

 String get recipeId; Ingredient get ingredient;/// In the ingredient's unit, for the servings in the basket.
 double get amount; bool get isBought;
/// Create a copy of BasketItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BasketItemCopyWith<BasketItem> get copyWith => _$BasketItemCopyWithImpl<BasketItem>(this as BasketItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BasketItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BasketItem&&(identical(other.recipeId, _this.recipeId) || other.recipeId == _this.recipeId)&&(identical(other.ingredient, _this.ingredient) || other.ingredient == _this.ingredient)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.isBought, _this.isBought) || other.isBought == _this.isBought));
}


@override
int get hashCode {
  final _this = this as BasketItem;
  return Object.hash(runtimeType,_this.recipeId,_this.ingredient,_this.amount,_this.isBought);
}

@override
String toString() {
  final _this = this as BasketItem;
  return 'BasketItem(recipeId: ${_this.recipeId}, ingredient: ${_this.ingredient}, amount: ${_this.amount}, isBought: ${_this.isBought})';
}


}

/// @nodoc
abstract mixin class $BasketItemCopyWith<$Res>  {
  factory $BasketItemCopyWith(BasketItem value, $Res Function(BasketItem) _then) = _$BasketItemCopyWithImpl;
@useResult
$Res call({
 String recipeId, Ingredient ingredient, double amount, bool isBought
});


$IngredientCopyWith<$Res> get ingredient;

}
/// @nodoc
class _$BasketItemCopyWithImpl<$Res>
    implements $BasketItemCopyWith<$Res> {
  _$BasketItemCopyWithImpl(this._self, this._then);

  final BasketItem _self;
  final $Res Function(BasketItem) _then;

/// Create a copy of BasketItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? recipeId = null,Object? ingredient = null,Object? amount = null,Object? isBought = null,}) {
  return _then(BasketItem(
recipeId: null == recipeId ? _self.recipeId : recipeId // ignore: cast_nullable_to_non_nullable
as String,ingredient: null == ingredient ? _self.ingredient : ingredient // ignore: cast_nullable_to_non_nullable
as Ingredient,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,isBought: null == isBought ? _self.isBought : isBought // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of BasketItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IngredientCopyWith<$Res> get ingredient {
  
  return $IngredientCopyWith<$Res>(_self.ingredient, (value) {
    return _then(_self.copyWith(ingredient: value));
  });
}
}


/// Adds pattern-matching-related methods to [BasketItem].
extension BasketItemPatterns on BasketItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BasketItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BasketItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BasketItem value)  $default,){
final _that = this;
switch (_that) {
case _BasketItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BasketItem value)?  $default,){
final _that = this;
switch (_that) {
case _BasketItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String recipeId,  Ingredient ingredient,  double amount,  bool isBought)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BasketItem() when $default != null:
return $default(_that.recipeId,_that.ingredient,_that.amount,_that.isBought);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String recipeId,  Ingredient ingredient,  double amount,  bool isBought)  $default,) {final _that = this;
switch (_that) {
case _BasketItem():
return $default(_that.recipeId,_that.ingredient,_that.amount,_that.isBought);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String recipeId,  Ingredient ingredient,  double amount,  bool isBought)?  $default,) {final _that = this;
switch (_that) {
case _BasketItem() when $default != null:
return $default(_that.recipeId,_that.ingredient,_that.amount,_that.isBought);case _:
  return null;

}
}

}

/// @nodoc


class _BasketItem implements BasketItem {
  const _BasketItem({required this.recipeId, required this.ingredient, required this.amount, this.isBought = false});
  

@override final  String recipeId;
@override final  Ingredient ingredient;
/// In the ingredient's unit, for the servings in the basket.
@override final  double amount;
@override@JsonKey() final  bool isBought;

/// Create a copy of BasketItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BasketItemCopyWith<_BasketItem> get copyWith => __$BasketItemCopyWithImpl<_BasketItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BasketItem&&(identical(other.recipeId, recipeId) || other.recipeId == recipeId)&&(identical(other.ingredient, ingredient) || other.ingredient == ingredient)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.isBought, isBought) || other.isBought == isBought));
}


@override
int get hashCode {
    return Object.hash(runtimeType,recipeId,ingredient,amount,isBought);
}

@override
String toString() {
    return 'BasketItem(recipeId: $recipeId, ingredient: $ingredient, amount: $amount, isBought: $isBought)';
}


}

/// @nodoc
abstract mixin class _$BasketItemCopyWith<$Res> implements $BasketItemCopyWith<$Res> {
  factory _$BasketItemCopyWith(_BasketItem value, $Res Function(_BasketItem) _then) = __$BasketItemCopyWithImpl;
@override @useResult
$Res call({
 String recipeId, Ingredient ingredient, double amount, bool isBought
});


@override $IngredientCopyWith<$Res> get ingredient;

}
/// @nodoc
class __$BasketItemCopyWithImpl<$Res>
    implements _$BasketItemCopyWith<$Res> {
  __$BasketItemCopyWithImpl(this._self, this._then);

  final _BasketItem _self;
  final $Res Function(_BasketItem) _then;

/// Create a copy of BasketItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? recipeId = null,Object? ingredient = null,Object? amount = null,Object? isBought = null,}) {
  return _then(_BasketItem(
recipeId: null == recipeId ? _self.recipeId : recipeId // ignore: cast_nullable_to_non_nullable
as String,ingredient: null == ingredient ? _self.ingredient : ingredient // ignore: cast_nullable_to_non_nullable
as Ingredient,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,isBought: null == isBought ? _self.isBought : isBought // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of BasketItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IngredientCopyWith<$Res> get ingredient {
  
  return $IngredientCopyWith<$Res>(_self.ingredient, (value) {
    return _then(_self.copyWith(ingredient: value));
  });
}
}

// dart format on
