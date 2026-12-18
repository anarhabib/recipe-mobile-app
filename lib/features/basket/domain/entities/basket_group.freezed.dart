// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'basket_group.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BasketGroup {

 Recipe get recipe; int get servings; List<BasketItem> get items;
/// Create a copy of BasketGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BasketGroupCopyWith<BasketGroup> get copyWith => _$BasketGroupCopyWithImpl<BasketGroup>(this as BasketGroup, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BasketGroup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BasketGroup&&(identical(other.recipe, _this.recipe) || other.recipe == _this.recipe)&&(identical(other.servings, _this.servings) || other.servings == _this.servings)&&const DeepCollectionEquality().equals(other.items, _this.items));
}


@override
int get hashCode {
  final _this = this as BasketGroup;
  return Object.hash(runtimeType,_this.recipe,_this.servings,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as BasketGroup;
  return 'BasketGroup(recipe: ${_this.recipe}, servings: ${_this.servings}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $BasketGroupCopyWith<$Res>  {
  factory $BasketGroupCopyWith(BasketGroup value, $Res Function(BasketGroup) _then) = _$BasketGroupCopyWithImpl;
@useResult
$Res call({
 Recipe recipe, int servings, List<BasketItem> items
});


$RecipeCopyWith<$Res> get recipe;

}
/// @nodoc
class _$BasketGroupCopyWithImpl<$Res>
    implements $BasketGroupCopyWith<$Res> {
  _$BasketGroupCopyWithImpl(this._self, this._then);

  final BasketGroup _self;
  final $Res Function(BasketGroup) _then;

/// Create a copy of BasketGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? recipe = null,Object? servings = null,Object? items = null,}) {
  return _then(BasketGroup(
recipe: null == recipe ? _self.recipe : recipe // ignore: cast_nullable_to_non_nullable
as Recipe,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<BasketItem>,
  ));
}
/// Create a copy of BasketGroup
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeCopyWith<$Res> get recipe {
  
  return $RecipeCopyWith<$Res>(_self.recipe, (value) {
    return _then(_self.copyWith(recipe: value));
  });
}
}


/// Adds pattern-matching-related methods to [BasketGroup].
extension BasketGroupPatterns on BasketGroup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BasketGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BasketGroup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BasketGroup value)  $default,){
final _that = this;
switch (_that) {
case _BasketGroup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BasketGroup value)?  $default,){
final _that = this;
switch (_that) {
case _BasketGroup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Recipe recipe,  int servings,  List<BasketItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BasketGroup() when $default != null:
return $default(_that.recipe,_that.servings,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Recipe recipe,  int servings,  List<BasketItem> items)  $default,) {final _that = this;
switch (_that) {
case _BasketGroup():
return $default(_that.recipe,_that.servings,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Recipe recipe,  int servings,  List<BasketItem> items)?  $default,) {final _that = this;
switch (_that) {
case _BasketGroup() when $default != null:
return $default(_that.recipe,_that.servings,_that.items);case _:
  return null;

}
}

}

/// @nodoc


class _BasketGroup implements BasketGroup {
  const _BasketGroup({required this.recipe, required this.servings, required  List<BasketItem> items}): _items = items;
  

@override final  Recipe recipe;
@override final  int servings;
 final  List<BasketItem> _items;
@override List<BasketItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of BasketGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BasketGroupCopyWith<_BasketGroup> get copyWith => __$BasketGroupCopyWithImpl<_BasketGroup>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BasketGroup&&(identical(other.recipe, recipe) || other.recipe == recipe)&&(identical(other.servings, servings) || other.servings == servings)&&const DeepCollectionEquality().equals(other.items, _items));
}


@override
int get hashCode {
    return Object.hash(runtimeType,recipe,servings,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'BasketGroup(recipe: $recipe, servings: $servings, items: $items)';
}


}

/// @nodoc
abstract mixin class _$BasketGroupCopyWith<$Res> implements $BasketGroupCopyWith<$Res> {
  factory _$BasketGroupCopyWith(_BasketGroup value, $Res Function(_BasketGroup) _then) = __$BasketGroupCopyWithImpl;
@override @useResult
$Res call({
 Recipe recipe, int servings, List<BasketItem> items
});


@override $RecipeCopyWith<$Res> get recipe;

}
/// @nodoc
class __$BasketGroupCopyWithImpl<$Res>
    implements _$BasketGroupCopyWith<$Res> {
  __$BasketGroupCopyWithImpl(this._self, this._then);

  final _BasketGroup _self;
  final $Res Function(_BasketGroup) _then;

/// Create a copy of BasketGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? recipe = null,Object? servings = null,Object? items = null,}) {
  return _then(_BasketGroup(
recipe: null == recipe ? _self.recipe : recipe // ignore: cast_nullable_to_non_nullable
as Recipe,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<BasketItem>,
  ));
}

/// Create a copy of BasketGroup
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeCopyWith<$Res> get recipe {
  
  return $RecipeCopyWith<$Res>(_self.recipe, (value) {
    return _then(_self.copyWith(recipe: value));
  });
}
}

// dart format on
