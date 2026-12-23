// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recipe_cooks.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RecipeCooks {

/// How many people cooked it. More than [posts] when the user doesn't
/// follow all of them.
 int get count;/// The photos the user may see: their own first, then the newest.
 List<CookedPost> get posts;
/// Create a copy of RecipeCooks
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeCooksCopyWith<RecipeCooks> get copyWith => _$RecipeCooksCopyWithImpl<RecipeCooks>(this as RecipeCooks, _$identity);

  /// Serializes this RecipeCooks to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipeCooks;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeCooks&&(identical(other.count, _this.count) || other.count == _this.count)&&const DeepCollectionEquality().equals(other.posts, _this.posts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipeCooks;
  return Object.hash(runtimeType,_this.count,const DeepCollectionEquality().hash(_this.posts));
}

@override
String toString() {
  final _this = this as RecipeCooks;
  return 'RecipeCooks(count: ${_this.count}, posts: ${_this.posts})';
}


}

/// @nodoc
abstract mixin class $RecipeCooksCopyWith<$Res>  {
  factory $RecipeCooksCopyWith(RecipeCooks value, $Res Function(RecipeCooks) _then) = _$RecipeCooksCopyWithImpl;
@useResult
$Res call({
 int count, List<CookedPost> posts
});




}
/// @nodoc
class _$RecipeCooksCopyWithImpl<$Res>
    implements $RecipeCooksCopyWith<$Res> {
  _$RecipeCooksCopyWithImpl(this._self, this._then);

  final RecipeCooks _self;
  final $Res Function(RecipeCooks) _then;

/// Create a copy of RecipeCooks
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? posts = null,}) {
  return _then(RecipeCooks(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,posts: null == posts ? _self.posts : posts // ignore: cast_nullable_to_non_nullable
as List<CookedPost>,
  ));
}

}


/// Adds pattern-matching-related methods to [RecipeCooks].
extension RecipeCooksPatterns on RecipeCooks {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeCooks value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeCooks() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeCooks value)  $default,){
final _that = this;
switch (_that) {
case _RecipeCooks():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeCooks value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeCooks() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  List<CookedPost> posts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeCooks() when $default != null:
return $default(_that.count,_that.posts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  List<CookedPost> posts)  $default,) {final _that = this;
switch (_that) {
case _RecipeCooks():
return $default(_that.count,_that.posts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  List<CookedPost> posts)?  $default,) {final _that = this;
switch (_that) {
case _RecipeCooks() when $default != null:
return $default(_that.count,_that.posts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecipeCooks extends RecipeCooks {
  const _RecipeCooks({this.count = 0,  List<CookedPost> posts = const <CookedPost>[]}): _posts = posts,super._();
  factory _RecipeCooks.fromJson(Map<String, dynamic> json) => _$RecipeCooksFromJson(json);

/// How many people cooked it. More than [posts] when the user doesn't
/// follow all of them.
@override@JsonKey() final  int count;
/// The photos the user may see: their own first, then the newest.
 final  List<CookedPost> _posts;
/// The photos the user may see: their own first, then the newest.
@override@JsonKey() List<CookedPost> get posts {
  if (_posts is EqualUnmodifiableListView) return _posts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_posts);
}


/// Create a copy of RecipeCooks
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeCooksCopyWith<_RecipeCooks> get copyWith => __$RecipeCooksCopyWithImpl<_RecipeCooks>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipeCooksToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeCooks&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other.posts, _posts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count,const DeepCollectionEquality().hash(_posts));
}

@override
String toString() {
    return 'RecipeCooks(count: $count, posts: $posts)';
}


}

/// @nodoc
abstract mixin class _$RecipeCooksCopyWith<$Res> implements $RecipeCooksCopyWith<$Res> {
  factory _$RecipeCooksCopyWith(_RecipeCooks value, $Res Function(_RecipeCooks) _then) = __$RecipeCooksCopyWithImpl;
@override @useResult
$Res call({
 int count, List<CookedPost> posts
});




}
/// @nodoc
class __$RecipeCooksCopyWithImpl<$Res>
    implements _$RecipeCooksCopyWith<$Res> {
  __$RecipeCooksCopyWithImpl(this._self, this._then);

  final _RecipeCooks _self;
  final $Res Function(_RecipeCooks) _then;

/// Create a copy of RecipeCooks
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? posts = null,}) {
  return _then(_RecipeCooks(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,posts: null == posts ? _self._posts : posts // ignore: cast_nullable_to_non_nullable
as List<CookedPost>,
  ));
}


}

// dart format on
