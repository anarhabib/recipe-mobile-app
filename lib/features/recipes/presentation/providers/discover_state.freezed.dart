// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discover_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DiscoverState {

 List<Kitchen> get kitchens; List<Recipe> get recipes; String get selectedKitchenId; MealCategory get category;/// The ids of the ingredients at home.
 Set<String> get pantryIds;/// Whether only healthy dishes are offered.
 bool get healthyOnly;/// What the user doesn't want to eat.
 FoodPreferences get preferences;/// What the people the user follows share, or null while the community is
/// off.
 List<Recipe>? get friends;/// What is left of today's goals, or null until it is known.
 Nutrition? get left;
/// Create a copy of DiscoverState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiscoverStateCopyWith<DiscoverState> get copyWith => _$DiscoverStateCopyWithImpl<DiscoverState>(this as DiscoverState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DiscoverState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiscoverState&&const DeepCollectionEquality().equals(other.kitchens, _this.kitchens)&&const DeepCollectionEquality().equals(other.recipes, _this.recipes)&&(identical(other.selectedKitchenId, _this.selectedKitchenId) || other.selectedKitchenId == _this.selectedKitchenId)&&(identical(other.category, _this.category) || other.category == _this.category)&&const DeepCollectionEquality().equals(other.pantryIds, _this.pantryIds)&&(identical(other.healthyOnly, _this.healthyOnly) || other.healthyOnly == _this.healthyOnly)&&(identical(other.preferences, _this.preferences) || other.preferences == _this.preferences)&&const DeepCollectionEquality().equals(other.friends, _this.friends)&&(identical(other.left, _this.left) || other.left == _this.left));
}


@override
int get hashCode {
  final _this = this as DiscoverState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.kitchens),const DeepCollectionEquality().hash(_this.recipes),_this.selectedKitchenId,_this.category,const DeepCollectionEquality().hash(_this.pantryIds),_this.healthyOnly,_this.preferences,const DeepCollectionEquality().hash(_this.friends),_this.left);
}

@override
String toString() {
  final _this = this as DiscoverState;
  return 'DiscoverState(kitchens: ${_this.kitchens}, recipes: ${_this.recipes}, selectedKitchenId: ${_this.selectedKitchenId}, category: ${_this.category}, pantryIds: ${_this.pantryIds}, healthyOnly: ${_this.healthyOnly}, preferences: ${_this.preferences}, friends: ${_this.friends}, left: ${_this.left})';
}


}

/// @nodoc
abstract mixin class $DiscoverStateCopyWith<$Res>  {
  factory $DiscoverStateCopyWith(DiscoverState value, $Res Function(DiscoverState) _then) = _$DiscoverStateCopyWithImpl;
@useResult
$Res call({
 List<Kitchen> kitchens, List<Recipe> recipes, String selectedKitchenId, MealCategory category, Set<String> pantryIds, bool healthyOnly, FoodPreferences preferences, List<Recipe>? friends, Nutrition? left
});


$FoodPreferencesCopyWith<$Res> get preferences;$NutritionCopyWith<$Res>? get left;

}
/// @nodoc
class _$DiscoverStateCopyWithImpl<$Res>
    implements $DiscoverStateCopyWith<$Res> {
  _$DiscoverStateCopyWithImpl(this._self, this._then);

  final DiscoverState _self;
  final $Res Function(DiscoverState) _then;

/// Create a copy of DiscoverState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kitchens = null,Object? recipes = null,Object? selectedKitchenId = null,Object? category = null,Object? pantryIds = null,Object? healthyOnly = null,Object? preferences = null,Object? friends = freezed,Object? left = freezed,}) {
  return _then(DiscoverState(
kitchens: null == kitchens ? _self.kitchens : kitchens // ignore: cast_nullable_to_non_nullable
as List<Kitchen>,recipes: null == recipes ? _self.recipes : recipes // ignore: cast_nullable_to_non_nullable
as List<Recipe>,selectedKitchenId: null == selectedKitchenId ? _self.selectedKitchenId : selectedKitchenId // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as MealCategory,pantryIds: null == pantryIds ? _self.pantryIds : pantryIds // ignore: cast_nullable_to_non_nullable
as Set<String>,healthyOnly: null == healthyOnly ? _self.healthyOnly : healthyOnly // ignore: cast_nullable_to_non_nullable
as bool,preferences: null == preferences ? _self.preferences : preferences // ignore: cast_nullable_to_non_nullable
as FoodPreferences,friends: freezed == friends ? _self.friends : friends // ignore: cast_nullable_to_non_nullable
as List<Recipe>?,left: freezed == left ? _self.left : left // ignore: cast_nullable_to_non_nullable
as Nutrition?,
  ));
}
/// Create a copy of DiscoverState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FoodPreferencesCopyWith<$Res> get preferences {
  
  return $FoodPreferencesCopyWith<$Res>(_self.preferences, (value) {
    return _then(_self.copyWith(preferences: value));
  });
}/// Create a copy of DiscoverState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionCopyWith<$Res>? get left {
    if (_self.left == null) {
    return null;
  }

  return $NutritionCopyWith<$Res>(_self.left!, (value) {
    return _then(_self.copyWith(left: value));
  });
}
}


/// Adds pattern-matching-related methods to [DiscoverState].
extension DiscoverStatePatterns on DiscoverState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiscoverState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiscoverState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiscoverState value)  $default,){
final _that = this;
switch (_that) {
case _DiscoverState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiscoverState value)?  $default,){
final _that = this;
switch (_that) {
case _DiscoverState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Kitchen> kitchens,  List<Recipe> recipes,  String selectedKitchenId,  MealCategory category,  Set<String> pantryIds,  bool healthyOnly,  FoodPreferences preferences,  List<Recipe>? friends,  Nutrition? left)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiscoverState() when $default != null:
return $default(_that.kitchens,_that.recipes,_that.selectedKitchenId,_that.category,_that.pantryIds,_that.healthyOnly,_that.preferences,_that.friends,_that.left);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Kitchen> kitchens,  List<Recipe> recipes,  String selectedKitchenId,  MealCategory category,  Set<String> pantryIds,  bool healthyOnly,  FoodPreferences preferences,  List<Recipe>? friends,  Nutrition? left)  $default,) {final _that = this;
switch (_that) {
case _DiscoverState():
return $default(_that.kitchens,_that.recipes,_that.selectedKitchenId,_that.category,_that.pantryIds,_that.healthyOnly,_that.preferences,_that.friends,_that.left);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Kitchen> kitchens,  List<Recipe> recipes,  String selectedKitchenId,  MealCategory category,  Set<String> pantryIds,  bool healthyOnly,  FoodPreferences preferences,  List<Recipe>? friends,  Nutrition? left)?  $default,) {final _that = this;
switch (_that) {
case _DiscoverState() when $default != null:
return $default(_that.kitchens,_that.recipes,_that.selectedKitchenId,_that.category,_that.pantryIds,_that.healthyOnly,_that.preferences,_that.friends,_that.left);case _:
  return null;

}
}

}

/// @nodoc


class _DiscoverState extends DiscoverState {
  const _DiscoverState({required  List<Kitchen> kitchens, required  List<Recipe> recipes, required this.selectedKitchenId, this.category = MealCategory.bowl,  Set<String> pantryIds = const <String>{}, this.healthyOnly = false, this.preferences = const FoodPreferences(),  List<Recipe>? friends, this.left}): _kitchens = kitchens,_recipes = recipes,_pantryIds = pantryIds,_friends = friends,super._();
  

 final  List<Kitchen> _kitchens;
@override List<Kitchen> get kitchens {
  if (_kitchens is EqualUnmodifiableListView) return _kitchens;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_kitchens);
}

 final  List<Recipe> _recipes;
@override List<Recipe> get recipes {
  if (_recipes is EqualUnmodifiableListView) return _recipes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recipes);
}

@override final  String selectedKitchenId;
@override@JsonKey() final  MealCategory category;
/// The ids of the ingredients at home.
 final  Set<String> _pantryIds;
/// The ids of the ingredients at home.
@override@JsonKey() Set<String> get pantryIds {
  if (_pantryIds is EqualUnmodifiableSetView) return _pantryIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pantryIds);
}

/// Whether only healthy dishes are offered.
@override@JsonKey() final  bool healthyOnly;
/// What the user doesn't want to eat.
@override@JsonKey() final  FoodPreferences preferences;
/// What the people the user follows share, or null while the community is
/// off.
 final  List<Recipe>? _friends;
/// What the people the user follows share, or null while the community is
/// off.
@override List<Recipe>? get friends {
  final value = _friends;
  if (value == null) return null;
  if (_friends is EqualUnmodifiableListView) return _friends;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// What is left of today's goals, or null until it is known.
@override final  Nutrition? left;

/// Create a copy of DiscoverState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiscoverStateCopyWith<_DiscoverState> get copyWith => __$DiscoverStateCopyWithImpl<_DiscoverState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiscoverState&&const DeepCollectionEquality().equals(other.kitchens, _kitchens)&&const DeepCollectionEquality().equals(other.recipes, _recipes)&&(identical(other.selectedKitchenId, selectedKitchenId) || other.selectedKitchenId == selectedKitchenId)&&(identical(other.category, category) || other.category == category)&&const DeepCollectionEquality().equals(other.pantryIds, _pantryIds)&&(identical(other.healthyOnly, healthyOnly) || other.healthyOnly == healthyOnly)&&(identical(other.preferences, preferences) || other.preferences == preferences)&&const DeepCollectionEquality().equals(other.friends, _friends)&&(identical(other.left, left) || other.left == left));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_kitchens),const DeepCollectionEquality().hash(_recipes),selectedKitchenId,category,const DeepCollectionEquality().hash(_pantryIds),healthyOnly,preferences,const DeepCollectionEquality().hash(_friends),left);
}

@override
String toString() {
    return 'DiscoverState(kitchens: $kitchens, recipes: $recipes, selectedKitchenId: $selectedKitchenId, category: $category, pantryIds: $pantryIds, healthyOnly: $healthyOnly, preferences: $preferences, friends: $friends, left: $left)';
}


}

/// @nodoc
abstract mixin class _$DiscoverStateCopyWith<$Res> implements $DiscoverStateCopyWith<$Res> {
  factory _$DiscoverStateCopyWith(_DiscoverState value, $Res Function(_DiscoverState) _then) = __$DiscoverStateCopyWithImpl;
@override @useResult
$Res call({
 List<Kitchen> kitchens, List<Recipe> recipes, String selectedKitchenId, MealCategory category, Set<String> pantryIds, bool healthyOnly, FoodPreferences preferences, List<Recipe>? friends, Nutrition? left
});


@override $FoodPreferencesCopyWith<$Res> get preferences;@override $NutritionCopyWith<$Res>? get left;

}
/// @nodoc
class __$DiscoverStateCopyWithImpl<$Res>
    implements _$DiscoverStateCopyWith<$Res> {
  __$DiscoverStateCopyWithImpl(this._self, this._then);

  final _DiscoverState _self;
  final $Res Function(_DiscoverState) _then;

/// Create a copy of DiscoverState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kitchens = null,Object? recipes = null,Object? selectedKitchenId = null,Object? category = null,Object? pantryIds = null,Object? healthyOnly = null,Object? preferences = null,Object? friends = freezed,Object? left = freezed,}) {
  return _then(_DiscoverState(
kitchens: null == kitchens ? _self._kitchens : kitchens // ignore: cast_nullable_to_non_nullable
as List<Kitchen>,recipes: null == recipes ? _self._recipes : recipes // ignore: cast_nullable_to_non_nullable
as List<Recipe>,selectedKitchenId: null == selectedKitchenId ? _self.selectedKitchenId : selectedKitchenId // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as MealCategory,pantryIds: null == pantryIds ? _self._pantryIds : pantryIds // ignore: cast_nullable_to_non_nullable
as Set<String>,healthyOnly: null == healthyOnly ? _self.healthyOnly : healthyOnly // ignore: cast_nullable_to_non_nullable
as bool,preferences: null == preferences ? _self.preferences : preferences // ignore: cast_nullable_to_non_nullable
as FoodPreferences,friends: freezed == friends ? _self._friends : friends // ignore: cast_nullable_to_non_nullable
as List<Recipe>?,left: freezed == left ? _self.left : left // ignore: cast_nullable_to_non_nullable
as Nutrition?,
  ));
}

/// Create a copy of DiscoverState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FoodPreferencesCopyWith<$Res> get preferences {
  
  return $FoodPreferencesCopyWith<$Res>(_self.preferences, (value) {
    return _then(_self.copyWith(preferences: value));
  });
}/// Create a copy of DiscoverState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionCopyWith<$Res>? get left {
    if (_self.left == null) {
    return null;
  }

  return $NutritionCopyWith<$Res>(_self.left!, (value) {
    return _then(_self.copyWith(left: value));
  });
}
}

// dart format on
