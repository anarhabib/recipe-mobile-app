// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sold_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SoldDto {

@JsonKey(name: 'as') String get way;@JsonKey(name: 'in') String get kind; List<double> get sizes; String get unit; double get gramsPerUnit;
/// Create a copy of SoldDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SoldDtoCopyWith<SoldDto> get copyWith => _$SoldDtoCopyWithImpl<SoldDto>(this as SoldDto, _$identity);

  /// Serializes this SoldDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SoldDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SoldDto&&(identical(other.way, _this.way) || other.way == _this.way)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&const DeepCollectionEquality().equals(other.sizes, _this.sizes)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.gramsPerUnit, _this.gramsPerUnit) || other.gramsPerUnit == _this.gramsPerUnit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SoldDto;
  return Object.hash(runtimeType,_this.way,_this.kind,const DeepCollectionEquality().hash(_this.sizes),_this.unit,_this.gramsPerUnit);
}

@override
String toString() {
  final _this = this as SoldDto;
  return 'SoldDto(way: ${_this.way}, kind: ${_this.kind}, sizes: ${_this.sizes}, unit: ${_this.unit}, gramsPerUnit: ${_this.gramsPerUnit})';
}


}

/// @nodoc
abstract mixin class $SoldDtoCopyWith<$Res>  {
  factory $SoldDtoCopyWith(SoldDto value, $Res Function(SoldDto) _then) = _$SoldDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'as') String way,@JsonKey(name: 'in') String kind, List<double> sizes, String unit, double gramsPerUnit
});




}
/// @nodoc
class _$SoldDtoCopyWithImpl<$Res>
    implements $SoldDtoCopyWith<$Res> {
  _$SoldDtoCopyWithImpl(this._self, this._then);

  final SoldDto _self;
  final $Res Function(SoldDto) _then;

/// Create a copy of SoldDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? way = null,Object? kind = null,Object? sizes = null,Object? unit = null,Object? gramsPerUnit = null,}) {
  return _then(SoldDto(
way: null == way ? _self.way : way // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,sizes: null == sizes ? _self.sizes : sizes // ignore: cast_nullable_to_non_nullable
as List<double>,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,gramsPerUnit: null == gramsPerUnit ? _self.gramsPerUnit : gramsPerUnit // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [SoldDto].
extension SoldDtoPatterns on SoldDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SoldDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SoldDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SoldDto value)  $default,){
final _that = this;
switch (_that) {
case _SoldDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SoldDto value)?  $default,){
final _that = this;
switch (_that) {
case _SoldDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'as')  String way, @JsonKey(name: 'in')  String kind,  List<double> sizes,  String unit,  double gramsPerUnit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SoldDto() when $default != null:
return $default(_that.way,_that.kind,_that.sizes,_that.unit,_that.gramsPerUnit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'as')  String way, @JsonKey(name: 'in')  String kind,  List<double> sizes,  String unit,  double gramsPerUnit)  $default,) {final _that = this;
switch (_that) {
case _SoldDto():
return $default(_that.way,_that.kind,_that.sizes,_that.unit,_that.gramsPerUnit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'as')  String way, @JsonKey(name: 'in')  String kind,  List<double> sizes,  String unit,  double gramsPerUnit)?  $default,) {final _that = this;
switch (_that) {
case _SoldDto() when $default != null:
return $default(_that.way,_that.kind,_that.sizes,_that.unit,_that.gramsPerUnit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SoldDto extends SoldDto {
  const _SoldDto({@JsonKey(name: 'as') required this.way, @JsonKey(name: 'in') this.kind = 'pack',  List<double> sizes = const <double>[], this.unit = 'g', this.gramsPerUnit = 1}): _sizes = sizes,super._();
  factory _SoldDto.fromJson(Map<String, dynamic> json) => _$SoldDtoFromJson(json);

@override@JsonKey(name: 'as') final  String way;
@override@JsonKey(name: 'in') final  String kind;
 final  List<double> _sizes;
@override@JsonKey() List<double> get sizes {
  if (_sizes is EqualUnmodifiableListView) return _sizes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sizes);
}

@override@JsonKey() final  String unit;
@override@JsonKey() final  double gramsPerUnit;

/// Create a copy of SoldDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SoldDtoCopyWith<_SoldDto> get copyWith => __$SoldDtoCopyWithImpl<_SoldDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SoldDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SoldDto&&(identical(other.way, way) || other.way == way)&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other.sizes, _sizes)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.gramsPerUnit, gramsPerUnit) || other.gramsPerUnit == gramsPerUnit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,way,kind,const DeepCollectionEquality().hash(_sizes),unit,gramsPerUnit);
}

@override
String toString() {
    return 'SoldDto(way: $way, kind: $kind, sizes: $sizes, unit: $unit, gramsPerUnit: $gramsPerUnit)';
}


}

/// @nodoc
abstract mixin class _$SoldDtoCopyWith<$Res> implements $SoldDtoCopyWith<$Res> {
  factory _$SoldDtoCopyWith(_SoldDto value, $Res Function(_SoldDto) _then) = __$SoldDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'as') String way,@JsonKey(name: 'in') String kind, List<double> sizes, String unit, double gramsPerUnit
});




}
/// @nodoc
class __$SoldDtoCopyWithImpl<$Res>
    implements _$SoldDtoCopyWith<$Res> {
  __$SoldDtoCopyWithImpl(this._self, this._then);

  final _SoldDto _self;
  final $Res Function(_SoldDto) _then;

/// Create a copy of SoldDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? way = null,Object? kind = null,Object? sizes = null,Object? unit = null,Object? gramsPerUnit = null,}) {
  return _then(_SoldDto(
way: null == way ? _self.way : way // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,sizes: null == sizes ? _self._sizes : sizes // ignore: cast_nullable_to_non_nullable
as List<double>,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,gramsPerUnit: null == gramsPerUnit ? _self.gramsPerUnit : gramsPerUnit // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
