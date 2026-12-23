// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal_dish.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MealDish {

 String get id;
/// Create a copy of MealDish
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MealDishCopyWith<MealDish> get copyWith => _$MealDishCopyWithImpl<MealDish>(this as MealDish, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MealDish;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MealDish&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as MealDish;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as MealDish;
  return 'MealDish(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $MealDishCopyWith<$Res>  {
  factory $MealDishCopyWith(MealDish value, $Res Function(MealDish) _then) = _$MealDishCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$MealDishCopyWithImpl<$Res>
    implements $MealDishCopyWith<$Res> {
  _$MealDishCopyWithImpl(this._self, this._then);

  final MealDish _self;
  final $Res Function(MealDish) _then;

/// Create a copy of MealDish
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MealDish].
extension MealDishPatterns on MealDish {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RecipeDish value)?  recipe,TResult Function( OwnDish value)?  own,TResult Function( FoodDish value)?  food,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RecipeDish() when recipe != null:
return recipe(_that);case OwnDish() when own != null:
return own(_that);case FoodDish() when food != null:
return food(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RecipeDish value)  recipe,required TResult Function( OwnDish value)  own,required TResult Function( FoodDish value)  food,}){
final _that = this;
switch (_that) {
case RecipeDish():
return recipe(_that);case OwnDish():
return own(_that);case FoodDish():
return food(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RecipeDish value)?  recipe,TResult? Function( OwnDish value)?  own,TResult? Function( FoodDish value)?  food,}){
final _that = this;
switch (_that) {
case RecipeDish() when recipe != null:
return recipe(_that);case OwnDish() when own != null:
return own(_that);case FoodDish() when food != null:
return food(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String id)?  recipe,TResult Function( String id)?  own,TResult Function( String id)?  food,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RecipeDish() when recipe != null:
return recipe(_that.id);case OwnDish() when own != null:
return own(_that.id);case FoodDish() when food != null:
return food(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String id)  recipe,required TResult Function( String id)  own,required TResult Function( String id)  food,}) {final _that = this;
switch (_that) {
case RecipeDish():
return recipe(_that.id);case OwnDish():
return own(_that.id);case FoodDish():
return food(_that.id);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String id)?  recipe,TResult? Function( String id)?  own,TResult? Function( String id)?  food,}) {final _that = this;
switch (_that) {
case RecipeDish() when recipe != null:
return recipe(_that.id);case OwnDish() when own != null:
return own(_that.id);case FoodDish() when food != null:
return food(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class RecipeDish implements MealDish {
  const RecipeDish(this.id);
  

@override final  String id;

/// Create a copy of MealDish
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeDishCopyWith<RecipeDish> get copyWith => _$RecipeDishCopyWithImpl<RecipeDish>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeDish&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'MealDish.recipe(id: $id)';
}


}

/// @nodoc
abstract mixin class $RecipeDishCopyWith<$Res> implements $MealDishCopyWith<$Res> {
  factory $RecipeDishCopyWith(RecipeDish value, $Res Function(RecipeDish) _then) = _$RecipeDishCopyWithImpl;
@override @useResult
$Res call({
 String id
});




}
/// @nodoc
class _$RecipeDishCopyWithImpl<$Res>
    implements $RecipeDishCopyWith<$Res> {
  _$RecipeDishCopyWithImpl(this._self, this._then);

  final RecipeDish _self;
  final $Res Function(RecipeDish) _then;

/// Create a copy of MealDish
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(RecipeDish(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class OwnDish implements MealDish {
  const OwnDish(this.id);
  

@override final  String id;

/// Create a copy of MealDish
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OwnDishCopyWith<OwnDish> get copyWith => _$OwnDishCopyWithImpl<OwnDish>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OwnDish&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'MealDish.own(id: $id)';
}


}

/// @nodoc
abstract mixin class $OwnDishCopyWith<$Res> implements $MealDishCopyWith<$Res> {
  factory $OwnDishCopyWith(OwnDish value, $Res Function(OwnDish) _then) = _$OwnDishCopyWithImpl;
@override @useResult
$Res call({
 String id
});




}
/// @nodoc
class _$OwnDishCopyWithImpl<$Res>
    implements $OwnDishCopyWith<$Res> {
  _$OwnDishCopyWithImpl(this._self, this._then);

  final OwnDish _self;
  final $Res Function(OwnDish) _then;

/// Create a copy of MealDish
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(OwnDish(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class FoodDish implements MealDish {
  const FoodDish(this.id);
  

@override final  String id;

/// Create a copy of MealDish
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodDishCopyWith<FoodDish> get copyWith => _$FoodDishCopyWithImpl<FoodDish>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodDish&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'MealDish.food(id: $id)';
}


}

/// @nodoc
abstract mixin class $FoodDishCopyWith<$Res> implements $MealDishCopyWith<$Res> {
  factory $FoodDishCopyWith(FoodDish value, $Res Function(FoodDish) _then) = _$FoodDishCopyWithImpl;
@override @useResult
$Res call({
 String id
});




}
/// @nodoc
class _$FoodDishCopyWithImpl<$Res>
    implements $FoodDishCopyWith<$Res> {
  _$FoodDishCopyWithImpl(this._self, this._then);

  final FoodDish _self;
  final $Res Function(FoodDish) _then;

/// Create a copy of MealDish
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(FoodDish(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
