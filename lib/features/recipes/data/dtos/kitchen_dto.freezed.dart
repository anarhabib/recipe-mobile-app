// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kitchen_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$KitchenDto {

 String get id; LocalizedText get name; LocalizedText get shortName; String? get image;
/// Create a copy of KitchenDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KitchenDtoCopyWith<KitchenDto> get copyWith => _$KitchenDtoCopyWithImpl<KitchenDto>(this as KitchenDto, _$identity);

  /// Serializes this KitchenDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as KitchenDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KitchenDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.shortName, _this.shortName) || other.shortName == _this.shortName)&&(identical(other.image, _this.image) || other.image == _this.image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as KitchenDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.shortName,_this.image);
}

@override
String toString() {
  final _this = this as KitchenDto;
  return 'KitchenDto(id: ${_this.id}, name: ${_this.name}, shortName: ${_this.shortName}, image: ${_this.image})';
}


}

/// @nodoc
abstract mixin class $KitchenDtoCopyWith<$Res>  {
  factory $KitchenDtoCopyWith(KitchenDto value, $Res Function(KitchenDto) _then) = _$KitchenDtoCopyWithImpl;
@useResult
$Res call({
 String id, LocalizedText name, LocalizedText shortName, String? image
});


$LocalizedTextCopyWith<$Res> get name;$LocalizedTextCopyWith<$Res> get shortName;

}
/// @nodoc
class _$KitchenDtoCopyWithImpl<$Res>
    implements $KitchenDtoCopyWith<$Res> {
  _$KitchenDtoCopyWithImpl(this._self, this._then);

  final KitchenDto _self;
  final $Res Function(KitchenDto) _then;

/// Create a copy of KitchenDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? shortName = null,Object? image = freezed,}) {
  return _then(KitchenDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as LocalizedText,shortName: null == shortName ? _self.shortName : shortName // ignore: cast_nullable_to_non_nullable
as LocalizedText,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of KitchenDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get name {
  
  return $LocalizedTextCopyWith<$Res>(_self.name, (value) {
    return _then(_self.copyWith(name: value));
  });
}/// Create a copy of KitchenDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get shortName {
  
  return $LocalizedTextCopyWith<$Res>(_self.shortName, (value) {
    return _then(_self.copyWith(shortName: value));
  });
}
}


/// Adds pattern-matching-related methods to [KitchenDto].
extension KitchenDtoPatterns on KitchenDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KitchenDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KitchenDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KitchenDto value)  $default,){
final _that = this;
switch (_that) {
case _KitchenDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KitchenDto value)?  $default,){
final _that = this;
switch (_that) {
case _KitchenDto() when $default != null:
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
case _KitchenDto() when $default != null:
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
case _KitchenDto():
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
case _KitchenDto() when $default != null:
return $default(_that.id,_that.name,_that.shortName,_that.image);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _KitchenDto extends KitchenDto {
  const _KitchenDto({required this.id, required this.name, required this.shortName, this.image}): super._();
  factory _KitchenDto.fromJson(Map<String, dynamic> json) => _$KitchenDtoFromJson(json);

@override final  String id;
@override final  LocalizedText name;
@override final  LocalizedText shortName;
@override final  String? image;

/// Create a copy of KitchenDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KitchenDtoCopyWith<_KitchenDto> get copyWith => __$KitchenDtoCopyWithImpl<_KitchenDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KitchenDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KitchenDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.shortName, shortName) || other.shortName == shortName)&&(identical(other.image, image) || other.image == image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,shortName,image);
}

@override
String toString() {
    return 'KitchenDto(id: $id, name: $name, shortName: $shortName, image: $image)';
}


}

/// @nodoc
abstract mixin class _$KitchenDtoCopyWith<$Res> implements $KitchenDtoCopyWith<$Res> {
  factory _$KitchenDtoCopyWith(_KitchenDto value, $Res Function(_KitchenDto) _then) = __$KitchenDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, LocalizedText name, LocalizedText shortName, String? image
});


@override $LocalizedTextCopyWith<$Res> get name;@override $LocalizedTextCopyWith<$Res> get shortName;

}
/// @nodoc
class __$KitchenDtoCopyWithImpl<$Res>
    implements _$KitchenDtoCopyWith<$Res> {
  __$KitchenDtoCopyWithImpl(this._self, this._then);

  final _KitchenDto _self;
  final $Res Function(_KitchenDto) _then;

/// Create a copy of KitchenDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? shortName = null,Object? image = freezed,}) {
  return _then(_KitchenDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as LocalizedText,shortName: null == shortName ? _self.shortName : shortName // ignore: cast_nullable_to_non_nullable
as LocalizedText,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of KitchenDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get name {
  
  return $LocalizedTextCopyWith<$Res>(_self.name, (value) {
    return _then(_self.copyWith(name: value));
  });
}/// Create a copy of KitchenDto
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
