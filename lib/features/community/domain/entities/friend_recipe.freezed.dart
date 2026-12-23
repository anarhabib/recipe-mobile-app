// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'friend_recipe.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FriendRecipe {

 String get authorId;/// The author's unique name, without the @.
 String get handle; DateTime get sharedAt;/// The recipe as its author wrote it. Hidden when it is no longer
/// shared: the days it was eaten keep their numbers.
 OwnRecipe get recipe; String? get displayName;/// The file name of the author's own photo.
 String? get authorPhoto;
/// Create a copy of FriendRecipe
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FriendRecipeCopyWith<FriendRecipe> get copyWith => _$FriendRecipeCopyWithImpl<FriendRecipe>(this as FriendRecipe, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FriendRecipe;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FriendRecipe&&(identical(other.authorId, _this.authorId) || other.authorId == _this.authorId)&&(identical(other.handle, _this.handle) || other.handle == _this.handle)&&(identical(other.sharedAt, _this.sharedAt) || other.sharedAt == _this.sharedAt)&&(identical(other.recipe, _this.recipe) || other.recipe == _this.recipe)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&(identical(other.authorPhoto, _this.authorPhoto) || other.authorPhoto == _this.authorPhoto));
}


@override
int get hashCode {
  final _this = this as FriendRecipe;
  return Object.hash(runtimeType,_this.authorId,_this.handle,_this.sharedAt,_this.recipe,_this.displayName,_this.authorPhoto);
}

@override
String toString() {
  final _this = this as FriendRecipe;
  return 'FriendRecipe(authorId: ${_this.authorId}, handle: ${_this.handle}, sharedAt: ${_this.sharedAt}, recipe: ${_this.recipe}, displayName: ${_this.displayName}, authorPhoto: ${_this.authorPhoto})';
}


}

/// @nodoc
abstract mixin class $FriendRecipeCopyWith<$Res>  {
  factory $FriendRecipeCopyWith(FriendRecipe value, $Res Function(FriendRecipe) _then) = _$FriendRecipeCopyWithImpl;
@useResult
$Res call({
 String authorId, String handle, DateTime sharedAt, OwnRecipe recipe, String? displayName, String? authorPhoto
});


$OwnRecipeCopyWith<$Res> get recipe;

}
/// @nodoc
class _$FriendRecipeCopyWithImpl<$Res>
    implements $FriendRecipeCopyWith<$Res> {
  _$FriendRecipeCopyWithImpl(this._self, this._then);

  final FriendRecipe _self;
  final $Res Function(FriendRecipe) _then;

/// Create a copy of FriendRecipe
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? authorId = null,Object? handle = null,Object? sharedAt = null,Object? recipe = null,Object? displayName = freezed,Object? authorPhoto = freezed,}) {
  return _then(FriendRecipe(
authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,handle: null == handle ? _self.handle : handle // ignore: cast_nullable_to_non_nullable
as String,sharedAt: null == sharedAt ? _self.sharedAt : sharedAt // ignore: cast_nullable_to_non_nullable
as DateTime,recipe: null == recipe ? _self.recipe : recipe // ignore: cast_nullable_to_non_nullable
as OwnRecipe,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,authorPhoto: freezed == authorPhoto ? _self.authorPhoto : authorPhoto // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of FriendRecipe
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OwnRecipeCopyWith<$Res> get recipe {
  
  return $OwnRecipeCopyWith<$Res>(_self.recipe, (value) {
    return _then(_self.copyWith(recipe: value));
  });
}
}


/// Adds pattern-matching-related methods to [FriendRecipe].
extension FriendRecipePatterns on FriendRecipe {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FriendRecipe value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FriendRecipe() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FriendRecipe value)  $default,){
final _that = this;
switch (_that) {
case _FriendRecipe():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FriendRecipe value)?  $default,){
final _that = this;
switch (_that) {
case _FriendRecipe() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String authorId,  String handle,  DateTime sharedAt,  OwnRecipe recipe,  String? displayName,  String? authorPhoto)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FriendRecipe() when $default != null:
return $default(_that.authorId,_that.handle,_that.sharedAt,_that.recipe,_that.displayName,_that.authorPhoto);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String authorId,  String handle,  DateTime sharedAt,  OwnRecipe recipe,  String? displayName,  String? authorPhoto)  $default,) {final _that = this;
switch (_that) {
case _FriendRecipe():
return $default(_that.authorId,_that.handle,_that.sharedAt,_that.recipe,_that.displayName,_that.authorPhoto);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String authorId,  String handle,  DateTime sharedAt,  OwnRecipe recipe,  String? displayName,  String? authorPhoto)?  $default,) {final _that = this;
switch (_that) {
case _FriendRecipe() when $default != null:
return $default(_that.authorId,_that.handle,_that.sharedAt,_that.recipe,_that.displayName,_that.authorPhoto);case _:
  return null;

}
}

}

/// @nodoc


class _FriendRecipe extends FriendRecipe {
  const _FriendRecipe({required this.authorId, required this.handle, required this.sharedAt, required this.recipe, this.displayName, this.authorPhoto}): super._();
  

@override final  String authorId;
/// The author's unique name, without the @.
@override final  String handle;
@override final  DateTime sharedAt;
/// The recipe as its author wrote it. Hidden when it is no longer
/// shared: the days it was eaten keep their numbers.
@override final  OwnRecipe recipe;
@override final  String? displayName;
/// The file name of the author's own photo.
@override final  String? authorPhoto;

/// Create a copy of FriendRecipe
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FriendRecipeCopyWith<_FriendRecipe> get copyWith => __$FriendRecipeCopyWithImpl<_FriendRecipe>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FriendRecipe&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.handle, handle) || other.handle == handle)&&(identical(other.sharedAt, sharedAt) || other.sharedAt == sharedAt)&&(identical(other.recipe, recipe) || other.recipe == recipe)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.authorPhoto, authorPhoto) || other.authorPhoto == authorPhoto));
}


@override
int get hashCode {
    return Object.hash(runtimeType,authorId,handle,sharedAt,recipe,displayName,authorPhoto);
}

@override
String toString() {
    return 'FriendRecipe(authorId: $authorId, handle: $handle, sharedAt: $sharedAt, recipe: $recipe, displayName: $displayName, authorPhoto: $authorPhoto)';
}


}

/// @nodoc
abstract mixin class _$FriendRecipeCopyWith<$Res> implements $FriendRecipeCopyWith<$Res> {
  factory _$FriendRecipeCopyWith(_FriendRecipe value, $Res Function(_FriendRecipe) _then) = __$FriendRecipeCopyWithImpl;
@override @useResult
$Res call({
 String authorId, String handle, DateTime sharedAt, OwnRecipe recipe, String? displayName, String? authorPhoto
});


@override $OwnRecipeCopyWith<$Res> get recipe;

}
/// @nodoc
class __$FriendRecipeCopyWithImpl<$Res>
    implements _$FriendRecipeCopyWith<$Res> {
  __$FriendRecipeCopyWithImpl(this._self, this._then);

  final _FriendRecipe _self;
  final $Res Function(_FriendRecipe) _then;

/// Create a copy of FriendRecipe
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? authorId = null,Object? handle = null,Object? sharedAt = null,Object? recipe = null,Object? displayName = freezed,Object? authorPhoto = freezed,}) {
  return _then(_FriendRecipe(
authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,handle: null == handle ? _self.handle : handle // ignore: cast_nullable_to_non_nullable
as String,sharedAt: null == sharedAt ? _self.sharedAt : sharedAt // ignore: cast_nullable_to_non_nullable
as DateTime,recipe: null == recipe ? _self.recipe : recipe // ignore: cast_nullable_to_non_nullable
as OwnRecipe,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,authorPhoto: freezed == authorPhoto ? _self.authorPhoto : authorPhoto // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of FriendRecipe
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OwnRecipeCopyWith<$Res> get recipe {
  
  return $OwnRecipeCopyWith<$Res>(_self.recipe, (value) {
    return _then(_self.copyWith(recipe: value));
  });
}
}

// dart format on
