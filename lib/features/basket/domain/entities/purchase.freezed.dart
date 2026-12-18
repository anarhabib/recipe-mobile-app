// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'purchase.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Purchase {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Purchase);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Purchase()';
}


}

/// @nodoc
class $PurchaseCopyWith<$Res>  {
$PurchaseCopyWith(Purchase _, $Res Function(Purchase) __);
}


/// Adds pattern-matching-related methods to [Purchase].
extension PurchasePatterns on Purchase {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PurchasePacks value)?  packs,TResult Function( PurchaseWeight value)?  weight,TResult Function( PurchasePieces value)?  pieces,TResult Function( PurchaseBunches value)?  bunches,TResult Function( PurchaseAsNeeded value)?  asNeeded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PurchasePacks() when packs != null:
return packs(_that);case PurchaseWeight() when weight != null:
return weight(_that);case PurchasePieces() when pieces != null:
return pieces(_that);case PurchaseBunches() when bunches != null:
return bunches(_that);case PurchaseAsNeeded() when asNeeded != null:
return asNeeded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PurchasePacks value)  packs,required TResult Function( PurchaseWeight value)  weight,required TResult Function( PurchasePieces value)  pieces,required TResult Function( PurchaseBunches value)  bunches,required TResult Function( PurchaseAsNeeded value)  asNeeded,}){
final _that = this;
switch (_that) {
case PurchasePacks():
return packs(_that);case PurchaseWeight():
return weight(_that);case PurchasePieces():
return pieces(_that);case PurchaseBunches():
return bunches(_that);case PurchaseAsNeeded():
return asNeeded(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PurchasePacks value)?  packs,TResult? Function( PurchaseWeight value)?  weight,TResult? Function( PurchasePieces value)?  pieces,TResult? Function( PurchaseBunches value)?  bunches,TResult? Function( PurchaseAsNeeded value)?  asNeeded,}){
final _that = this;
switch (_that) {
case PurchasePacks() when packs != null:
return packs(_that);case PurchaseWeight() when weight != null:
return weight(_that);case PurchasePieces() when pieces != null:
return pieces(_that);case PurchaseBunches() when bunches != null:
return bunches(_that);case PurchaseAsNeeded() when asNeeded != null:
return asNeeded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int count,  PackKind kind,  double size,  PackUnit unit)?  packs,TResult Function( double grams)?  weight,TResult Function( int count)?  pieces,TResult Function()?  bunches,TResult Function()?  asNeeded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PurchasePacks() when packs != null:
return packs(_that.count,_that.kind,_that.size,_that.unit);case PurchaseWeight() when weight != null:
return weight(_that.grams);case PurchasePieces() when pieces != null:
return pieces(_that.count);case PurchaseBunches() when bunches != null:
return bunches();case PurchaseAsNeeded() when asNeeded != null:
return asNeeded();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int count,  PackKind kind,  double size,  PackUnit unit)  packs,required TResult Function( double grams)  weight,required TResult Function( int count)  pieces,required TResult Function()  bunches,required TResult Function()  asNeeded,}) {final _that = this;
switch (_that) {
case PurchasePacks():
return packs(_that.count,_that.kind,_that.size,_that.unit);case PurchaseWeight():
return weight(_that.grams);case PurchasePieces():
return pieces(_that.count);case PurchaseBunches():
return bunches();case PurchaseAsNeeded():
return asNeeded();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int count,  PackKind kind,  double size,  PackUnit unit)?  packs,TResult? Function( double grams)?  weight,TResult? Function( int count)?  pieces,TResult? Function()?  bunches,TResult? Function()?  asNeeded,}) {final _that = this;
switch (_that) {
case PurchasePacks() when packs != null:
return packs(_that.count,_that.kind,_that.size,_that.unit);case PurchaseWeight() when weight != null:
return weight(_that.grams);case PurchasePieces() when pieces != null:
return pieces(_that.count);case PurchaseBunches() when bunches != null:
return bunches();case PurchaseAsNeeded() when asNeeded != null:
return asNeeded();case _:
  return null;

}
}

}

/// @nodoc


class PurchasePacks implements Purchase {
  const PurchasePacks({required this.count, required this.kind, required this.size, required this.unit});
  

 final  int count;
 final  PackKind kind;
 final  double size;
 final  PackUnit unit;

/// Create a copy of Purchase
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PurchasePacksCopyWith<PurchasePacks> get copyWith => _$PurchasePacksCopyWithImpl<PurchasePacks>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchasePacks&&(identical(other.count, count) || other.count == count)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.size, size) || other.size == size)&&(identical(other.unit, unit) || other.unit == unit));
}


@override
int get hashCode {
    return Object.hash(runtimeType,count,kind,size,unit);
}

@override
String toString() {
    return 'Purchase.packs(count: $count, kind: $kind, size: $size, unit: $unit)';
}


}

/// @nodoc
abstract mixin class $PurchasePacksCopyWith<$Res> implements $PurchaseCopyWith<$Res> {
  factory $PurchasePacksCopyWith(PurchasePacks value, $Res Function(PurchasePacks) _then) = _$PurchasePacksCopyWithImpl;
@useResult
$Res call({
 int count, PackKind kind, double size, PackUnit unit
});




}
/// @nodoc
class _$PurchasePacksCopyWithImpl<$Res>
    implements $PurchasePacksCopyWith<$Res> {
  _$PurchasePacksCopyWithImpl(this._self, this._then);

  final PurchasePacks _self;
  final $Res Function(PurchasePacks) _then;

/// Create a copy of Purchase
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? count = null,Object? kind = null,Object? size = null,Object? unit = null,}) {
  return _then(PurchasePacks(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PackKind,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as PackUnit,
  ));
}


}

/// @nodoc


class PurchaseWeight implements Purchase {
  const PurchaseWeight(this.grams);
  

 final  double grams;

/// Create a copy of Purchase
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PurchaseWeightCopyWith<PurchaseWeight> get copyWith => _$PurchaseWeightCopyWithImpl<PurchaseWeight>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchaseWeight&&(identical(other.grams, grams) || other.grams == grams));
}


@override
int get hashCode {
    return Object.hash(runtimeType,grams);
}

@override
String toString() {
    return 'Purchase.weight(grams: $grams)';
}


}

/// @nodoc
abstract mixin class $PurchaseWeightCopyWith<$Res> implements $PurchaseCopyWith<$Res> {
  factory $PurchaseWeightCopyWith(PurchaseWeight value, $Res Function(PurchaseWeight) _then) = _$PurchaseWeightCopyWithImpl;
@useResult
$Res call({
 double grams
});




}
/// @nodoc
class _$PurchaseWeightCopyWithImpl<$Res>
    implements $PurchaseWeightCopyWith<$Res> {
  _$PurchaseWeightCopyWithImpl(this._self, this._then);

  final PurchaseWeight _self;
  final $Res Function(PurchaseWeight) _then;

/// Create a copy of Purchase
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? grams = null,}) {
  return _then(PurchaseWeight(
null == grams ? _self.grams : grams // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class PurchasePieces implements Purchase {
  const PurchasePieces(this.count);
  

 final  int count;

/// Create a copy of Purchase
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PurchasePiecesCopyWith<PurchasePieces> get copyWith => _$PurchasePiecesCopyWithImpl<PurchasePieces>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchasePieces&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode {
    return Object.hash(runtimeType,count);
}

@override
String toString() {
    return 'Purchase.pieces(count: $count)';
}


}

/// @nodoc
abstract mixin class $PurchasePiecesCopyWith<$Res> implements $PurchaseCopyWith<$Res> {
  factory $PurchasePiecesCopyWith(PurchasePieces value, $Res Function(PurchasePieces) _then) = _$PurchasePiecesCopyWithImpl;
@useResult
$Res call({
 int count
});




}
/// @nodoc
class _$PurchasePiecesCopyWithImpl<$Res>
    implements $PurchasePiecesCopyWith<$Res> {
  _$PurchasePiecesCopyWithImpl(this._self, this._then);

  final PurchasePieces _self;
  final $Res Function(PurchasePieces) _then;

/// Create a copy of Purchase
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? count = null,}) {
  return _then(PurchasePieces(
null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class PurchaseBunches implements Purchase {
  const PurchaseBunches();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchaseBunches);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Purchase.bunches()';
}


}




/// @nodoc


class PurchaseAsNeeded implements Purchase {
  const PurchaseAsNeeded();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchaseAsNeeded);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Purchase.asNeeded()';
}


}




// dart format on
