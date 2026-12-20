// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'health_warning.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HealthWarning {

 HealthLimit get limit;/// How much one serving has.
 double get grams;/// What to use less of, or null when a cook can't change much: the salt
/// of canned beans, the fat of eggs.
 Ingredient? get useLess;
/// Create a copy of HealthWarning
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HealthWarningCopyWith<HealthWarning> get copyWith => _$HealthWarningCopyWithImpl<HealthWarning>(this as HealthWarning, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HealthWarning;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HealthWarning&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&(identical(other.grams, _this.grams) || other.grams == _this.grams)&&(identical(other.useLess, _this.useLess) || other.useLess == _this.useLess));
}


@override
int get hashCode {
  final _this = this as HealthWarning;
  return Object.hash(runtimeType,_this.limit,_this.grams,_this.useLess);
}

@override
String toString() {
  final _this = this as HealthWarning;
  return 'HealthWarning(limit: ${_this.limit}, grams: ${_this.grams}, useLess: ${_this.useLess})';
}


}

/// @nodoc
abstract mixin class $HealthWarningCopyWith<$Res>  {
  factory $HealthWarningCopyWith(HealthWarning value, $Res Function(HealthWarning) _then) = _$HealthWarningCopyWithImpl;
@useResult
$Res call({
 HealthLimit limit, double grams, Ingredient? useLess
});


$IngredientCopyWith<$Res>? get useLess;

}
/// @nodoc
class _$HealthWarningCopyWithImpl<$Res>
    implements $HealthWarningCopyWith<$Res> {
  _$HealthWarningCopyWithImpl(this._self, this._then);

  final HealthWarning _self;
  final $Res Function(HealthWarning) _then;

/// Create a copy of HealthWarning
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? limit = null,Object? grams = null,Object? useLess = freezed,}) {
  return _then(HealthWarning(
limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as HealthLimit,grams: null == grams ? _self.grams : grams // ignore: cast_nullable_to_non_nullable
as double,useLess: freezed == useLess ? _self.useLess : useLess // ignore: cast_nullable_to_non_nullable
as Ingredient?,
  ));
}
/// Create a copy of HealthWarning
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IngredientCopyWith<$Res>? get useLess {
    if (_self.useLess == null) {
    return null;
  }

  return $IngredientCopyWith<$Res>(_self.useLess!, (value) {
    return _then(_self.copyWith(useLess: value));
  });
}
}


/// Adds pattern-matching-related methods to [HealthWarning].
extension HealthWarningPatterns on HealthWarning {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HealthWarning value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HealthWarning() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HealthWarning value)  $default,){
final _that = this;
switch (_that) {
case _HealthWarning():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HealthWarning value)?  $default,){
final _that = this;
switch (_that) {
case _HealthWarning() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HealthLimit limit,  double grams,  Ingredient? useLess)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HealthWarning() when $default != null:
return $default(_that.limit,_that.grams,_that.useLess);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HealthLimit limit,  double grams,  Ingredient? useLess)  $default,) {final _that = this;
switch (_that) {
case _HealthWarning():
return $default(_that.limit,_that.grams,_that.useLess);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HealthLimit limit,  double grams,  Ingredient? useLess)?  $default,) {final _that = this;
switch (_that) {
case _HealthWarning() when $default != null:
return $default(_that.limit,_that.grams,_that.useLess);case _:
  return null;

}
}

}

/// @nodoc


class _HealthWarning implements HealthWarning {
  const _HealthWarning({required this.limit, required this.grams, this.useLess});
  

@override final  HealthLimit limit;
/// How much one serving has.
@override final  double grams;
/// What to use less of, or null when a cook can't change much: the salt
/// of canned beans, the fat of eggs.
@override final  Ingredient? useLess;

/// Create a copy of HealthWarning
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HealthWarningCopyWith<_HealthWarning> get copyWith => __$HealthWarningCopyWithImpl<_HealthWarning>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HealthWarning&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.grams, grams) || other.grams == grams)&&(identical(other.useLess, useLess) || other.useLess == useLess));
}


@override
int get hashCode {
    return Object.hash(runtimeType,limit,grams,useLess);
}

@override
String toString() {
    return 'HealthWarning(limit: $limit, grams: $grams, useLess: $useLess)';
}


}

/// @nodoc
abstract mixin class _$HealthWarningCopyWith<$Res> implements $HealthWarningCopyWith<$Res> {
  factory _$HealthWarningCopyWith(_HealthWarning value, $Res Function(_HealthWarning) _then) = __$HealthWarningCopyWithImpl;
@override @useResult
$Res call({
 HealthLimit limit, double grams, Ingredient? useLess
});


@override $IngredientCopyWith<$Res>? get useLess;

}
/// @nodoc
class __$HealthWarningCopyWithImpl<$Res>
    implements _$HealthWarningCopyWith<$Res> {
  __$HealthWarningCopyWithImpl(this._self, this._then);

  final _HealthWarning _self;
  final $Res Function(_HealthWarning) _then;

/// Create a copy of HealthWarning
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? limit = null,Object? grams = null,Object? useLess = freezed,}) {
  return _then(_HealthWarning(
limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as HealthLimit,grams: null == grams ? _self.grams : grams // ignore: cast_nullable_to_non_nullable
as double,useLess: freezed == useLess ? _self.useLess : useLess // ignore: cast_nullable_to_non_nullable
as Ingredient?,
  ));
}

/// Create a copy of HealthWarning
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IngredientCopyWith<$Res>? get useLess {
    if (_self.useLess == null) {
    return null;
  }

  return $IngredientCopyWith<$Res>(_self.useLess!, (value) {
    return _then(_self.copyWith(useLess: value));
  });
}
}

// dart format on
