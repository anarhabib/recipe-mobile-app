// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'own_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OwnItem {

/// What the user typed, without the amount. No two items have the same
/// name.
 String get name; OwnAmount? get amount; bool get isBought;
/// Create a copy of OwnItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OwnItemCopyWith<OwnItem> get copyWith => _$OwnItemCopyWithImpl<OwnItem>(this as OwnItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OwnItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OwnItem&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.isBought, _this.isBought) || other.isBought == _this.isBought));
}


@override
int get hashCode {
  final _this = this as OwnItem;
  return Object.hash(runtimeType,_this.name,_this.amount,_this.isBought);
}

@override
String toString() {
  final _this = this as OwnItem;
  return 'OwnItem(name: ${_this.name}, amount: ${_this.amount}, isBought: ${_this.isBought})';
}


}

/// @nodoc
abstract mixin class $OwnItemCopyWith<$Res>  {
  factory $OwnItemCopyWith(OwnItem value, $Res Function(OwnItem) _then) = _$OwnItemCopyWithImpl;
@useResult
$Res call({
 String name, OwnAmount? amount, bool isBought
});


$OwnAmountCopyWith<$Res>? get amount;

}
/// @nodoc
class _$OwnItemCopyWithImpl<$Res>
    implements $OwnItemCopyWith<$Res> {
  _$OwnItemCopyWithImpl(this._self, this._then);

  final OwnItem _self;
  final $Res Function(OwnItem) _then;

/// Create a copy of OwnItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? amount = freezed,Object? isBought = null,}) {
  return _then(OwnItem(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as OwnAmount?,isBought: null == isBought ? _self.isBought : isBought // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of OwnItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OwnAmountCopyWith<$Res>? get amount {
    if (_self.amount == null) {
    return null;
  }

  return $OwnAmountCopyWith<$Res>(_self.amount!, (value) {
    return _then(_self.copyWith(amount: value));
  });
}
}


/// Adds pattern-matching-related methods to [OwnItem].
extension OwnItemPatterns on OwnItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OwnItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OwnItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OwnItem value)  $default,){
final _that = this;
switch (_that) {
case _OwnItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OwnItem value)?  $default,){
final _that = this;
switch (_that) {
case _OwnItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  OwnAmount? amount,  bool isBought)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OwnItem() when $default != null:
return $default(_that.name,_that.amount,_that.isBought);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  OwnAmount? amount,  bool isBought)  $default,) {final _that = this;
switch (_that) {
case _OwnItem():
return $default(_that.name,_that.amount,_that.isBought);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  OwnAmount? amount,  bool isBought)?  $default,) {final _that = this;
switch (_that) {
case _OwnItem() when $default != null:
return $default(_that.name,_that.amount,_that.isBought);case _:
  return null;

}
}

}

/// @nodoc


class _OwnItem extends OwnItem {
  const _OwnItem({required this.name, this.amount, this.isBought = false}): super._();
  

/// What the user typed, without the amount. No two items have the same
/// name.
@override final  String name;
@override final  OwnAmount? amount;
@override@JsonKey() final  bool isBought;

/// Create a copy of OwnItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OwnItemCopyWith<_OwnItem> get copyWith => __$OwnItemCopyWithImpl<_OwnItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OwnItem&&(identical(other.name, name) || other.name == name)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.isBought, isBought) || other.isBought == isBought));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,amount,isBought);
}

@override
String toString() {
    return 'OwnItem(name: $name, amount: $amount, isBought: $isBought)';
}


}

/// @nodoc
abstract mixin class _$OwnItemCopyWith<$Res> implements $OwnItemCopyWith<$Res> {
  factory _$OwnItemCopyWith(_OwnItem value, $Res Function(_OwnItem) _then) = __$OwnItemCopyWithImpl;
@override @useResult
$Res call({
 String name, OwnAmount? amount, bool isBought
});


@override $OwnAmountCopyWith<$Res>? get amount;

}
/// @nodoc
class __$OwnItemCopyWithImpl<$Res>
    implements _$OwnItemCopyWith<$Res> {
  __$OwnItemCopyWithImpl(this._self, this._then);

  final _OwnItem _self;
  final $Res Function(_OwnItem) _then;

/// Create a copy of OwnItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? amount = freezed,Object? isBought = null,}) {
  return _then(_OwnItem(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as OwnAmount?,isBought: null == isBought ? _self.isBought : isBought // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of OwnItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OwnAmountCopyWith<$Res>? get amount {
    if (_self.amount == null) {
    return null;
  }

  return $OwnAmountCopyWith<$Res>(_self.amount!, (value) {
    return _then(_self.copyWith(amount: value));
  });
}
}

// dart format on
