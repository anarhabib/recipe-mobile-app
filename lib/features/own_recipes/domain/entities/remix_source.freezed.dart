// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'remix_source.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RemixSource {

/// Its id among all recipes, such as `shah-plov` or `by:<author>:k3x9`.
 String get recipeId;/// The unique name of the user who wrote it, without the @. Null for one
/// of the app's recipes, and when the author can't be named any more.
 String? get handle;
/// Create a copy of RemixSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemixSourceCopyWith<RemixSource> get copyWith => _$RemixSourceCopyWithImpl<RemixSource>(this as RemixSource, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RemixSource;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemixSource&&(identical(other.recipeId, _this.recipeId) || other.recipeId == _this.recipeId)&&(identical(other.handle, _this.handle) || other.handle == _this.handle));
}


@override
int get hashCode {
  final _this = this as RemixSource;
  return Object.hash(runtimeType,_this.recipeId,_this.handle);
}

@override
String toString() {
  final _this = this as RemixSource;
  return 'RemixSource(recipeId: ${_this.recipeId}, handle: ${_this.handle})';
}


}

/// @nodoc
abstract mixin class $RemixSourceCopyWith<$Res>  {
  factory $RemixSourceCopyWith(RemixSource value, $Res Function(RemixSource) _then) = _$RemixSourceCopyWithImpl;
@useResult
$Res call({
 String recipeId, String? handle
});




}
/// @nodoc
class _$RemixSourceCopyWithImpl<$Res>
    implements $RemixSourceCopyWith<$Res> {
  _$RemixSourceCopyWithImpl(this._self, this._then);

  final RemixSource _self;
  final $Res Function(RemixSource) _then;

/// Create a copy of RemixSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? recipeId = null,Object? handle = freezed,}) {
  return _then(RemixSource(
recipeId: null == recipeId ? _self.recipeId : recipeId // ignore: cast_nullable_to_non_nullable
as String,handle: freezed == handle ? _self.handle : handle // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RemixSource].
extension RemixSourcePatterns on RemixSource {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RemixSource value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RemixSource() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RemixSource value)  $default,){
final _that = this;
switch (_that) {
case _RemixSource():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RemixSource value)?  $default,){
final _that = this;
switch (_that) {
case _RemixSource() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String recipeId,  String? handle)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RemixSource() when $default != null:
return $default(_that.recipeId,_that.handle);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String recipeId,  String? handle)  $default,) {final _that = this;
switch (_that) {
case _RemixSource():
return $default(_that.recipeId,_that.handle);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String recipeId,  String? handle)?  $default,) {final _that = this;
switch (_that) {
case _RemixSource() when $default != null:
return $default(_that.recipeId,_that.handle);case _:
  return null;

}
}

}

/// @nodoc


class _RemixSource extends RemixSource {
  const _RemixSource({required this.recipeId, this.handle}): super._();
  

/// Its id among all recipes, such as `shah-plov` or `by:<author>:k3x9`.
@override final  String recipeId;
/// The unique name of the user who wrote it, without the @. Null for one
/// of the app's recipes, and when the author can't be named any more.
@override final  String? handle;

/// Create a copy of RemixSource
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemixSourceCopyWith<_RemixSource> get copyWith => __$RemixSourceCopyWithImpl<_RemixSource>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemixSource&&(identical(other.recipeId, recipeId) || other.recipeId == recipeId)&&(identical(other.handle, handle) || other.handle == handle));
}


@override
int get hashCode {
    return Object.hash(runtimeType,recipeId,handle);
}

@override
String toString() {
    return 'RemixSource(recipeId: $recipeId, handle: $handle)';
}


}

/// @nodoc
abstract mixin class _$RemixSourceCopyWith<$Res> implements $RemixSourceCopyWith<$Res> {
  factory _$RemixSourceCopyWith(_RemixSource value, $Res Function(_RemixSource) _then) = __$RemixSourceCopyWithImpl;
@override @useResult
$Res call({
 String recipeId, String? handle
});




}
/// @nodoc
class __$RemixSourceCopyWithImpl<$Res>
    implements _$RemixSourceCopyWith<$Res> {
  __$RemixSourceCopyWithImpl(this._self, this._then);

  final _RemixSource _self;
  final $Res Function(_RemixSource) _then;

/// Create a copy of RemixSource
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? recipeId = null,Object? handle = freezed,}) {
  return _then(_RemixSource(
recipeId: null == recipeId ? _self.recipeId : recipeId // ignore: cast_nullable_to_non_nullable
as String,handle: freezed == handle ? _self.handle : handle // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
