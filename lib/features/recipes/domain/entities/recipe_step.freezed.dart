// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recipe_step.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecipeStep {

/// Counts from 1.
 int get stepNumber;/// A one-word label, such as "Prep".
 LocalizedText get tag; LocalizedText get title; LocalizedText get text;/// How long the step's timer runs, or `null` for a step without one.
 Duration? get timer;/// The ingredients shown as chips on this step.
 List<String> get ingredientIds; String? get image;
/// Create a copy of RecipeStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeStepCopyWith<RecipeStep> get copyWith => _$RecipeStepCopyWithImpl<RecipeStep>(this as RecipeStep, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RecipeStep;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeStep&&(identical(other.stepNumber, _this.stepNumber) || other.stepNumber == _this.stepNumber)&&(identical(other.tag, _this.tag) || other.tag == _this.tag)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.timer, _this.timer) || other.timer == _this.timer)&&const DeepCollectionEquality().equals(other.ingredientIds, _this.ingredientIds)&&(identical(other.image, _this.image) || other.image == _this.image));
}


@override
int get hashCode {
  final _this = this as RecipeStep;
  return Object.hash(runtimeType,_this.stepNumber,_this.tag,_this.title,_this.text,_this.timer,const DeepCollectionEquality().hash(_this.ingredientIds),_this.image);
}

@override
String toString() {
  final _this = this as RecipeStep;
  return 'RecipeStep(stepNumber: ${_this.stepNumber}, tag: ${_this.tag}, title: ${_this.title}, text: ${_this.text}, timer: ${_this.timer}, ingredientIds: ${_this.ingredientIds}, image: ${_this.image})';
}


}

/// @nodoc
abstract mixin class $RecipeStepCopyWith<$Res>  {
  factory $RecipeStepCopyWith(RecipeStep value, $Res Function(RecipeStep) _then) = _$RecipeStepCopyWithImpl;
@useResult
$Res call({
 int stepNumber, LocalizedText tag, LocalizedText title, LocalizedText text, Duration? timer, List<String> ingredientIds, String? image
});


$LocalizedTextCopyWith<$Res> get tag;$LocalizedTextCopyWith<$Res> get title;$LocalizedTextCopyWith<$Res> get text;

}
/// @nodoc
class _$RecipeStepCopyWithImpl<$Res>
    implements $RecipeStepCopyWith<$Res> {
  _$RecipeStepCopyWithImpl(this._self, this._then);

  final RecipeStep _self;
  final $Res Function(RecipeStep) _then;

/// Create a copy of RecipeStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stepNumber = null,Object? tag = null,Object? title = null,Object? text = null,Object? timer = freezed,Object? ingredientIds = null,Object? image = freezed,}) {
  return _then(RecipeStep(
stepNumber: null == stepNumber ? _self.stepNumber : stepNumber // ignore: cast_nullable_to_non_nullable
as int,tag: null == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as LocalizedText,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedText,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as LocalizedText,timer: freezed == timer ? _self.timer : timer // ignore: cast_nullable_to_non_nullable
as Duration?,ingredientIds: null == ingredientIds ? _self.ingredientIds : ingredientIds // ignore: cast_nullable_to_non_nullable
as List<String>,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of RecipeStep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get tag {
  
  return $LocalizedTextCopyWith<$Res>(_self.tag, (value) {
    return _then(_self.copyWith(tag: value));
  });
}/// Create a copy of RecipeStep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get title {
  
  return $LocalizedTextCopyWith<$Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}/// Create a copy of RecipeStep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get text {
  
  return $LocalizedTextCopyWith<$Res>(_self.text, (value) {
    return _then(_self.copyWith(text: value));
  });
}
}


/// Adds pattern-matching-related methods to [RecipeStep].
extension RecipeStepPatterns on RecipeStep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeStep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeStep() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeStep value)  $default,){
final _that = this;
switch (_that) {
case _RecipeStep():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeStep value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeStep() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int stepNumber,  LocalizedText tag,  LocalizedText title,  LocalizedText text,  Duration? timer,  List<String> ingredientIds,  String? image)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeStep() when $default != null:
return $default(_that.stepNumber,_that.tag,_that.title,_that.text,_that.timer,_that.ingredientIds,_that.image);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int stepNumber,  LocalizedText tag,  LocalizedText title,  LocalizedText text,  Duration? timer,  List<String> ingredientIds,  String? image)  $default,) {final _that = this;
switch (_that) {
case _RecipeStep():
return $default(_that.stepNumber,_that.tag,_that.title,_that.text,_that.timer,_that.ingredientIds,_that.image);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int stepNumber,  LocalizedText tag,  LocalizedText title,  LocalizedText text,  Duration? timer,  List<String> ingredientIds,  String? image)?  $default,) {final _that = this;
switch (_that) {
case _RecipeStep() when $default != null:
return $default(_that.stepNumber,_that.tag,_that.title,_that.text,_that.timer,_that.ingredientIds,_that.image);case _:
  return null;

}
}

}

/// @nodoc


class _RecipeStep extends RecipeStep {
  const _RecipeStep({required this.stepNumber, required this.tag, required this.title, required this.text, this.timer,  List<String> ingredientIds = const <String>[], this.image}): _ingredientIds = ingredientIds,super._();
  

/// Counts from 1.
@override final  int stepNumber;
/// A one-word label, such as "Prep".
@override final  LocalizedText tag;
@override final  LocalizedText title;
@override final  LocalizedText text;
/// How long the step's timer runs, or `null` for a step without one.
@override final  Duration? timer;
/// The ingredients shown as chips on this step.
 final  List<String> _ingredientIds;
/// The ingredients shown as chips on this step.
@override@JsonKey() List<String> get ingredientIds {
  if (_ingredientIds is EqualUnmodifiableListView) return _ingredientIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ingredientIds);
}

@override final  String? image;

/// Create a copy of RecipeStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeStepCopyWith<_RecipeStep> get copyWith => __$RecipeStepCopyWithImpl<_RecipeStep>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeStep&&(identical(other.stepNumber, stepNumber) || other.stepNumber == stepNumber)&&(identical(other.tag, tag) || other.tag == tag)&&(identical(other.title, title) || other.title == title)&&(identical(other.text, text) || other.text == text)&&(identical(other.timer, timer) || other.timer == timer)&&const DeepCollectionEquality().equals(other.ingredientIds, _ingredientIds)&&(identical(other.image, image) || other.image == image));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stepNumber,tag,title,text,timer,const DeepCollectionEquality().hash(_ingredientIds),image);
}

@override
String toString() {
    return 'RecipeStep(stepNumber: $stepNumber, tag: $tag, title: $title, text: $text, timer: $timer, ingredientIds: $ingredientIds, image: $image)';
}


}

/// @nodoc
abstract mixin class _$RecipeStepCopyWith<$Res> implements $RecipeStepCopyWith<$Res> {
  factory _$RecipeStepCopyWith(_RecipeStep value, $Res Function(_RecipeStep) _then) = __$RecipeStepCopyWithImpl;
@override @useResult
$Res call({
 int stepNumber, LocalizedText tag, LocalizedText title, LocalizedText text, Duration? timer, List<String> ingredientIds, String? image
});


@override $LocalizedTextCopyWith<$Res> get tag;@override $LocalizedTextCopyWith<$Res> get title;@override $LocalizedTextCopyWith<$Res> get text;

}
/// @nodoc
class __$RecipeStepCopyWithImpl<$Res>
    implements _$RecipeStepCopyWith<$Res> {
  __$RecipeStepCopyWithImpl(this._self, this._then);

  final _RecipeStep _self;
  final $Res Function(_RecipeStep) _then;

/// Create a copy of RecipeStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stepNumber = null,Object? tag = null,Object? title = null,Object? text = null,Object? timer = freezed,Object? ingredientIds = null,Object? image = freezed,}) {
  return _then(_RecipeStep(
stepNumber: null == stepNumber ? _self.stepNumber : stepNumber // ignore: cast_nullable_to_non_nullable
as int,tag: null == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as LocalizedText,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedText,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as LocalizedText,timer: freezed == timer ? _self.timer : timer // ignore: cast_nullable_to_non_nullable
as Duration?,ingredientIds: null == ingredientIds ? _self._ingredientIds : ingredientIds // ignore: cast_nullable_to_non_nullable
as List<String>,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of RecipeStep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get tag {
  
  return $LocalizedTextCopyWith<$Res>(_self.tag, (value) {
    return _then(_self.copyWith(tag: value));
  });
}/// Create a copy of RecipeStep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get title {
  
  return $LocalizedTextCopyWith<$Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}/// Create a copy of RecipeStep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get text {
  
  return $LocalizedTextCopyWith<$Res>(_self.text, (value) {
    return _then(_self.copyWith(text: value));
  });
}
}

// dart format on
