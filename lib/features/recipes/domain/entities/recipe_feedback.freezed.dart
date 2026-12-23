// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recipe_feedback.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecipeFeedback {

 String get recipeId; FeedbackKind get kind;/// The language the recipe was read in, so a mistake in the text can be
/// found.
 String get languageCode;/// The user's own words, or empty.
 String get note;
/// Create a copy of RecipeFeedback
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeFeedbackCopyWith<RecipeFeedback> get copyWith => _$RecipeFeedbackCopyWithImpl<RecipeFeedback>(this as RecipeFeedback, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RecipeFeedback;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeFeedback&&(identical(other.recipeId, _this.recipeId) || other.recipeId == _this.recipeId)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.languageCode, _this.languageCode) || other.languageCode == _this.languageCode)&&(identical(other.note, _this.note) || other.note == _this.note));
}


@override
int get hashCode {
  final _this = this as RecipeFeedback;
  return Object.hash(runtimeType,_this.recipeId,_this.kind,_this.languageCode,_this.note);
}

@override
String toString() {
  final _this = this as RecipeFeedback;
  return 'RecipeFeedback(recipeId: ${_this.recipeId}, kind: ${_this.kind}, languageCode: ${_this.languageCode}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $RecipeFeedbackCopyWith<$Res>  {
  factory $RecipeFeedbackCopyWith(RecipeFeedback value, $Res Function(RecipeFeedback) _then) = _$RecipeFeedbackCopyWithImpl;
@useResult
$Res call({
 String recipeId, FeedbackKind kind, String languageCode, String note
});




}
/// @nodoc
class _$RecipeFeedbackCopyWithImpl<$Res>
    implements $RecipeFeedbackCopyWith<$Res> {
  _$RecipeFeedbackCopyWithImpl(this._self, this._then);

  final RecipeFeedback _self;
  final $Res Function(RecipeFeedback) _then;

/// Create a copy of RecipeFeedback
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? recipeId = null,Object? kind = null,Object? languageCode = null,Object? note = null,}) {
  return _then(RecipeFeedback(
recipeId: null == recipeId ? _self.recipeId : recipeId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as FeedbackKind,languageCode: null == languageCode ? _self.languageCode : languageCode // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RecipeFeedback].
extension RecipeFeedbackPatterns on RecipeFeedback {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeFeedback value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeFeedback() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeFeedback value)  $default,){
final _that = this;
switch (_that) {
case _RecipeFeedback():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeFeedback value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeFeedback() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String recipeId,  FeedbackKind kind,  String languageCode,  String note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeFeedback() when $default != null:
return $default(_that.recipeId,_that.kind,_that.languageCode,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String recipeId,  FeedbackKind kind,  String languageCode,  String note)  $default,) {final _that = this;
switch (_that) {
case _RecipeFeedback():
return $default(_that.recipeId,_that.kind,_that.languageCode,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String recipeId,  FeedbackKind kind,  String languageCode,  String note)?  $default,) {final _that = this;
switch (_that) {
case _RecipeFeedback() when $default != null:
return $default(_that.recipeId,_that.kind,_that.languageCode,_that.note);case _:
  return null;

}
}

}

/// @nodoc


class _RecipeFeedback implements RecipeFeedback {
  const _RecipeFeedback({required this.recipeId, required this.kind, required this.languageCode, this.note = ''});
  

@override final  String recipeId;
@override final  FeedbackKind kind;
/// The language the recipe was read in, so a mistake in the text can be
/// found.
@override final  String languageCode;
/// The user's own words, or empty.
@override@JsonKey() final  String note;

/// Create a copy of RecipeFeedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeFeedbackCopyWith<_RecipeFeedback> get copyWith => __$RecipeFeedbackCopyWithImpl<_RecipeFeedback>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeFeedback&&(identical(other.recipeId, recipeId) || other.recipeId == recipeId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.languageCode, languageCode) || other.languageCode == languageCode)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,recipeId,kind,languageCode,note);
}

@override
String toString() {
    return 'RecipeFeedback(recipeId: $recipeId, kind: $kind, languageCode: $languageCode, note: $note)';
}


}

/// @nodoc
abstract mixin class _$RecipeFeedbackCopyWith<$Res> implements $RecipeFeedbackCopyWith<$Res> {
  factory _$RecipeFeedbackCopyWith(_RecipeFeedback value, $Res Function(_RecipeFeedback) _then) = __$RecipeFeedbackCopyWithImpl;
@override @useResult
$Res call({
 String recipeId, FeedbackKind kind, String languageCode, String note
});




}
/// @nodoc
class __$RecipeFeedbackCopyWithImpl<$Res>
    implements _$RecipeFeedbackCopyWith<$Res> {
  __$RecipeFeedbackCopyWithImpl(this._self, this._then);

  final _RecipeFeedback _self;
  final $Res Function(_RecipeFeedback) _then;

/// Create a copy of RecipeFeedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? recipeId = null,Object? kind = null,Object? languageCode = null,Object? note = null,}) {
  return _then(_RecipeFeedback(
recipeId: null == recipeId ? _self.recipeId : recipeId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as FeedbackKind,languageCode: null == languageCode ? _self.languageCode : languageCode // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
