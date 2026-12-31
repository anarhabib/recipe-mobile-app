// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'menu_choices.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MenuChoices {

/// Null means every dish.
 Diet? get diet;/// Whether a dinner is also the next day's lunch.
 bool get cooksAhead;/// Whether no dish is chosen twice in one week. Leftovers of
/// [cooksAhead] don't count.
 bool get avoidsRepeats;/// Whether dishes made with what is at home come first.
 bool get usesPantry;
/// Create a copy of MenuChoices
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MenuChoicesCopyWith<MenuChoices> get copyWith => _$MenuChoicesCopyWithImpl<MenuChoices>(this as MenuChoices, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MenuChoices;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MenuChoices&&(identical(other.diet, _this.diet) || other.diet == _this.diet)&&(identical(other.cooksAhead, _this.cooksAhead) || other.cooksAhead == _this.cooksAhead)&&(identical(other.avoidsRepeats, _this.avoidsRepeats) || other.avoidsRepeats == _this.avoidsRepeats)&&(identical(other.usesPantry, _this.usesPantry) || other.usesPantry == _this.usesPantry));
}


@override
int get hashCode {
  final _this = this as MenuChoices;
  return Object.hash(runtimeType,_this.diet,_this.cooksAhead,_this.avoidsRepeats,_this.usesPantry);
}

@override
String toString() {
  final _this = this as MenuChoices;
  return 'MenuChoices(diet: ${_this.diet}, cooksAhead: ${_this.cooksAhead}, avoidsRepeats: ${_this.avoidsRepeats}, usesPantry: ${_this.usesPantry})';
}


}

/// @nodoc
abstract mixin class $MenuChoicesCopyWith<$Res>  {
  factory $MenuChoicesCopyWith(MenuChoices value, $Res Function(MenuChoices) _then) = _$MenuChoicesCopyWithImpl;
@useResult
$Res call({
 Diet? diet, bool cooksAhead, bool avoidsRepeats, bool usesPantry
});




}
/// @nodoc
class _$MenuChoicesCopyWithImpl<$Res>
    implements $MenuChoicesCopyWith<$Res> {
  _$MenuChoicesCopyWithImpl(this._self, this._then);

  final MenuChoices _self;
  final $Res Function(MenuChoices) _then;

/// Create a copy of MenuChoices
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? diet = freezed,Object? cooksAhead = null,Object? avoidsRepeats = null,Object? usesPantry = null,}) {
  return _then(MenuChoices(
diet: freezed == diet ? _self.diet : diet // ignore: cast_nullable_to_non_nullable
as Diet?,cooksAhead: null == cooksAhead ? _self.cooksAhead : cooksAhead // ignore: cast_nullable_to_non_nullable
as bool,avoidsRepeats: null == avoidsRepeats ? _self.avoidsRepeats : avoidsRepeats // ignore: cast_nullable_to_non_nullable
as bool,usesPantry: null == usesPantry ? _self.usesPantry : usesPantry // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MenuChoices].
extension MenuChoicesPatterns on MenuChoices {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MenuChoices value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MenuChoices() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MenuChoices value)  $default,){
final _that = this;
switch (_that) {
case _MenuChoices():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MenuChoices value)?  $default,){
final _that = this;
switch (_that) {
case _MenuChoices() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Diet? diet,  bool cooksAhead,  bool avoidsRepeats,  bool usesPantry)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MenuChoices() when $default != null:
return $default(_that.diet,_that.cooksAhead,_that.avoidsRepeats,_that.usesPantry);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Diet? diet,  bool cooksAhead,  bool avoidsRepeats,  bool usesPantry)  $default,) {final _that = this;
switch (_that) {
case _MenuChoices():
return $default(_that.diet,_that.cooksAhead,_that.avoidsRepeats,_that.usesPantry);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Diet? diet,  bool cooksAhead,  bool avoidsRepeats,  bool usesPantry)?  $default,) {final _that = this;
switch (_that) {
case _MenuChoices() when $default != null:
return $default(_that.diet,_that.cooksAhead,_that.avoidsRepeats,_that.usesPantry);case _:
  return null;

}
}

}

/// @nodoc


class _MenuChoices implements MenuChoices {
  const _MenuChoices({this.diet, this.cooksAhead = true, this.avoidsRepeats = false, this.usesPantry = false});
  

/// Null means every dish.
@override final  Diet? diet;
/// Whether a dinner is also the next day's lunch.
@override@JsonKey() final  bool cooksAhead;
/// Whether no dish is chosen twice in one week. Leftovers of
/// [cooksAhead] don't count.
@override@JsonKey() final  bool avoidsRepeats;
/// Whether dishes made with what is at home come first.
@override@JsonKey() final  bool usesPantry;

/// Create a copy of MenuChoices
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MenuChoicesCopyWith<_MenuChoices> get copyWith => __$MenuChoicesCopyWithImpl<_MenuChoices>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MenuChoices&&(identical(other.diet, diet) || other.diet == diet)&&(identical(other.cooksAhead, cooksAhead) || other.cooksAhead == cooksAhead)&&(identical(other.avoidsRepeats, avoidsRepeats) || other.avoidsRepeats == avoidsRepeats)&&(identical(other.usesPantry, usesPantry) || other.usesPantry == usesPantry));
}


@override
int get hashCode {
    return Object.hash(runtimeType,diet,cooksAhead,avoidsRepeats,usesPantry);
}

@override
String toString() {
    return 'MenuChoices(diet: $diet, cooksAhead: $cooksAhead, avoidsRepeats: $avoidsRepeats, usesPantry: $usesPantry)';
}


}

/// @nodoc
abstract mixin class _$MenuChoicesCopyWith<$Res> implements $MenuChoicesCopyWith<$Res> {
  factory _$MenuChoicesCopyWith(_MenuChoices value, $Res Function(_MenuChoices) _then) = __$MenuChoicesCopyWithImpl;
@override @useResult
$Res call({
 Diet? diet, bool cooksAhead, bool avoidsRepeats, bool usesPantry
});




}
/// @nodoc
class __$MenuChoicesCopyWithImpl<$Res>
    implements _$MenuChoicesCopyWith<$Res> {
  __$MenuChoicesCopyWithImpl(this._self, this._then);

  final _MenuChoices _self;
  final $Res Function(_MenuChoices) _then;

/// Create a copy of MenuChoices
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? diet = freezed,Object? cooksAhead = null,Object? avoidsRepeats = null,Object? usesPantry = null,}) {
  return _then(_MenuChoices(
diet: freezed == diet ? _self.diet : diet // ignore: cast_nullable_to_non_nullable
as Diet?,cooksAhead: null == cooksAhead ? _self.cooksAhead : cooksAhead // ignore: cast_nullable_to_non_nullable
as bool,avoidsRepeats: null == avoidsRepeats ? _self.avoidsRepeats : avoidsRepeats // ignore: cast_nullable_to_non_nullable
as bool,usesPantry: null == usesPantry ? _self.usesPantry : usesPantry // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
