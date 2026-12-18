// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'basket_entry_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BasketEntryDto {

 String get recipeId; int get servings; List<String> get ingredientIds; List<String> get boughtIds;
/// Create a copy of BasketEntryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BasketEntryDtoCopyWith<BasketEntryDto> get copyWith => _$BasketEntryDtoCopyWithImpl<BasketEntryDto>(this as BasketEntryDto, _$identity);

  /// Serializes this BasketEntryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BasketEntryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BasketEntryDto&&(identical(other.recipeId, _this.recipeId) || other.recipeId == _this.recipeId)&&(identical(other.servings, _this.servings) || other.servings == _this.servings)&&const DeepCollectionEquality().equals(other.ingredientIds, _this.ingredientIds)&&const DeepCollectionEquality().equals(other.boughtIds, _this.boughtIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BasketEntryDto;
  return Object.hash(runtimeType,_this.recipeId,_this.servings,const DeepCollectionEquality().hash(_this.ingredientIds),const DeepCollectionEquality().hash(_this.boughtIds));
}

@override
String toString() {
  final _this = this as BasketEntryDto;
  return 'BasketEntryDto(recipeId: ${_this.recipeId}, servings: ${_this.servings}, ingredientIds: ${_this.ingredientIds}, boughtIds: ${_this.boughtIds})';
}


}

/// @nodoc
abstract mixin class $BasketEntryDtoCopyWith<$Res>  {
  factory $BasketEntryDtoCopyWith(BasketEntryDto value, $Res Function(BasketEntryDto) _then) = _$BasketEntryDtoCopyWithImpl;
@useResult
$Res call({
 String recipeId, int servings, List<String> ingredientIds, List<String> boughtIds
});




}
/// @nodoc
class _$BasketEntryDtoCopyWithImpl<$Res>
    implements $BasketEntryDtoCopyWith<$Res> {
  _$BasketEntryDtoCopyWithImpl(this._self, this._then);

  final BasketEntryDto _self;
  final $Res Function(BasketEntryDto) _then;

/// Create a copy of BasketEntryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? recipeId = null,Object? servings = null,Object? ingredientIds = null,Object? boughtIds = null,}) {
  return _then(BasketEntryDto(
recipeId: null == recipeId ? _self.recipeId : recipeId // ignore: cast_nullable_to_non_nullable
as String,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,ingredientIds: null == ingredientIds ? _self.ingredientIds : ingredientIds // ignore: cast_nullable_to_non_nullable
as List<String>,boughtIds: null == boughtIds ? _self.boughtIds : boughtIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [BasketEntryDto].
extension BasketEntryDtoPatterns on BasketEntryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BasketEntryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BasketEntryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BasketEntryDto value)  $default,){
final _that = this;
switch (_that) {
case _BasketEntryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BasketEntryDto value)?  $default,){
final _that = this;
switch (_that) {
case _BasketEntryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String recipeId,  int servings,  List<String> ingredientIds,  List<String> boughtIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BasketEntryDto() when $default != null:
return $default(_that.recipeId,_that.servings,_that.ingredientIds,_that.boughtIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String recipeId,  int servings,  List<String> ingredientIds,  List<String> boughtIds)  $default,) {final _that = this;
switch (_that) {
case _BasketEntryDto():
return $default(_that.recipeId,_that.servings,_that.ingredientIds,_that.boughtIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String recipeId,  int servings,  List<String> ingredientIds,  List<String> boughtIds)?  $default,) {final _that = this;
switch (_that) {
case _BasketEntryDto() when $default != null:
return $default(_that.recipeId,_that.servings,_that.ingredientIds,_that.boughtIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BasketEntryDto extends BasketEntryDto {
  const _BasketEntryDto({required this.recipeId, required this.servings, required  List<String> ingredientIds, required  List<String> boughtIds}): _ingredientIds = ingredientIds,_boughtIds = boughtIds,super._();
  factory _BasketEntryDto.fromJson(Map<String, dynamic> json) => _$BasketEntryDtoFromJson(json);

@override final  String recipeId;
@override final  int servings;
 final  List<String> _ingredientIds;
@override List<String> get ingredientIds {
  if (_ingredientIds is EqualUnmodifiableListView) return _ingredientIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ingredientIds);
}

 final  List<String> _boughtIds;
@override List<String> get boughtIds {
  if (_boughtIds is EqualUnmodifiableListView) return _boughtIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_boughtIds);
}


/// Create a copy of BasketEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BasketEntryDtoCopyWith<_BasketEntryDto> get copyWith => __$BasketEntryDtoCopyWithImpl<_BasketEntryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BasketEntryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BasketEntryDto&&(identical(other.recipeId, recipeId) || other.recipeId == recipeId)&&(identical(other.servings, servings) || other.servings == servings)&&const DeepCollectionEquality().equals(other.ingredientIds, _ingredientIds)&&const DeepCollectionEquality().equals(other.boughtIds, _boughtIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,recipeId,servings,const DeepCollectionEquality().hash(_ingredientIds),const DeepCollectionEquality().hash(_boughtIds));
}

@override
String toString() {
    return 'BasketEntryDto(recipeId: $recipeId, servings: $servings, ingredientIds: $ingredientIds, boughtIds: $boughtIds)';
}


}

/// @nodoc
abstract mixin class _$BasketEntryDtoCopyWith<$Res> implements $BasketEntryDtoCopyWith<$Res> {
  factory _$BasketEntryDtoCopyWith(_BasketEntryDto value, $Res Function(_BasketEntryDto) _then) = __$BasketEntryDtoCopyWithImpl;
@override @useResult
$Res call({
 String recipeId, int servings, List<String> ingredientIds, List<String> boughtIds
});




}
/// @nodoc
class __$BasketEntryDtoCopyWithImpl<$Res>
    implements _$BasketEntryDtoCopyWith<$Res> {
  __$BasketEntryDtoCopyWithImpl(this._self, this._then);

  final _BasketEntryDto _self;
  final $Res Function(_BasketEntryDto) _then;

/// Create a copy of BasketEntryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? recipeId = null,Object? servings = null,Object? ingredientIds = null,Object? boughtIds = null,}) {
  return _then(_BasketEntryDto(
recipeId: null == recipeId ? _self.recipeId : recipeId // ignore: cast_nullable_to_non_nullable
as String,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,ingredientIds: null == ingredientIds ? _self._ingredientIds : ingredientIds // ignore: cast_nullable_to_non_nullable
as List<String>,boughtIds: null == boughtIds ? _self._boughtIds : boughtIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
