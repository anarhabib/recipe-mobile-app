// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'basket_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BasketState {

 List<ShoppingItem> get items;/// What the user typed in, newest first.
 List<OwnItem> get ownItems;/// Ingredient ids the user keeps in the pantry.
 Set<String> get pantryIds;/// Whether the count last went up, so its number swaps upward.
 bool get leftRose;/// Tell the user when Wolt Market can be used.
 bool get notifyMe;
/// Create a copy of BasketState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BasketStateCopyWith<BasketState> get copyWith => _$BasketStateCopyWithImpl<BasketState>(this as BasketState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BasketState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BasketState&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.ownItems, _this.ownItems)&&const DeepCollectionEquality().equals(other.pantryIds, _this.pantryIds)&&(identical(other.leftRose, _this.leftRose) || other.leftRose == _this.leftRose)&&(identical(other.notifyMe, _this.notifyMe) || other.notifyMe == _this.notifyMe));
}


@override
int get hashCode {
  final _this = this as BasketState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.ownItems),const DeepCollectionEquality().hash(_this.pantryIds),_this.leftRose,_this.notifyMe);
}

@override
String toString() {
  final _this = this as BasketState;
  return 'BasketState(items: ${_this.items}, ownItems: ${_this.ownItems}, pantryIds: ${_this.pantryIds}, leftRose: ${_this.leftRose}, notifyMe: ${_this.notifyMe})';
}


}

/// @nodoc
abstract mixin class $BasketStateCopyWith<$Res>  {
  factory $BasketStateCopyWith(BasketState value, $Res Function(BasketState) _then) = _$BasketStateCopyWithImpl;
@useResult
$Res call({
 List<ShoppingItem> items, List<OwnItem> ownItems, Set<String> pantryIds, bool leftRose, bool notifyMe
});




}
/// @nodoc
class _$BasketStateCopyWithImpl<$Res>
    implements $BasketStateCopyWith<$Res> {
  _$BasketStateCopyWithImpl(this._self, this._then);

  final BasketState _self;
  final $Res Function(BasketState) _then;

/// Create a copy of BasketState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? ownItems = null,Object? pantryIds = null,Object? leftRose = null,Object? notifyMe = null,}) {
  return _then(BasketState(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ShoppingItem>,ownItems: null == ownItems ? _self.ownItems : ownItems // ignore: cast_nullable_to_non_nullable
as List<OwnItem>,pantryIds: null == pantryIds ? _self.pantryIds : pantryIds // ignore: cast_nullable_to_non_nullable
as Set<String>,leftRose: null == leftRose ? _self.leftRose : leftRose // ignore: cast_nullable_to_non_nullable
as bool,notifyMe: null == notifyMe ? _self.notifyMe : notifyMe // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BasketState].
extension BasketStatePatterns on BasketState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BasketState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BasketState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BasketState value)  $default,){
final _that = this;
switch (_that) {
case _BasketState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BasketState value)?  $default,){
final _that = this;
switch (_that) {
case _BasketState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ShoppingItem> items,  List<OwnItem> ownItems,  Set<String> pantryIds,  bool leftRose,  bool notifyMe)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BasketState() when $default != null:
return $default(_that.items,_that.ownItems,_that.pantryIds,_that.leftRose,_that.notifyMe);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ShoppingItem> items,  List<OwnItem> ownItems,  Set<String> pantryIds,  bool leftRose,  bool notifyMe)  $default,) {final _that = this;
switch (_that) {
case _BasketState():
return $default(_that.items,_that.ownItems,_that.pantryIds,_that.leftRose,_that.notifyMe);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ShoppingItem> items,  List<OwnItem> ownItems,  Set<String> pantryIds,  bool leftRose,  bool notifyMe)?  $default,) {final _that = this;
switch (_that) {
case _BasketState() when $default != null:
return $default(_that.items,_that.ownItems,_that.pantryIds,_that.leftRose,_that.notifyMe);case _:
  return null;

}
}

}

/// @nodoc


class _BasketState extends BasketState {
  const _BasketState({required  List<ShoppingItem> items,  List<OwnItem> ownItems = const <OwnItem>[],  Set<String> pantryIds = const <String>{}, this.leftRose = false, this.notifyMe = false}): _items = items,_ownItems = ownItems,_pantryIds = pantryIds,super._();
  

 final  List<ShoppingItem> _items;
@override List<ShoppingItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

/// What the user typed in, newest first.
 final  List<OwnItem> _ownItems;
/// What the user typed in, newest first.
@override@JsonKey() List<OwnItem> get ownItems {
  if (_ownItems is EqualUnmodifiableListView) return _ownItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ownItems);
}

/// Ingredient ids the user keeps in the pantry.
 final  Set<String> _pantryIds;
/// Ingredient ids the user keeps in the pantry.
@override@JsonKey() Set<String> get pantryIds {
  if (_pantryIds is EqualUnmodifiableSetView) return _pantryIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pantryIds);
}

/// Whether the count last went up, so its number swaps upward.
@override@JsonKey() final  bool leftRose;
/// Tell the user when Wolt Market can be used.
@override@JsonKey() final  bool notifyMe;

/// Create a copy of BasketState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BasketStateCopyWith<_BasketState> get copyWith => __$BasketStateCopyWithImpl<_BasketState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BasketState&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.ownItems, _ownItems)&&const DeepCollectionEquality().equals(other.pantryIds, _pantryIds)&&(identical(other.leftRose, leftRose) || other.leftRose == leftRose)&&(identical(other.notifyMe, notifyMe) || other.notifyMe == notifyMe));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_ownItems),const DeepCollectionEquality().hash(_pantryIds),leftRose,notifyMe);
}

@override
String toString() {
    return 'BasketState(items: $items, ownItems: $ownItems, pantryIds: $pantryIds, leftRose: $leftRose, notifyMe: $notifyMe)';
}


}

/// @nodoc
abstract mixin class _$BasketStateCopyWith<$Res> implements $BasketStateCopyWith<$Res> {
  factory _$BasketStateCopyWith(_BasketState value, $Res Function(_BasketState) _then) = __$BasketStateCopyWithImpl;
@override @useResult
$Res call({
 List<ShoppingItem> items, List<OwnItem> ownItems, Set<String> pantryIds, bool leftRose, bool notifyMe
});




}
/// @nodoc
class __$BasketStateCopyWithImpl<$Res>
    implements _$BasketStateCopyWith<$Res> {
  __$BasketStateCopyWithImpl(this._self, this._then);

  final _BasketState _self;
  final $Res Function(_BasketState) _then;

/// Create a copy of BasketState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? ownItems = null,Object? pantryIds = null,Object? leftRose = null,Object? notifyMe = null,}) {
  return _then(_BasketState(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ShoppingItem>,ownItems: null == ownItems ? _self._ownItems : ownItems // ignore: cast_nullable_to_non_nullable
as List<OwnItem>,pantryIds: null == pantryIds ? _self._pantryIds : pantryIds // ignore: cast_nullable_to_non_nullable
as Set<String>,leftRose: null == leftRose ? _self.leftRose : leftRose // ignore: cast_nullable_to_non_nullable
as bool,notifyMe: null == notifyMe ? _self.notifyMe : notifyMe // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
