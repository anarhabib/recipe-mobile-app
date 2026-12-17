// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kitchen.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Kitchen {

 String get id;/// The cuisine, as in "Azerbaijani · 75 min".
 LocalizedText get name;/// The short label under a kitchen in the Discover selector.
 LocalizedText get shortName; String? get image;
/// Create a copy of Kitchen
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KitchenCopyWith<Kitchen> get copyWith => _$KitchenCopyWithImpl<Kitchen>(this as Kitchen, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Kitchen;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Kitchen&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.shortName, _this.shortName) || other.shortName == _this.shortName)&&(identical(other.image, _this.image) || other.image == _this.image));
}


@override
int get hashCode {
  final _this = this as Kitchen;
  return Object.hash(runtimeType,_this.id,_this.name,_this.shortName,_this.image);
}

@override
String toString() {
  final _this = this as Kitchen;
  return 'Kitchen(id: ${_this.id}, name: ${_this.name}, shortName: ${_this.shortName}, image: ${_this.image})';
}


}

/// @nodoc
abstract mixin class $KitchenCopyWith<$Res>  {
  factory $KitchenCopyWith(Kitchen value, $Res Function(Kitchen) _then) = _$KitchenCopyWithImpl;
@useResult
$Res call({
 String id, LocalizedText name, LocalizedText shortName, String? image
});


$LocalizedTextCopyWith<$Res> get name;$LocalizedTextCopyWith<$Res> get shortName;

}
/// @nodoc
class _$KitchenCopyWithImpl<$Res>
    implements $KitchenCopyWith<$Res> {
  _$KitchenCopyWithImpl(this._self, this._then);

  final Kitchen _self;
  final $Res Function(Kitchen) _then;

/// Create a copy of Kitchen
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? shortName = null,Object? image = freezed,}) {
  return _then(Kitchen(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as LocalizedText,shortName: null == shortName ? _self.shortName : shortName // ignore: cast_nullable_to_non_nullable
as LocalizedText,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of Kitchen
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get name {
  
  return $LocalizedTextCopyWith<$Res>(_self.name, (value) {
    return _then(_self.copyWith(name: value));
  });
}/// Create a copy of Kitchen
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get shortName {
  
  return $LocalizedTextCopyWith<$Res>(_self.shortName, (value) {
    return _then(_self.copyWith(shortName: value));
  });
}
}


/// Adds pattern-matching-related methods to [Kitchen].
extension KitchenPatterns on Kitchen {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Kitchen value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Kitchen() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Kitchen value)  $default,){
final _that = this;
switch (_that) {
case _Kitchen():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Kitchen value)?  $default,){
final _that = this;
switch (_that) {
case _Kitchen() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  LocalizedText name,  LocalizedText shortName,  String? image)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Kitchen() when $default != null:
return $default(_that.id,_that.name,_that.shortName,_that.image);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  LocalizedText name,  LocalizedText shortName,  String? image)  $default,) {final _that = this;
switch (_that) {
case _Kitchen():
return $default(_that.id,_that.name,_that.shortName,_that.image);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  LocalizedText name,  LocalizedText shortName,  String? image)?  $default,) {final _that = this;
switch (_that) {
case _Kitchen() when $default != null:
return $default(_that.id,_that.name,_that.shortName,_that.image);case _:
  return null;

}
}

}

/// @nodoc


class _Kitchen implements Kitchen {
  const _Kitchen({required this.id, required this.name, required this.shortName, this.image});
  

@override final  String id;
/// The cuisine, as in "Azerbaijani · 75 min".
@override final  LocalizedText name;
/// The short label under a kitchen in the Discover selector.
@override final  LocalizedText shortName;
@override final  String? image;

/// Create a copy of Kitchen
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KitchenCopyWith<_Kitchen> get copyWith => __$KitchenCopyWithImpl<_Kitchen>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Kitchen&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.shortName, shortName) || other.shortName == shortName)&&(identical(other.image, image) || other.image == image));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,shortName,image);
}

@override
String toString() {
    return 'Kitchen(id: $id, name: $name, shortName: $shortName, image: $image)';
}


}

/// @nodoc
abstract mixin class _$KitchenCopyWith<$Res> implements $KitchenCopyWith<$Res> {
  factory _$KitchenCopyWith(_Kitchen value, $Res Function(_Kitchen) _then) = __$KitchenCopyWithImpl;
@override @useResult
$Res call({
 String id, LocalizedText name, LocalizedText shortName, String? image
});


@override $LocalizedTextCopyWith<$Res> get name;@override $LocalizedTextCopyWith<$Res> get shortName;

}
/// @nodoc
class __$KitchenCopyWithImpl<$Res>
    implements _$KitchenCopyWith<$Res> {
  __$KitchenCopyWithImpl(this._self, this._then);

  final _Kitchen _self;
  final $Res Function(_Kitchen) _then;

/// Create a copy of Kitchen
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? shortName = null,Object? image = freezed,}) {
  return _then(_Kitchen(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as LocalizedText,shortName: null == shortName ? _self.shortName : shortName // ignore: cast_nullable_to_non_nullable
as LocalizedText,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of Kitchen
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get name {
  
  return $LocalizedTextCopyWith<$Res>(_self.name, (value) {
    return _then(_self.copyWith(name: value));
  });
}/// Create a copy of Kitchen
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get shortName {
  
  return $LocalizedTextCopyWith<$Res>(_self.shortName, (value) {
    return _then(_self.copyWith(shortName: value));
  });
}
}

// dart format on
