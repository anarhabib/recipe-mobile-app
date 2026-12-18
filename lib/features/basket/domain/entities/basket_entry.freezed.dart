// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'basket_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BasketEntry {

 String get recipeId; int get servings; List<String> get ingredientIds;/// The ticked ones of [ingredientIds].
 Set<String> get boughtIds;
/// Create a copy of BasketEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BasketEntryCopyWith<BasketEntry> get copyWith => _$BasketEntryCopyWithImpl<BasketEntry>(this as BasketEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BasketEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BasketEntry&&(identical(other.recipeId, _this.recipeId) || other.recipeId == _this.recipeId)&&(identical(other.servings, _this.servings) || other.servings == _this.servings)&&const DeepCollectionEquality().equals(other.ingredientIds, _this.ingredientIds)&&const DeepCollectionEquality().equals(other.boughtIds, _this.boughtIds));
}


@override
int get hashCode {
  final _this = this as BasketEntry;
  return Object.hash(runtimeType,_this.recipeId,_this.servings,const DeepCollectionEquality().hash(_this.ingredientIds),const DeepCollectionEquality().hash(_this.boughtIds));
}

@override
String toString() {
  final _this = this as BasketEntry;
  return 'BasketEntry(recipeId: ${_this.recipeId}, servings: ${_this.servings}, ingredientIds: ${_this.ingredientIds}, boughtIds: ${_this.boughtIds})';
}


}

/// @nodoc
abstract mixin class $BasketEntryCopyWith<$Res>  {
  factory $BasketEntryCopyWith(BasketEntry value, $Res Function(BasketEntry) _then) = _$BasketEntryCopyWithImpl;
@useResult
$Res call({
 String recipeId, int servings, List<String> ingredientIds, Set<String> boughtIds
});




}
/// @nodoc
class _$BasketEntryCopyWithImpl<$Res>
    implements $BasketEntryCopyWith<$Res> {
  _$BasketEntryCopyWithImpl(this._self, this._then);

  final BasketEntry _self;
  final $Res Function(BasketEntry) _then;

/// Create a copy of BasketEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? recipeId = null,Object? servings = null,Object? ingredientIds = null,Object? boughtIds = null,}) {
  return _then(BasketEntry(
recipeId: null == recipeId ? _self.recipeId : recipeId // ignore: cast_nullable_to_non_nullable
as String,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,ingredientIds: null == ingredientIds ? _self.ingredientIds : ingredientIds // ignore: cast_nullable_to_non_nullable
as List<String>,boughtIds: null == boughtIds ? _self.boughtIds : boughtIds // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [BasketEntry].
extension BasketEntryPatterns on BasketEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BasketEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BasketEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BasketEntry value)  $default,){
final _that = this;
switch (_that) {
case _BasketEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BasketEntry value)?  $default,){
final _that = this;
switch (_that) {
case _BasketEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String recipeId,  int servings,  List<String> ingredientIds,  Set<String> boughtIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BasketEntry() when $default != null:
return $default(_that.recipeId,_that.servings,_that.ingredientIds,_that.boughtIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String recipeId,  int servings,  List<String> ingredientIds,  Set<String> boughtIds)  $default,) {final _that = this;
switch (_that) {
case _BasketEntry():
return $default(_that.recipeId,_that.servings,_that.ingredientIds,_that.boughtIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String recipeId,  int servings,  List<String> ingredientIds,  Set<String> boughtIds)?  $default,) {final _that = this;
switch (_that) {
case _BasketEntry() when $default != null:
return $default(_that.recipeId,_that.servings,_that.ingredientIds,_that.boughtIds);case _:
  return null;

}
}

}

/// @nodoc


class _BasketEntry extends BasketEntry {
  const _BasketEntry({required this.recipeId, required this.servings, required  List<String> ingredientIds,  Set<String> boughtIds = const <String>{}}): _ingredientIds = ingredientIds,_boughtIds = boughtIds,super._();
  

@override final  String recipeId;
@override final  int servings;
 final  List<String> _ingredientIds;
@override List<String> get ingredientIds {
  if (_ingredientIds is EqualUnmodifiableListView) return _ingredientIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ingredientIds);
}

/// The ticked ones of [ingredientIds].
 final  Set<String> _boughtIds;
/// The ticked ones of [ingredientIds].
@override@JsonKey() Set<String> get boughtIds {
  if (_boughtIds is EqualUnmodifiableSetView) return _boughtIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_boughtIds);
}


/// Create a copy of BasketEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BasketEntryCopyWith<_BasketEntry> get copyWith => __$BasketEntryCopyWithImpl<_BasketEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BasketEntry&&(identical(other.recipeId, recipeId) || other.recipeId == recipeId)&&(identical(other.servings, servings) || other.servings == servings)&&const DeepCollectionEquality().equals(other.ingredientIds, _ingredientIds)&&const DeepCollectionEquality().equals(other.boughtIds, _boughtIds));
}


@override
int get hashCode {
    return Object.hash(runtimeType,recipeId,servings,const DeepCollectionEquality().hash(_ingredientIds),const DeepCollectionEquality().hash(_boughtIds));
}

@override
String toString() {
    return 'BasketEntry(recipeId: $recipeId, servings: $servings, ingredientIds: $ingredientIds, boughtIds: $boughtIds)';
}


}

/// @nodoc
abstract mixin class _$BasketEntryCopyWith<$Res> implements $BasketEntryCopyWith<$Res> {
  factory _$BasketEntryCopyWith(_BasketEntry value, $Res Function(_BasketEntry) _then) = __$BasketEntryCopyWithImpl;
@override @useResult
$Res call({
 String recipeId, int servings, List<String> ingredientIds, Set<String> boughtIds
});




}
/// @nodoc
class __$BasketEntryCopyWithImpl<$Res>
    implements _$BasketEntryCopyWith<$Res> {
  __$BasketEntryCopyWithImpl(this._self, this._then);

  final _BasketEntry _self;
  final $Res Function(_BasketEntry) _then;

/// Create a copy of BasketEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? recipeId = null,Object? servings = null,Object? ingredientIds = null,Object? boughtIds = null,}) {
  return _then(_BasketEntry(
recipeId: null == recipeId ? _self.recipeId : recipeId // ignore: cast_nullable_to_non_nullable
as String,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,ingredientIds: null == ingredientIds ? _self._ingredientIds : ingredientIds // ignore: cast_nullable_to_non_nullable
as List<String>,boughtIds: null == boughtIds ? _self._boughtIds : boughtIds // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}


}

// dart format on
