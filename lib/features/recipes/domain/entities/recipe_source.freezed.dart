// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recipe_source.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecipeSource {

 String get name; Uri get url; SourceCovers get covers;
/// Create a copy of RecipeSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeSourceCopyWith<RecipeSource> get copyWith => _$RecipeSourceCopyWithImpl<RecipeSource>(this as RecipeSource, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RecipeSource;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeSource&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.covers, _this.covers) || other.covers == _this.covers));
}


@override
int get hashCode {
  final _this = this as RecipeSource;
  return Object.hash(runtimeType,_this.name,_this.url,_this.covers);
}

@override
String toString() {
  final _this = this as RecipeSource;
  return 'RecipeSource(name: ${_this.name}, url: ${_this.url}, covers: ${_this.covers})';
}


}

/// @nodoc
abstract mixin class $RecipeSourceCopyWith<$Res>  {
  factory $RecipeSourceCopyWith(RecipeSource value, $Res Function(RecipeSource) _then) = _$RecipeSourceCopyWithImpl;
@useResult
$Res call({
 String name, Uri url, SourceCovers covers
});




}
/// @nodoc
class _$RecipeSourceCopyWithImpl<$Res>
    implements $RecipeSourceCopyWith<$Res> {
  _$RecipeSourceCopyWithImpl(this._self, this._then);

  final RecipeSource _self;
  final $Res Function(RecipeSource) _then;

/// Create a copy of RecipeSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? url = null,Object? covers = null,}) {
  return _then(RecipeSource(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as Uri,covers: null == covers ? _self.covers : covers // ignore: cast_nullable_to_non_nullable
as SourceCovers,
  ));
}

}


/// Adds pattern-matching-related methods to [RecipeSource].
extension RecipeSourcePatterns on RecipeSource {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeSource value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeSource() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeSource value)  $default,){
final _that = this;
switch (_that) {
case _RecipeSource():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeSource value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeSource() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  Uri url,  SourceCovers covers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeSource() when $default != null:
return $default(_that.name,_that.url,_that.covers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  Uri url,  SourceCovers covers)  $default,) {final _that = this;
switch (_that) {
case _RecipeSource():
return $default(_that.name,_that.url,_that.covers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  Uri url,  SourceCovers covers)?  $default,) {final _that = this;
switch (_that) {
case _RecipeSource() when $default != null:
return $default(_that.name,_that.url,_that.covers);case _:
  return null;

}
}

}

/// @nodoc


class _RecipeSource implements RecipeSource {
  const _RecipeSource({required this.name, required this.url, required this.covers});
  

@override final  String name;
@override final  Uri url;
@override final  SourceCovers covers;

/// Create a copy of RecipeSource
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeSourceCopyWith<_RecipeSource> get copyWith => __$RecipeSourceCopyWithImpl<_RecipeSource>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeSource&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url)&&(identical(other.covers, covers) || other.covers == covers));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,url,covers);
}

@override
String toString() {
    return 'RecipeSource(name: $name, url: $url, covers: $covers)';
}


}

/// @nodoc
abstract mixin class _$RecipeSourceCopyWith<$Res> implements $RecipeSourceCopyWith<$Res> {
  factory _$RecipeSourceCopyWith(_RecipeSource value, $Res Function(_RecipeSource) _then) = __$RecipeSourceCopyWithImpl;
@override @useResult
$Res call({
 String name, Uri url, SourceCovers covers
});




}
/// @nodoc
class __$RecipeSourceCopyWithImpl<$Res>
    implements _$RecipeSourceCopyWith<$Res> {
  __$RecipeSourceCopyWithImpl(this._self, this._then);

  final _RecipeSource _self;
  final $Res Function(_RecipeSource) _then;

/// Create a copy of RecipeSource
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? url = null,Object? covers = null,}) {
  return _then(_RecipeSource(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as Uri,covers: null == covers ? _self.covers : covers // ignore: cast_nullable_to_non_nullable
as SourceCovers,
  ));
}


}

// dart format on
