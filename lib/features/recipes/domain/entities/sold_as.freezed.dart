// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sold_as.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SoldAs {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SoldAs);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SoldAs()';
}


}

/// @nodoc
class $SoldAsCopyWith<$Res>  {
$SoldAsCopyWith(SoldAs _, $Res Function(SoldAs) __);
}


/// Adds pattern-matching-related methods to [SoldAs].
extension SoldAsPatterns on SoldAs {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SoldInPacks value)?  inPacks,TResult Function( SoldByWeight value)?  byWeight,TResult Function( SoldByPiece value)?  byPiece,TResult Function( SoldByBunch value)?  byBunch,TResult Function( NeverSold value)?  never,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SoldInPacks() when inPacks != null:
return inPacks(_that);case SoldByWeight() when byWeight != null:
return byWeight(_that);case SoldByPiece() when byPiece != null:
return byPiece(_that);case SoldByBunch() when byBunch != null:
return byBunch(_that);case NeverSold() when never != null:
return never(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SoldInPacks value)  inPacks,required TResult Function( SoldByWeight value)  byWeight,required TResult Function( SoldByPiece value)  byPiece,required TResult Function( SoldByBunch value)  byBunch,required TResult Function( NeverSold value)  never,}){
final _that = this;
switch (_that) {
case SoldInPacks():
return inPacks(_that);case SoldByWeight():
return byWeight(_that);case SoldByPiece():
return byPiece(_that);case SoldByBunch():
return byBunch(_that);case NeverSold():
return never(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SoldInPacks value)?  inPacks,TResult? Function( SoldByWeight value)?  byWeight,TResult? Function( SoldByPiece value)?  byPiece,TResult? Function( SoldByBunch value)?  byBunch,TResult? Function( NeverSold value)?  never,}){
final _that = this;
switch (_that) {
case SoldInPacks() when inPacks != null:
return inPacks(_that);case SoldByWeight() when byWeight != null:
return byWeight(_that);case SoldByPiece() when byPiece != null:
return byPiece(_that);case SoldByBunch() when byBunch != null:
return byBunch(_that);case NeverSold() when never != null:
return never(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( PackKind kind,  List<double> sizes,  PackUnit unit,  double gramsPerUnit)?  inPacks,TResult Function()?  byWeight,TResult Function()?  byPiece,TResult Function()?  byBunch,TResult Function()?  never,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SoldInPacks() when inPacks != null:
return inPacks(_that.kind,_that.sizes,_that.unit,_that.gramsPerUnit);case SoldByWeight() when byWeight != null:
return byWeight();case SoldByPiece() when byPiece != null:
return byPiece();case SoldByBunch() when byBunch != null:
return byBunch();case NeverSold() when never != null:
return never();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( PackKind kind,  List<double> sizes,  PackUnit unit,  double gramsPerUnit)  inPacks,required TResult Function()  byWeight,required TResult Function()  byPiece,required TResult Function()  byBunch,required TResult Function()  never,}) {final _that = this;
switch (_that) {
case SoldInPacks():
return inPacks(_that.kind,_that.sizes,_that.unit,_that.gramsPerUnit);case SoldByWeight():
return byWeight();case SoldByPiece():
return byPiece();case SoldByBunch():
return byBunch();case NeverSold():
return never();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( PackKind kind,  List<double> sizes,  PackUnit unit,  double gramsPerUnit)?  inPacks,TResult? Function()?  byWeight,TResult? Function()?  byPiece,TResult? Function()?  byBunch,TResult? Function()?  never,}) {final _that = this;
switch (_that) {
case SoldInPacks() when inPacks != null:
return inPacks(_that.kind,_that.sizes,_that.unit,_that.gramsPerUnit);case SoldByWeight() when byWeight != null:
return byWeight();case SoldByPiece() when byPiece != null:
return byPiece();case SoldByBunch() when byBunch != null:
return byBunch();case NeverSold() when never != null:
return never();case _:
  return null;

}
}

}

/// @nodoc


class SoldInPacks implements SoldAs {
  const SoldInPacks({required this.kind, required  List<double> sizes, this.unit = PackUnit.gram, this.gramsPerUnit = 1}): _sizes = sizes;
  

 final  PackKind kind;
 final  List<double> _sizes;
 List<double> get sizes {
  if (_sizes is EqualUnmodifiableListView) return _sizes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sizes);
}

@JsonKey() final  PackUnit unit;
/// How many grams one of the unit weighs: 0.91 for a ml of olive oil.
@JsonKey() final  double gramsPerUnit;

/// Create a copy of SoldAs
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SoldInPacksCopyWith<SoldInPacks> get copyWith => _$SoldInPacksCopyWithImpl<SoldInPacks>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SoldInPacks&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other.sizes, _sizes)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.gramsPerUnit, gramsPerUnit) || other.gramsPerUnit == gramsPerUnit));
}


@override
int get hashCode {
    return Object.hash(runtimeType,kind,const DeepCollectionEquality().hash(_sizes),unit,gramsPerUnit);
}

@override
String toString() {
    return 'SoldAs.inPacks(kind: $kind, sizes: $sizes, unit: $unit, gramsPerUnit: $gramsPerUnit)';
}


}

/// @nodoc
abstract mixin class $SoldInPacksCopyWith<$Res> implements $SoldAsCopyWith<$Res> {
  factory $SoldInPacksCopyWith(SoldInPacks value, $Res Function(SoldInPacks) _then) = _$SoldInPacksCopyWithImpl;
@useResult
$Res call({
 PackKind kind, List<double> sizes, PackUnit unit, double gramsPerUnit
});




}
/// @nodoc
class _$SoldInPacksCopyWithImpl<$Res>
    implements $SoldInPacksCopyWith<$Res> {
  _$SoldInPacksCopyWithImpl(this._self, this._then);

  final SoldInPacks _self;
  final $Res Function(SoldInPacks) _then;

/// Create a copy of SoldAs
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? sizes = null,Object? unit = null,Object? gramsPerUnit = null,}) {
  return _then(SoldInPacks(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PackKind,sizes: null == sizes ? _self._sizes : sizes // ignore: cast_nullable_to_non_nullable
as List<double>,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as PackUnit,gramsPerUnit: null == gramsPerUnit ? _self.gramsPerUnit : gramsPerUnit // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class SoldByWeight implements SoldAs {
  const SoldByWeight();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SoldByWeight);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SoldAs.byWeight()';
}


}




/// @nodoc


class SoldByPiece implements SoldAs {
  const SoldByPiece();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SoldByPiece);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SoldAs.byPiece()';
}


}




/// @nodoc


class SoldByBunch implements SoldAs {
  const SoldByBunch();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SoldByBunch);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SoldAs.byBunch()';
}


}




/// @nodoc


class NeverSold implements SoldAs {
  const NeverSold();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NeverSold);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SoldAs.never()';
}


}




// dart format on
