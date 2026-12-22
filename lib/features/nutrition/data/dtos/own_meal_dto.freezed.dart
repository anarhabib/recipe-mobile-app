// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'own_meal_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OwnMealDto {

 String get id; String get name; int get servings; List<OwnMealLineDto> get lines; bool get isHidden; bool get isEstimate;
/// Create a copy of OwnMealDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OwnMealDtoCopyWith<OwnMealDto> get copyWith => _$OwnMealDtoCopyWithImpl<OwnMealDto>(this as OwnMealDto, _$identity);

  /// Serializes this OwnMealDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OwnMealDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OwnMealDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.servings, _this.servings) || other.servings == _this.servings)&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&(identical(other.isHidden, _this.isHidden) || other.isHidden == _this.isHidden)&&(identical(other.isEstimate, _this.isEstimate) || other.isEstimate == _this.isEstimate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OwnMealDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.servings,const DeepCollectionEquality().hash(_this.lines),_this.isHidden,_this.isEstimate);
}

@override
String toString() {
  final _this = this as OwnMealDto;
  return 'OwnMealDto(id: ${_this.id}, name: ${_this.name}, servings: ${_this.servings}, lines: ${_this.lines}, isHidden: ${_this.isHidden}, isEstimate: ${_this.isEstimate})';
}


}

/// @nodoc
abstract mixin class $OwnMealDtoCopyWith<$Res>  {
  factory $OwnMealDtoCopyWith(OwnMealDto value, $Res Function(OwnMealDto) _then) = _$OwnMealDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, int servings, List<OwnMealLineDto> lines, bool isHidden, bool isEstimate
});




}
/// @nodoc
class _$OwnMealDtoCopyWithImpl<$Res>
    implements $OwnMealDtoCopyWith<$Res> {
  _$OwnMealDtoCopyWithImpl(this._self, this._then);

  final OwnMealDto _self;
  final $Res Function(OwnMealDto) _then;

/// Create a copy of OwnMealDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? servings = null,Object? lines = null,Object? isHidden = null,Object? isEstimate = null,}) {
  return _then(OwnMealDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<OwnMealLineDto>,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,isEstimate: null == isEstimate ? _self.isEstimate : isEstimate // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [OwnMealDto].
extension OwnMealDtoPatterns on OwnMealDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OwnMealDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OwnMealDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OwnMealDto value)  $default,){
final _that = this;
switch (_that) {
case _OwnMealDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OwnMealDto value)?  $default,){
final _that = this;
switch (_that) {
case _OwnMealDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int servings,  List<OwnMealLineDto> lines,  bool isHidden,  bool isEstimate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OwnMealDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int servings,  List<OwnMealLineDto> lines,  bool isHidden,  bool isEstimate)  $default,) {final _that = this;
switch (_that) {
case _OwnMealDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int servings,  List<OwnMealLineDto> lines,  bool isHidden,  bool isEstimate)?  $default,) {final _that = this;
switch (_that) {
case _OwnMealDto() when $default != null:
return $default(_that.id,_that.name,_that.servings,_that.lines,_that.isHidden,_that.isEstimate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OwnMealDto extends OwnMealDto {
  const _OwnMealDto({required this.id, required this.name, required this.servings, required  List<OwnMealLineDto> lines, this.isHidden = false, this.isEstimate = false}): _lines = lines,super._();
  factory _OwnMealDto.fromJson(Map<String, dynamic> json) => _$OwnMealDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  int servings;
 final  List<OwnMealLineDto> _lines;
@override List<OwnMealLineDto> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

@override@JsonKey() final  bool isHidden;
@override@JsonKey() final  bool isEstimate;

/// Create a copy of OwnMealDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OwnMealDtoCopyWith<_OwnMealDto> get copyWith => __$OwnMealDtoCopyWithImpl<_OwnMealDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OwnMealDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OwnMealDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.servings, servings) || other.servings == servings)&&const DeepCollectionEquality().equals(other.lines, _lines)&&(identical(other.isHidden, isHidden) || other.isHidden == isHidden)&&(identical(other.isEstimate, isEstimate) || other.isEstimate == isEstimate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,servings,const DeepCollectionEquality().hash(_lines),isHidden,isEstimate);
}

@override
String toString() {
    return 'OwnMealDto(id: $id, name: $name, servings: $servings, lines: $lines, isHidden: $isHidden, isEstimate: $isEstimate)';
}


}

/// @nodoc
abstract mixin class _$OwnMealDtoCopyWith<$Res> implements $OwnMealDtoCopyWith<$Res> {
  factory _$OwnMealDtoCopyWith(_OwnMealDto value, $Res Function(_OwnMealDto) _then) = __$OwnMealDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int servings, List<OwnMealLineDto> lines, bool isHidden, bool isEstimate
});




}
/// @nodoc
class __$OwnMealDtoCopyWithImpl<$Res>
    implements _$OwnMealDtoCopyWith<$Res> {
  __$OwnMealDtoCopyWithImpl(this._self, this._then);

  final _OwnMealDto _self;
  final $Res Function(_OwnMealDto) _then;

/// Create a copy of OwnMealDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? servings = null,Object? lines = null,Object? isHidden = null,Object? isEstimate = null,}) {
  return _then(_OwnMealDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<OwnMealLineDto>,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,isEstimate: null == isEstimate ? _self.isEstimate : isEstimate // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
