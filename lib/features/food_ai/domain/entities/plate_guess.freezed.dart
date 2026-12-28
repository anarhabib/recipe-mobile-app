// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plate_guess.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlateGuess {

/// One of our recipes, when the plate looks like it.
 String? get recipeId;/// How many servings of that recipe are on the plate, in halves.
 double get portion;/// The meal's name in the app's language.
 String get name;/// What the meal is made of.
 List<GuessedLine> get lines;/// Foods seen on the plate that we don't have, by name.
 List<String> get missing;
/// Create a copy of PlateGuess
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlateGuessCopyWith<PlateGuess> get copyWith => _$PlateGuessCopyWithImpl<PlateGuess>(this as PlateGuess, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PlateGuess;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlateGuess&&(identical(other.recipeId, _this.recipeId) || other.recipeId == _this.recipeId)&&(identical(other.portion, _this.portion) || other.portion == _this.portion)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&const DeepCollectionEquality().equals(other.missing, _this.missing));
}


@override
int get hashCode {
  final _this = this as PlateGuess;
  return Object.hash(runtimeType,_this.recipeId,_this.portion,_this.name,const DeepCollectionEquality().hash(_this.lines),const DeepCollectionEquality().hash(_this.missing));
}

@override
String toString() {
  final _this = this as PlateGuess;
  return 'PlateGuess(recipeId: ${_this.recipeId}, portion: ${_this.portion}, name: ${_this.name}, lines: ${_this.lines}, missing: ${_this.missing})';
}


}

/// @nodoc
abstract mixin class $PlateGuessCopyWith<$Res>  {
  factory $PlateGuessCopyWith(PlateGuess value, $Res Function(PlateGuess) _then) = _$PlateGuessCopyWithImpl;
@useResult
$Res call({
 String? recipeId, double portion, String name, List<GuessedLine> lines, List<String> missing
});




}
/// @nodoc
class _$PlateGuessCopyWithImpl<$Res>
    implements $PlateGuessCopyWith<$Res> {
  _$PlateGuessCopyWithImpl(this._self, this._then);

  final PlateGuess _self;
  final $Res Function(PlateGuess) _then;

/// Create a copy of PlateGuess
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? recipeId = freezed,Object? portion = null,Object? name = null,Object? lines = null,Object? missing = null,}) {
  return _then(PlateGuess(
recipeId: freezed == recipeId ? _self.recipeId : recipeId // ignore: cast_nullable_to_non_nullable
as String?,portion: null == portion ? _self.portion : portion // ignore: cast_nullable_to_non_nullable
as double,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<GuessedLine>,missing: null == missing ? _self.missing : missing // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [PlateGuess].
extension PlateGuessPatterns on PlateGuess {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlateGuess value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlateGuess() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlateGuess value)  $default,){
final _that = this;
switch (_that) {
case _PlateGuess():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlateGuess value)?  $default,){
final _that = this;
switch (_that) {
case _PlateGuess() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? recipeId,  double portion,  String name,  List<GuessedLine> lines,  List<String> missing)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlateGuess() when $default != null:
return $default(_that.recipeId,_that.portion,_that.name,_that.lines,_that.missing);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? recipeId,  double portion,  String name,  List<GuessedLine> lines,  List<String> missing)  $default,) {final _that = this;
switch (_that) {
case _PlateGuess():
return $default(_that.recipeId,_that.portion,_that.name,_that.lines,_that.missing);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? recipeId,  double portion,  String name,  List<GuessedLine> lines,  List<String> missing)?  $default,) {final _that = this;
switch (_that) {
case _PlateGuess() when $default != null:
return $default(_that.recipeId,_that.portion,_that.name,_that.lines,_that.missing);case _:
  return null;

}
}

}

/// @nodoc


class _PlateGuess implements PlateGuess {
  const _PlateGuess({required this.recipeId, required this.portion, required this.name, required  List<GuessedLine> lines,  List<String> missing = const <String>[]}): _lines = lines,_missing = missing;
  

/// One of our recipes, when the plate looks like it.
@override final  String? recipeId;
/// How many servings of that recipe are on the plate, in halves.
@override final  double portion;
/// The meal's name in the app's language.
@override final  String name;
/// What the meal is made of.
 final  List<GuessedLine> _lines;
/// What the meal is made of.
@override List<GuessedLine> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

/// Foods seen on the plate that we don't have, by name.
 final  List<String> _missing;
/// Foods seen on the plate that we don't have, by name.
@override@JsonKey() List<String> get missing {
  if (_missing is EqualUnmodifiableListView) return _missing;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_missing);
}


/// Create a copy of PlateGuess
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlateGuessCopyWith<_PlateGuess> get copyWith => __$PlateGuessCopyWithImpl<_PlateGuess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlateGuess&&(identical(other.recipeId, recipeId) || other.recipeId == recipeId)&&(identical(other.portion, portion) || other.portion == portion)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.lines, _lines)&&const DeepCollectionEquality().equals(other.missing, _missing));
}


@override
int get hashCode {
    return Object.hash(runtimeType,recipeId,portion,name,const DeepCollectionEquality().hash(_lines),const DeepCollectionEquality().hash(_missing));
}

@override
String toString() {
    return 'PlateGuess(recipeId: $recipeId, portion: $portion, name: $name, lines: $lines, missing: $missing)';
}


}

/// @nodoc
abstract mixin class _$PlateGuessCopyWith<$Res> implements $PlateGuessCopyWith<$Res> {
  factory _$PlateGuessCopyWith(_PlateGuess value, $Res Function(_PlateGuess) _then) = __$PlateGuessCopyWithImpl;
@override @useResult
$Res call({
 String? recipeId, double portion, String name, List<GuessedLine> lines, List<String> missing
});




}
/// @nodoc
class __$PlateGuessCopyWithImpl<$Res>
    implements _$PlateGuessCopyWith<$Res> {
  __$PlateGuessCopyWithImpl(this._self, this._then);

  final _PlateGuess _self;
  final $Res Function(_PlateGuess) _then;

/// Create a copy of PlateGuess
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? recipeId = freezed,Object? portion = null,Object? name = null,Object? lines = null,Object? missing = null,}) {
  return _then(_PlateGuess(
recipeId: freezed == recipeId ? _self.recipeId : recipeId // ignore: cast_nullable_to_non_nullable
as String?,portion: null == portion ? _self.portion : portion // ignore: cast_nullable_to_non_nullable
as double,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<GuessedLine>,missing: null == missing ? _self._missing : missing // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
