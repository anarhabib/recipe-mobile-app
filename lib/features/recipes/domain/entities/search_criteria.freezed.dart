// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_criteria.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SearchCriteria {

 String get query;/// One of [categoryChoices].
 MealCategory? get category; String? get kitchenId;/// The most kilocalories in one serving. One of [calorieChoices].
 int? get maxCalories;/// A recipe must fit all of them.
 Set<Diet> get diets;
/// Create a copy of SearchCriteria
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchCriteriaCopyWith<SearchCriteria> get copyWith => _$SearchCriteriaCopyWithImpl<SearchCriteria>(this as SearchCriteria, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SearchCriteria;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchCriteria&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.kitchenId, _this.kitchenId) || other.kitchenId == _this.kitchenId)&&(identical(other.maxCalories, _this.maxCalories) || other.maxCalories == _this.maxCalories)&&const DeepCollectionEquality().equals(other.diets, _this.diets));
}


@override
int get hashCode {
  final _this = this as SearchCriteria;
  return Object.hash(runtimeType,_this.query,_this.category,_this.kitchenId,_this.maxCalories,const DeepCollectionEquality().hash(_this.diets));
}

@override
String toString() {
  final _this = this as SearchCriteria;
  return 'SearchCriteria(query: ${_this.query}, category: ${_this.category}, kitchenId: ${_this.kitchenId}, maxCalories: ${_this.maxCalories}, diets: ${_this.diets})';
}


}

/// @nodoc
abstract mixin class $SearchCriteriaCopyWith<$Res>  {
  factory $SearchCriteriaCopyWith(SearchCriteria value, $Res Function(SearchCriteria) _then) = _$SearchCriteriaCopyWithImpl;
@useResult
$Res call({
 String query, MealCategory? category, String? kitchenId, int? maxCalories, Set<Diet> diets
});




}
/// @nodoc
class _$SearchCriteriaCopyWithImpl<$Res>
    implements $SearchCriteriaCopyWith<$Res> {
  _$SearchCriteriaCopyWithImpl(this._self, this._then);

  final SearchCriteria _self;
  final $Res Function(SearchCriteria) _then;

/// Create a copy of SearchCriteria
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? category = freezed,Object? kitchenId = freezed,Object? maxCalories = freezed,Object? diets = null,}) {
  return _then(SearchCriteria(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as MealCategory?,kitchenId: freezed == kitchenId ? _self.kitchenId : kitchenId // ignore: cast_nullable_to_non_nullable
as String?,maxCalories: freezed == maxCalories ? _self.maxCalories : maxCalories // ignore: cast_nullable_to_non_nullable
as int?,diets: null == diets ? _self.diets : diets // ignore: cast_nullable_to_non_nullable
as Set<Diet>,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchCriteria].
extension SearchCriteriaPatterns on SearchCriteria {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchCriteria value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchCriteria() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchCriteria value)  $default,){
final _that = this;
switch (_that) {
case _SearchCriteria():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchCriteria value)?  $default,){
final _that = this;
switch (_that) {
case _SearchCriteria() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String query,  MealCategory? category,  String? kitchenId,  int? maxCalories,  Set<Diet> diets)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchCriteria() when $default != null:
return $default(_that.query,_that.category,_that.kitchenId,_that.maxCalories,_that.diets);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String query,  MealCategory? category,  String? kitchenId,  int? maxCalories,  Set<Diet> diets)  $default,) {final _that = this;
switch (_that) {
case _SearchCriteria():
return $default(_that.query,_that.category,_that.kitchenId,_that.maxCalories,_that.diets);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String query,  MealCategory? category,  String? kitchenId,  int? maxCalories,  Set<Diet> diets)?  $default,) {final _that = this;
switch (_that) {
case _SearchCriteria() when $default != null:
return $default(_that.query,_that.category,_that.kitchenId,_that.maxCalories,_that.diets);case _:
  return null;

}
}

}

/// @nodoc


class _SearchCriteria extends SearchCriteria {
  const _SearchCriteria({this.query = '', this.category, this.kitchenId, this.maxCalories,  Set<Diet> diets = const <Diet>{}}): _diets = diets,super._();
  

@override@JsonKey() final  String query;
/// One of [categoryChoices].
@override final  MealCategory? category;
@override final  String? kitchenId;
/// The most kilocalories in one serving. One of [calorieChoices].
@override final  int? maxCalories;
/// A recipe must fit all of them.
 final  Set<Diet> _diets;
/// A recipe must fit all of them.
@override@JsonKey() Set<Diet> get diets {
  if (_diets is EqualUnmodifiableSetView) return _diets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_diets);
}


/// Create a copy of SearchCriteria
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchCriteriaCopyWith<_SearchCriteria> get copyWith => __$SearchCriteriaCopyWithImpl<_SearchCriteria>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchCriteria&&(identical(other.query, query) || other.query == query)&&(identical(other.category, category) || other.category == category)&&(identical(other.kitchenId, kitchenId) || other.kitchenId == kitchenId)&&(identical(other.maxCalories, maxCalories) || other.maxCalories == maxCalories)&&const DeepCollectionEquality().equals(other.diets, _diets));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,category,kitchenId,maxCalories,const DeepCollectionEquality().hash(_diets));
}

@override
String toString() {
    return 'SearchCriteria(query: $query, category: $category, kitchenId: $kitchenId, maxCalories: $maxCalories, diets: $diets)';
}


}

/// @nodoc
abstract mixin class _$SearchCriteriaCopyWith<$Res> implements $SearchCriteriaCopyWith<$Res> {
  factory _$SearchCriteriaCopyWith(_SearchCriteria value, $Res Function(_SearchCriteria) _then) = __$SearchCriteriaCopyWithImpl;
@override @useResult
$Res call({
 String query, MealCategory? category, String? kitchenId, int? maxCalories, Set<Diet> diets
});




}
/// @nodoc
class __$SearchCriteriaCopyWithImpl<$Res>
    implements _$SearchCriteriaCopyWith<$Res> {
  __$SearchCriteriaCopyWithImpl(this._self, this._then);

  final _SearchCriteria _self;
  final $Res Function(_SearchCriteria) _then;

/// Create a copy of SearchCriteria
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? category = freezed,Object? kitchenId = freezed,Object? maxCalories = freezed,Object? diets = null,}) {
  return _then(_SearchCriteria(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as MealCategory?,kitchenId: freezed == kitchenId ? _self.kitchenId : kitchenId // ignore: cast_nullable_to_non_nullable
as String?,maxCalories: freezed == maxCalories ? _self.maxCalories : maxCalories // ignore: cast_nullable_to_non_nullable
as int?,diets: null == diets ? _self._diets : diets // ignore: cast_nullable_to_non_nullable
as Set<Diet>,
  ));
}


}

// dart format on
