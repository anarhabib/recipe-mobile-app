// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal_log_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MealLogDto {

/// Only the day, such as `2026-12-18`. Without a time and a time zone,
/// a meal stays on its day when the user travels.
 String get date; MealSlot get slot;/// A recipe's id, `own:` and an own meal's id, or `food:` and an
/// ingredient's id (then [servings] is the amount). Diaries saved before
/// own meals, and older app versions, keep working with only recipes:
/// they find no recipe with such an id and leave the meal out.
 String get recipeId; double get servings;
/// Create a copy of MealLogDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MealLogDtoCopyWith<MealLogDto> get copyWith => _$MealLogDtoCopyWithImpl<MealLogDto>(this as MealLogDto, _$identity);

  /// Serializes this MealLogDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MealLogDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MealLogDto&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.slot, _this.slot) || other.slot == _this.slot)&&(identical(other.recipeId, _this.recipeId) || other.recipeId == _this.recipeId)&&(identical(other.servings, _this.servings) || other.servings == _this.servings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MealLogDto;
  return Object.hash(runtimeType,_this.date,_this.slot,_this.recipeId,_this.servings);
}

@override
String toString() {
  final _this = this as MealLogDto;
  return 'MealLogDto(date: ${_this.date}, slot: ${_this.slot}, recipeId: ${_this.recipeId}, servings: ${_this.servings})';
}


}

/// @nodoc
abstract mixin class $MealLogDtoCopyWith<$Res>  {
  factory $MealLogDtoCopyWith(MealLogDto value, $Res Function(MealLogDto) _then) = _$MealLogDtoCopyWithImpl;
@useResult
$Res call({
 String date, MealSlot slot, String recipeId, double servings
});




}
/// @nodoc
class _$MealLogDtoCopyWithImpl<$Res>
    implements $MealLogDtoCopyWith<$Res> {
  _$MealLogDtoCopyWithImpl(this._self, this._then);

  final MealLogDto _self;
  final $Res Function(MealLogDto) _then;

/// Create a copy of MealLogDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? slot = null,Object? recipeId = null,Object? servings = null,}) {
  return _then(MealLogDto(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as MealSlot,recipeId: null == recipeId ? _self.recipeId : recipeId // ignore: cast_nullable_to_non_nullable
as String,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [MealLogDto].
extension MealLogDtoPatterns on MealLogDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MealLogDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MealLogDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MealLogDto value)  $default,){
final _that = this;
switch (_that) {
case _MealLogDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MealLogDto value)?  $default,){
final _that = this;
switch (_that) {
case _MealLogDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  MealSlot slot,  String recipeId,  double servings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MealLogDto() when $default != null:
return $default(_that.date,_that.slot,_that.recipeId,_that.servings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  MealSlot slot,  String recipeId,  double servings)  $default,) {final _that = this;
switch (_that) {
case _MealLogDto():
return $default(_that.date,_that.slot,_that.recipeId,_that.servings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  MealSlot slot,  String recipeId,  double servings)?  $default,) {final _that = this;
switch (_that) {
case _MealLogDto() when $default != null:
return $default(_that.date,_that.slot,_that.recipeId,_that.servings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MealLogDto extends MealLogDto {
  const _MealLogDto({required this.date, required this.slot, required this.recipeId, required this.servings}): super._();
  factory _MealLogDto.fromJson(Map<String, dynamic> json) => _$MealLogDtoFromJson(json);

/// Only the day, such as `2026-12-18`. Without a time and a time zone,
/// a meal stays on its day when the user travels.
@override final  String date;
@override final  MealSlot slot;
/// A recipe's id, `own:` and an own meal's id, or `food:` and an
/// ingredient's id (then [servings] is the amount). Diaries saved before
/// own meals, and older app versions, keep working with only recipes:
/// they find no recipe with such an id and leave the meal out.
@override final  String recipeId;
@override final  double servings;

/// Create a copy of MealLogDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MealLogDtoCopyWith<_MealLogDto> get copyWith => __$MealLogDtoCopyWithImpl<_MealLogDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MealLogDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MealLogDto&&(identical(other.date, date) || other.date == date)&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.recipeId, recipeId) || other.recipeId == recipeId)&&(identical(other.servings, servings) || other.servings == servings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,slot,recipeId,servings);
}

@override
String toString() {
    return 'MealLogDto(date: $date, slot: $slot, recipeId: $recipeId, servings: $servings)';
}


}

/// @nodoc
abstract mixin class _$MealLogDtoCopyWith<$Res> implements $MealLogDtoCopyWith<$Res> {
  factory _$MealLogDtoCopyWith(_MealLogDto value, $Res Function(_MealLogDto) _then) = __$MealLogDtoCopyWithImpl;
@override @useResult
$Res call({
 String date, MealSlot slot, String recipeId, double servings
});




}
/// @nodoc
class __$MealLogDtoCopyWithImpl<$Res>
    implements _$MealLogDtoCopyWith<$Res> {
  __$MealLogDtoCopyWithImpl(this._self, this._then);

  final _MealLogDto _self;
  final $Res Function(_MealLogDto) _then;

/// Create a copy of MealLogDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? slot = null,Object? recipeId = null,Object? servings = null,}) {
  return _then(_MealLogDto(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as MealSlot,recipeId: null == recipeId ? _self.recipeId : recipeId // ignore: cast_nullable_to_non_nullable
as String,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
