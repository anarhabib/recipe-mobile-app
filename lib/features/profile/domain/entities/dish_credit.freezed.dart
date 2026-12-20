// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dish_credit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DishCredit {

 PhotoCredit get credit;/// The photo to show, with its version when a recipe uses it.
 String get image;/// Null when no recipe uses the photo, or the recipes can't be read. The
/// credit is shown anyway, because the license asks for it.
 LocalizedText? get dishName;
/// Create a copy of DishCredit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DishCreditCopyWith<DishCredit> get copyWith => _$DishCreditCopyWithImpl<DishCredit>(this as DishCredit, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DishCredit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DishCredit&&(identical(other.credit, _this.credit) || other.credit == _this.credit)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.dishName, _this.dishName) || other.dishName == _this.dishName));
}


@override
int get hashCode {
  final _this = this as DishCredit;
  return Object.hash(runtimeType,_this.credit,_this.image,_this.dishName);
}

@override
String toString() {
  final _this = this as DishCredit;
  return 'DishCredit(credit: ${_this.credit}, image: ${_this.image}, dishName: ${_this.dishName})';
}


}

/// @nodoc
abstract mixin class $DishCreditCopyWith<$Res>  {
  factory $DishCreditCopyWith(DishCredit value, $Res Function(DishCredit) _then) = _$DishCreditCopyWithImpl;
@useResult
$Res call({
 PhotoCredit credit, String image, LocalizedText? dishName
});


$PhotoCreditCopyWith<$Res> get credit;$LocalizedTextCopyWith<$Res>? get dishName;

}
/// @nodoc
class _$DishCreditCopyWithImpl<$Res>
    implements $DishCreditCopyWith<$Res> {
  _$DishCreditCopyWithImpl(this._self, this._then);

  final DishCredit _self;
  final $Res Function(DishCredit) _then;

/// Create a copy of DishCredit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? credit = null,Object? image = null,Object? dishName = freezed,}) {
  return _then(DishCredit(
credit: null == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as PhotoCredit,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,dishName: freezed == dishName ? _self.dishName : dishName // ignore: cast_nullable_to_non_nullable
as LocalizedText?,
  ));
}
/// Create a copy of DishCredit
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhotoCreditCopyWith<$Res> get credit {
  
  return $PhotoCreditCopyWith<$Res>(_self.credit, (value) {
    return _then(_self.copyWith(credit: value));
  });
}/// Create a copy of DishCredit
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res>? get dishName {
    if (_self.dishName == null) {
    return null;
  }

  return $LocalizedTextCopyWith<$Res>(_self.dishName!, (value) {
    return _then(_self.copyWith(dishName: value));
  });
}
}


/// Adds pattern-matching-related methods to [DishCredit].
extension DishCreditPatterns on DishCredit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DishCredit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DishCredit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DishCredit value)  $default,){
final _that = this;
switch (_that) {
case _DishCredit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DishCredit value)?  $default,){
final _that = this;
switch (_that) {
case _DishCredit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PhotoCredit credit,  String image,  LocalizedText? dishName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DishCredit() when $default != null:
return $default(_that.credit,_that.image,_that.dishName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PhotoCredit credit,  String image,  LocalizedText? dishName)  $default,) {final _that = this;
switch (_that) {
case _DishCredit():
return $default(_that.credit,_that.image,_that.dishName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PhotoCredit credit,  String image,  LocalizedText? dishName)?  $default,) {final _that = this;
switch (_that) {
case _DishCredit() when $default != null:
return $default(_that.credit,_that.image,_that.dishName);case _:
  return null;

}
}

}

/// @nodoc


class _DishCredit extends DishCredit {
  const _DishCredit({required this.credit, required this.image, this.dishName}): super._();
  

@override final  PhotoCredit credit;
/// The photo to show, with its version when a recipe uses it.
@override final  String image;
/// Null when no recipe uses the photo, or the recipes can't be read. The
/// credit is shown anyway, because the license asks for it.
@override final  LocalizedText? dishName;

/// Create a copy of DishCredit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DishCreditCopyWith<_DishCredit> get copyWith => __$DishCreditCopyWithImpl<_DishCredit>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DishCredit&&(identical(other.credit, credit) || other.credit == credit)&&(identical(other.image, image) || other.image == image)&&(identical(other.dishName, dishName) || other.dishName == dishName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,credit,image,dishName);
}

@override
String toString() {
    return 'DishCredit(credit: $credit, image: $image, dishName: $dishName)';
}


}

/// @nodoc
abstract mixin class _$DishCreditCopyWith<$Res> implements $DishCreditCopyWith<$Res> {
  factory _$DishCreditCopyWith(_DishCredit value, $Res Function(_DishCredit) _then) = __$DishCreditCopyWithImpl;
@override @useResult
$Res call({
 PhotoCredit credit, String image, LocalizedText? dishName
});


@override $PhotoCreditCopyWith<$Res> get credit;@override $LocalizedTextCopyWith<$Res>? get dishName;

}
/// @nodoc
class __$DishCreditCopyWithImpl<$Res>
    implements _$DishCreditCopyWith<$Res> {
  __$DishCreditCopyWithImpl(this._self, this._then);

  final _DishCredit _self;
  final $Res Function(_DishCredit) _then;

/// Create a copy of DishCredit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? credit = null,Object? image = null,Object? dishName = freezed,}) {
  return _then(_DishCredit(
credit: null == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as PhotoCredit,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,dishName: freezed == dishName ? _self.dishName : dishName // ignore: cast_nullable_to_non_nullable
as LocalizedText?,
  ));
}

/// Create a copy of DishCredit
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhotoCreditCopyWith<$Res> get credit {
  
  return $PhotoCreditCopyWith<$Res>(_self.credit, (value) {
    return _then(_self.copyWith(credit: value));
  });
}/// Create a copy of DishCredit
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res>? get dishName {
    if (_self.dishName == null) {
    return null;
  }

  return $LocalizedTextCopyWith<$Res>(_self.dishName!, (value) {
    return _then(_self.copyWith(dishName: value));
  });
}
}

// dart format on
