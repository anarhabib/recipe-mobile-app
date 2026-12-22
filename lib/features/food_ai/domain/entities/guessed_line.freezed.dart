// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'guessed_line.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GuessedLine {

 String get ingredientId; double get grams;
/// Create a copy of GuessedLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GuessedLineCopyWith<GuessedLine> get copyWith => _$GuessedLineCopyWithImpl<GuessedLine>(this as GuessedLine, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GuessedLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GuessedLine&&(identical(other.ingredientId, _this.ingredientId) || other.ingredientId == _this.ingredientId)&&(identical(other.grams, _this.grams) || other.grams == _this.grams));
}


@override
int get hashCode {
  final _this = this as GuessedLine;
  return Object.hash(runtimeType,_this.ingredientId,_this.grams);
}

@override
String toString() {
  final _this = this as GuessedLine;
  return 'GuessedLine(ingredientId: ${_this.ingredientId}, grams: ${_this.grams})';
}


}

/// @nodoc
abstract mixin class $GuessedLineCopyWith<$Res>  {
  factory $GuessedLineCopyWith(GuessedLine value, $Res Function(GuessedLine) _then) = _$GuessedLineCopyWithImpl;
@useResult
$Res call({
 String ingredientId, double grams
});




}
/// @nodoc
class _$GuessedLineCopyWithImpl<$Res>
    implements $GuessedLineCopyWith<$Res> {
  _$GuessedLineCopyWithImpl(this._self, this._then);

  final GuessedLine _self;
  final $Res Function(GuessedLine) _then;

/// Create a copy of GuessedLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ingredientId = null,Object? grams = null,}) {
  return _then(GuessedLine(
ingredientId: null == ingredientId ? _self.ingredientId : ingredientId // ignore: cast_nullable_to_non_nullable
as String,grams: null == grams ? _self.grams : grams // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [GuessedLine].
extension GuessedLinePatterns on GuessedLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GuessedLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GuessedLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GuessedLine value)  $default,){
final _that = this;
switch (_that) {
case _GuessedLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GuessedLine value)?  $default,){
final _that = this;
switch (_that) {
case _GuessedLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String ingredientId,  double grams)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GuessedLine() when $default != null:
return $default(_that.ingredientId,_that.grams);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String ingredientId,  double grams)  $default,) {final _that = this;
switch (_that) {
case _GuessedLine():
return $default(_that.ingredientId,_that.grams);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String ingredientId,  double grams)?  $default,) {final _that = this;
switch (_that) {
case _GuessedLine() when $default != null:
return $default(_that.ingredientId,_that.grams);case _:
  return null;

}
}

}

/// @nodoc


class _GuessedLine implements GuessedLine {
  const _GuessedLine({required this.ingredientId, required this.grams});
  

@override final  String ingredientId;
@override final  double grams;

/// Create a copy of GuessedLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GuessedLineCopyWith<_GuessedLine> get copyWith => __$GuessedLineCopyWithImpl<_GuessedLine>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GuessedLine&&(identical(other.ingredientId, ingredientId) || other.ingredientId == ingredientId)&&(identical(other.grams, grams) || other.grams == grams));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ingredientId,grams);
}

@override
String toString() {
    return 'GuessedLine(ingredientId: $ingredientId, grams: $grams)';
}


}

/// @nodoc
abstract mixin class _$GuessedLineCopyWith<$Res> implements $GuessedLineCopyWith<$Res> {
  factory _$GuessedLineCopyWith(_GuessedLine value, $Res Function(_GuessedLine) _then) = __$GuessedLineCopyWithImpl;
@override @useResult
$Res call({
 String ingredientId, double grams
});




}
/// @nodoc
class __$GuessedLineCopyWithImpl<$Res>
    implements _$GuessedLineCopyWith<$Res> {
  __$GuessedLineCopyWithImpl(this._self, this._then);

  final _GuessedLine _self;
  final $Res Function(_GuessedLine) _then;

/// Create a copy of GuessedLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ingredientId = null,Object? grams = null,}) {
  return _then(_GuessedLine(
ingredientId: null == ingredientId ? _self.ingredientId : ingredientId // ignore: cast_nullable_to_non_nullable
as String,grams: null == grams ? _self.grams : grams // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
