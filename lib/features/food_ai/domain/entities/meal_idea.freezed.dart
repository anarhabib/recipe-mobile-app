// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal_idea.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MealIdea {

 String get name; int get servings;/// For all the [servings] together, before cooking.
 List<GuessedLine> get lines;/// How to cook it, in the app's language.
 List<String> get steps;
/// Create a copy of MealIdea
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MealIdeaCopyWith<MealIdea> get copyWith => _$MealIdeaCopyWithImpl<MealIdea>(this as MealIdea, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MealIdea;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MealIdea&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.servings, _this.servings) || other.servings == _this.servings)&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&const DeepCollectionEquality().equals(other.steps, _this.steps));
}


@override
int get hashCode {
  final _this = this as MealIdea;
  return Object.hash(runtimeType,_this.name,_this.servings,const DeepCollectionEquality().hash(_this.lines),const DeepCollectionEquality().hash(_this.steps));
}

@override
String toString() {
  final _this = this as MealIdea;
  return 'MealIdea(name: ${_this.name}, servings: ${_this.servings}, lines: ${_this.lines}, steps: ${_this.steps})';
}


}

/// @nodoc
abstract mixin class $MealIdeaCopyWith<$Res>  {
  factory $MealIdeaCopyWith(MealIdea value, $Res Function(MealIdea) _then) = _$MealIdeaCopyWithImpl;
@useResult
$Res call({
 String name, int servings, List<GuessedLine> lines, List<String> steps
});




}
/// @nodoc
class _$MealIdeaCopyWithImpl<$Res>
    implements $MealIdeaCopyWith<$Res> {
  _$MealIdeaCopyWithImpl(this._self, this._then);

  final MealIdea _self;
  final $Res Function(MealIdea) _then;

/// Create a copy of MealIdea
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? servings = null,Object? lines = null,Object? steps = null,}) {
  return _then(MealIdea(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<GuessedLine>,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [MealIdea].
extension MealIdeaPatterns on MealIdea {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MealIdea value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MealIdea() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MealIdea value)  $default,){
final _that = this;
switch (_that) {
case _MealIdea():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MealIdea value)?  $default,){
final _that = this;
switch (_that) {
case _MealIdea() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  int servings,  List<GuessedLine> lines,  List<String> steps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MealIdea() when $default != null:
return $default(_that.name,_that.servings,_that.lines,_that.steps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  int servings,  List<GuessedLine> lines,  List<String> steps)  $default,) {final _that = this;
switch (_that) {
case _MealIdea():
return $default(_that.name,_that.servings,_that.lines,_that.steps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  int servings,  List<GuessedLine> lines,  List<String> steps)?  $default,) {final _that = this;
switch (_that) {
case _MealIdea() when $default != null:
return $default(_that.name,_that.servings,_that.lines,_that.steps);case _:
  return null;

}
}

}

/// @nodoc


class _MealIdea implements MealIdea {
  const _MealIdea({required this.name, required this.servings, required  List<GuessedLine> lines, required  List<String> steps}): _lines = lines,_steps = steps;
  

@override final  String name;
@override final  int servings;
/// For all the [servings] together, before cooking.
 final  List<GuessedLine> _lines;
/// For all the [servings] together, before cooking.
@override List<GuessedLine> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

/// How to cook it, in the app's language.
 final  List<String> _steps;
/// How to cook it, in the app's language.
@override List<String> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}


/// Create a copy of MealIdea
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MealIdeaCopyWith<_MealIdea> get copyWith => __$MealIdeaCopyWithImpl<_MealIdea>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MealIdea&&(identical(other.name, name) || other.name == name)&&(identical(other.servings, servings) || other.servings == servings)&&const DeepCollectionEquality().equals(other.lines, _lines)&&const DeepCollectionEquality().equals(other.steps, _steps));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,servings,const DeepCollectionEquality().hash(_lines),const DeepCollectionEquality().hash(_steps));
}

@override
String toString() {
    return 'MealIdea(name: $name, servings: $servings, lines: $lines, steps: $steps)';
}


}

/// @nodoc
abstract mixin class _$MealIdeaCopyWith<$Res> implements $MealIdeaCopyWith<$Res> {
  factory _$MealIdeaCopyWith(_MealIdea value, $Res Function(_MealIdea) _then) = __$MealIdeaCopyWithImpl;
@override @useResult
$Res call({
 String name, int servings, List<GuessedLine> lines, List<String> steps
});




}
/// @nodoc
class __$MealIdeaCopyWithImpl<$Res>
    implements _$MealIdeaCopyWith<$Res> {
  __$MealIdeaCopyWithImpl(this._self, this._then);

  final _MealIdea _self;
  final $Res Function(_MealIdea) _then;

/// Create a copy of MealIdea
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? servings = null,Object? lines = null,Object? steps = null,}) {
  return _then(_MealIdea(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<GuessedLine>,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
