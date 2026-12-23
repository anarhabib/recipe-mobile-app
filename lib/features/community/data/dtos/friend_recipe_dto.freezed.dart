// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'friend_recipe_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FriendRecipeDto {

 String get authorId; String get handle; String? get displayName; String? get authorPhoto; DateTime get sharedAt; OwnRecipeDto get recipe;
/// Create a copy of FriendRecipeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FriendRecipeDtoCopyWith<FriendRecipeDto> get copyWith => _$FriendRecipeDtoCopyWithImpl<FriendRecipeDto>(this as FriendRecipeDto, _$identity);

  /// Serializes this FriendRecipeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FriendRecipeDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FriendRecipeDto&&(identical(other.authorId, _this.authorId) || other.authorId == _this.authorId)&&(identical(other.handle, _this.handle) || other.handle == _this.handle)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&(identical(other.authorPhoto, _this.authorPhoto) || other.authorPhoto == _this.authorPhoto)&&(identical(other.sharedAt, _this.sharedAt) || other.sharedAt == _this.sharedAt)&&(identical(other.recipe, _this.recipe) || other.recipe == _this.recipe));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FriendRecipeDto;
  return Object.hash(runtimeType,_this.authorId,_this.handle,_this.displayName,_this.authorPhoto,_this.sharedAt,_this.recipe);
}

@override
String toString() {
  final _this = this as FriendRecipeDto;
  return 'FriendRecipeDto(authorId: ${_this.authorId}, handle: ${_this.handle}, displayName: ${_this.displayName}, authorPhoto: ${_this.authorPhoto}, sharedAt: ${_this.sharedAt}, recipe: ${_this.recipe})';
}


}

/// @nodoc
abstract mixin class $FriendRecipeDtoCopyWith<$Res>  {
  factory $FriendRecipeDtoCopyWith(FriendRecipeDto value, $Res Function(FriendRecipeDto) _then) = _$FriendRecipeDtoCopyWithImpl;
@useResult
$Res call({
 String authorId, String handle, String? displayName, String? authorPhoto, DateTime sharedAt, OwnRecipeDto recipe
});


$OwnRecipeDtoCopyWith<$Res> get recipe;

}
/// @nodoc
class _$FriendRecipeDtoCopyWithImpl<$Res>
    implements $FriendRecipeDtoCopyWith<$Res> {
  _$FriendRecipeDtoCopyWithImpl(this._self, this._then);

  final FriendRecipeDto _self;
  final $Res Function(FriendRecipeDto) _then;

/// Create a copy of FriendRecipeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? authorId = null,Object? handle = null,Object? displayName = freezed,Object? authorPhoto = freezed,Object? sharedAt = null,Object? recipe = null,}) {
  return _then(FriendRecipeDto(
authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,handle: null == handle ? _self.handle : handle // ignore: cast_nullable_to_non_nullable
as String,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,authorPhoto: freezed == authorPhoto ? _self.authorPhoto : authorPhoto // ignore: cast_nullable_to_non_nullable
as String?,sharedAt: null == sharedAt ? _self.sharedAt : sharedAt // ignore: cast_nullable_to_non_nullable
as DateTime,recipe: null == recipe ? _self.recipe : recipe // ignore: cast_nullable_to_non_nullable
as OwnRecipeDto,
  ));
}
/// Create a copy of FriendRecipeDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OwnRecipeDtoCopyWith<$Res> get recipe {
  
  return $OwnRecipeDtoCopyWith<$Res>(_self.recipe, (value) {
    return _then(_self.copyWith(recipe: value));
  });
}
}


/// Adds pattern-matching-related methods to [FriendRecipeDto].
extension FriendRecipeDtoPatterns on FriendRecipeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FriendRecipeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FriendRecipeDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FriendRecipeDto value)  $default,){
final _that = this;
switch (_that) {
case _FriendRecipeDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FriendRecipeDto value)?  $default,){
final _that = this;
switch (_that) {
case _FriendRecipeDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String authorId,  String handle,  String? displayName,  String? authorPhoto,  DateTime sharedAt,  OwnRecipeDto recipe)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FriendRecipeDto() when $default != null:
return $default(_that.authorId,_that.handle,_that.displayName,_that.authorPhoto,_that.sharedAt,_that.recipe);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String authorId,  String handle,  String? displayName,  String? authorPhoto,  DateTime sharedAt,  OwnRecipeDto recipe)  $default,) {final _that = this;
switch (_that) {
case _FriendRecipeDto():
return $default(_that.authorId,_that.handle,_that.displayName,_that.authorPhoto,_that.sharedAt,_that.recipe);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String authorId,  String handle,  String? displayName,  String? authorPhoto,  DateTime sharedAt,  OwnRecipeDto recipe)?  $default,) {final _that = this;
switch (_that) {
case _FriendRecipeDto() when $default != null:
return $default(_that.authorId,_that.handle,_that.displayName,_that.authorPhoto,_that.sharedAt,_that.recipe);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FriendRecipeDto extends FriendRecipeDto {
  const _FriendRecipeDto({required this.authorId, required this.handle, required this.displayName, required this.authorPhoto, required this.sharedAt, required this.recipe}): super._();
  factory _FriendRecipeDto.fromJson(Map<String, dynamic> json) => _$FriendRecipeDtoFromJson(json);

@override final  String authorId;
@override final  String handle;
@override final  String? displayName;
@override final  String? authorPhoto;
@override final  DateTime sharedAt;
@override final  OwnRecipeDto recipe;

/// Create a copy of FriendRecipeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FriendRecipeDtoCopyWith<_FriendRecipeDto> get copyWith => __$FriendRecipeDtoCopyWithImpl<_FriendRecipeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FriendRecipeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FriendRecipeDto&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.handle, handle) || other.handle == handle)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.authorPhoto, authorPhoto) || other.authorPhoto == authorPhoto)&&(identical(other.sharedAt, sharedAt) || other.sharedAt == sharedAt)&&(identical(other.recipe, recipe) || other.recipe == recipe));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,authorId,handle,displayName,authorPhoto,sharedAt,recipe);
}

@override
String toString() {
    return 'FriendRecipeDto(authorId: $authorId, handle: $handle, displayName: $displayName, authorPhoto: $authorPhoto, sharedAt: $sharedAt, recipe: $recipe)';
}


}

/// @nodoc
abstract mixin class _$FriendRecipeDtoCopyWith<$Res> implements $FriendRecipeDtoCopyWith<$Res> {
  factory _$FriendRecipeDtoCopyWith(_FriendRecipeDto value, $Res Function(_FriendRecipeDto) _then) = __$FriendRecipeDtoCopyWithImpl;
@override @useResult
$Res call({
 String authorId, String handle, String? displayName, String? authorPhoto, DateTime sharedAt, OwnRecipeDto recipe
});


@override $OwnRecipeDtoCopyWith<$Res> get recipe;

}
/// @nodoc
class __$FriendRecipeDtoCopyWithImpl<$Res>
    implements _$FriendRecipeDtoCopyWith<$Res> {
  __$FriendRecipeDtoCopyWithImpl(this._self, this._then);

  final _FriendRecipeDto _self;
  final $Res Function(_FriendRecipeDto) _then;

/// Create a copy of FriendRecipeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? authorId = null,Object? handle = null,Object? displayName = freezed,Object? authorPhoto = freezed,Object? sharedAt = null,Object? recipe = null,}) {
  return _then(_FriendRecipeDto(
authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,handle: null == handle ? _self.handle : handle // ignore: cast_nullable_to_non_nullable
as String,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,authorPhoto: freezed == authorPhoto ? _self.authorPhoto : authorPhoto // ignore: cast_nullable_to_non_nullable
as String?,sharedAt: null == sharedAt ? _self.sharedAt : sharedAt // ignore: cast_nullable_to_non_nullable
as DateTime,recipe: null == recipe ? _self.recipe : recipe // ignore: cast_nullable_to_non_nullable
as OwnRecipeDto,
  ));
}

/// Create a copy of FriendRecipeDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OwnRecipeDtoCopyWith<$Res> get recipe {
  
  return $OwnRecipeDtoCopyWith<$Res>(_self.recipe, (value) {
    return _then(_self.copyWith(recipe: value));
  });
}
}

// dart format on
