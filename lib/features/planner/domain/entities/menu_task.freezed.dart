// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'menu_task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MenuTask {

 List<MenuMeal> get meals;
/// Create a copy of MenuTask
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MenuTaskCopyWith<MenuTask> get copyWith => _$MenuTaskCopyWithImpl<MenuTask>(this as MenuTask, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MenuTask;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MenuTask&&const DeepCollectionEquality().equals(other.meals, _this.meals));
}


@override
int get hashCode {
  final _this = this as MenuTask;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.meals));
}

@override
String toString() {
  final _this = this as MenuTask;
  return 'MenuTask(meals: ${_this.meals})';
}


}

/// @nodoc
abstract mixin class $MenuTaskCopyWith<$Res>  {
  factory $MenuTaskCopyWith(MenuTask value, $Res Function(MenuTask) _then) = _$MenuTaskCopyWithImpl;
@useResult
$Res call({
 List<MenuMeal> meals
});




}
/// @nodoc
class _$MenuTaskCopyWithImpl<$Res>
    implements $MenuTaskCopyWith<$Res> {
  _$MenuTaskCopyWithImpl(this._self, this._then);

  final MenuTask _self;
  final $Res Function(MenuTask) _then;

/// Create a copy of MenuTask
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? meals = null,}) {
  return _then(MenuTask(
meals: null == meals ? _self.meals : meals // ignore: cast_nullable_to_non_nullable
as List<MenuMeal>,
  ));
}

}


/// Adds pattern-matching-related methods to [MenuTask].
extension MenuTaskPatterns on MenuTask {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MenuTask value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MenuTask() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MenuTask value)  $default,){
final _that = this;
switch (_that) {
case _MenuTask():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MenuTask value)?  $default,){
final _that = this;
switch (_that) {
case _MenuTask() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MenuMeal> meals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MenuTask() when $default != null:
return $default(_that.meals);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MenuMeal> meals)  $default,) {final _that = this;
switch (_that) {
case _MenuTask():
return $default(_that.meals);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MenuMeal> meals)?  $default,) {final _that = this;
switch (_that) {
case _MenuTask() when $default != null:
return $default(_that.meals);case _:
  return null;

}
}

}

/// @nodoc


class _MenuTask extends MenuTask {
  const _MenuTask({required  List<MenuMeal> meals}): _meals = meals,super._();
  

 final  List<MenuMeal> _meals;
@override List<MenuMeal> get meals {
  if (_meals is EqualUnmodifiableListView) return _meals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_meals);
}


/// Create a copy of MenuTask
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MenuTaskCopyWith<_MenuTask> get copyWith => __$MenuTaskCopyWithImpl<_MenuTask>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MenuTask&&const DeepCollectionEquality().equals(other.meals, _meals));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_meals));
}

@override
String toString() {
    return 'MenuTask(meals: $meals)';
}


}

/// @nodoc
abstract mixin class _$MenuTaskCopyWith<$Res> implements $MenuTaskCopyWith<$Res> {
  factory _$MenuTaskCopyWith(_MenuTask value, $Res Function(_MenuTask) _then) = __$MenuTaskCopyWithImpl;
@override @useResult
$Res call({
 List<MenuMeal> meals
});




}
/// @nodoc
class __$MenuTaskCopyWithImpl<$Res>
    implements _$MenuTaskCopyWith<$Res> {
  __$MenuTaskCopyWithImpl(this._self, this._then);

  final _MenuTask _self;
  final $Res Function(_MenuTask) _then;

/// Create a copy of MenuTask
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? meals = null,}) {
  return _then(_MenuTask(
meals: null == meals ? _self._meals : meals // ignore: cast_nullable_to_non_nullable
as List<MenuMeal>,
  ));
}


}

// dart format on
