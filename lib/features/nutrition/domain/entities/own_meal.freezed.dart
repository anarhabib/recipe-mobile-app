// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'own_meal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OwnMeal {

/// Made on the phone when the meal is first saved.
 String get id;/// As the user typed it, in their own language.
 String get name;/// How many servings [lines] make.
 int get servings; List<OwnMealLine> get lines;/// Taken off the user's list of meals. It stays, so the days it was
/// eaten keep their numbers.
 bool get isHidden;/// The amounts were judged from a photo, so its numbers are shown with
/// ≈.
 bool get isEstimate;
/// Create a copy of OwnMeal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OwnMealCopyWith<OwnMeal> get copyWith => _$OwnMealCopyWithImpl<OwnMeal>(this as OwnMeal, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OwnMeal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OwnMeal&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.servings, _this.servings) || other.servings == _this.servings)&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&(identical(other.isHidden, _this.isHidden) || other.isHidden == _this.isHidden)&&(identical(other.isEstimate, _this.isEstimate) || other.isEstimate == _this.isEstimate));
}


@override
int get hashCode {
  final _this = this as OwnMeal;
  return Object.hash(runtimeType,_this.id,_this.name,_this.servings,const DeepCollectionEquality().hash(_this.lines),_this.isHidden,_this.isEstimate);
}

@override
String toString() {
  final _this = this as OwnMeal;
  return 'OwnMeal(id: ${_this.id}, name: ${_this.name}, servings: ${_this.servings}, lines: ${_this.lines}, isHidden: ${_this.isHidden}, isEstimate: ${_this.isEstimate})';
}


}

/// @nodoc
abstract mixin class $OwnMealCopyWith<$Res>  {
  factory $OwnMealCopyWith(OwnMeal value, $Res Function(OwnMeal) _then) = _$OwnMealCopyWithImpl;
@useResult
$Res call({
 String id, String name, int servings, List<OwnMealLine> lines, bool isHidden, bool isEstimate
});




}
/// @nodoc
class _$OwnMealCopyWithImpl<$Res>
    implements $OwnMealCopyWith<$Res> {
  _$OwnMealCopyWithImpl(this._self, this._then);

  final OwnMeal _self;
  final $Res Function(OwnMeal) _then;

/// Create a copy of OwnMeal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? servings = null,Object? lines = null,Object? isHidden = null,Object? isEstimate = null,}) {
  return _then(OwnMeal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<OwnMealLine>,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,isEstimate: null == isEstimate ? _self.isEstimate : isEstimate // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [OwnMeal].
extension OwnMealPatterns on OwnMeal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OwnMeal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OwnMeal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OwnMeal value)  $default,){
final _that = this;
switch (_that) {
case _OwnMeal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OwnMeal value)?  $default,){
final _that = this;
switch (_that) {
case _OwnMeal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int servings,  List<OwnMealLine> lines,  bool isHidden,  bool isEstimate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OwnMeal() when $default != null:
return $default(_that.id,_that.name,_that.servings,_that.lines,_that.isHidden,_that.isEstimate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int servings,  List<OwnMealLine> lines,  bool isHidden,  bool isEstimate)  $default,) {final _that = this;
switch (_that) {
case _OwnMeal():
return $default(_that.id,_that.name,_that.servings,_that.lines,_that.isHidden,_that.isEstimate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int servings,  List<OwnMealLine> lines,  bool isHidden,  bool isEstimate)?  $default,) {final _that = this;
switch (_that) {
case _OwnMeal() when $default != null:
return $default(_that.id,_that.name,_that.servings,_that.lines,_that.isHidden,_that.isEstimate);case _:
  return null;

}
}

}

/// @nodoc


class _OwnMeal implements OwnMeal {
  const _OwnMeal({required this.id, required this.name, this.servings = 1,  List<OwnMealLine> lines = const <OwnMealLine>[], this.isHidden = false, this.isEstimate = false}): _lines = lines;
  

/// Made on the phone when the meal is first saved.
@override final  String id;
/// As the user typed it, in their own language.
@override final  String name;
/// How many servings [lines] make.
@override@JsonKey() final  int servings;
 final  List<OwnMealLine> _lines;
@override@JsonKey() List<OwnMealLine> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

/// Taken off the user's list of meals. It stays, so the days it was
/// eaten keep their numbers.
@override@JsonKey() final  bool isHidden;
/// The amounts were judged from a photo, so its numbers are shown with
/// ≈.
@override@JsonKey() final  bool isEstimate;

/// Create a copy of OwnMeal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OwnMealCopyWith<_OwnMeal> get copyWith => __$OwnMealCopyWithImpl<_OwnMeal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OwnMeal&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.servings, servings) || other.servings == servings)&&const DeepCollectionEquality().equals(other.lines, _lines)&&(identical(other.isHidden, isHidden) || other.isHidden == isHidden)&&(identical(other.isEstimate, isEstimate) || other.isEstimate == isEstimate));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,servings,const DeepCollectionEquality().hash(_lines),isHidden,isEstimate);
}

@override
String toString() {
    return 'OwnMeal(id: $id, name: $name, servings: $servings, lines: $lines, isHidden: $isHidden, isEstimate: $isEstimate)';
}


}

/// @nodoc
abstract mixin class _$OwnMealCopyWith<$Res> implements $OwnMealCopyWith<$Res> {
  factory _$OwnMealCopyWith(_OwnMeal value, $Res Function(_OwnMeal) _then) = __$OwnMealCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int servings, List<OwnMealLine> lines, bool isHidden, bool isEstimate
});




}
/// @nodoc
class __$OwnMealCopyWithImpl<$Res>
    implements _$OwnMealCopyWith<$Res> {
  __$OwnMealCopyWithImpl(this._self, this._then);

  final _OwnMeal _self;
  final $Res Function(_OwnMeal) _then;

/// Create a copy of OwnMeal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? servings = null,Object? lines = null,Object? isHidden = null,Object? isEstimate = null,}) {
  return _then(_OwnMeal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<OwnMealLine>,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,isEstimate: null == isEstimate ? _self.isEstimate : isEstimate // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
