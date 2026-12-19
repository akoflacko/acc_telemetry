// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AiViewState {

/// The lap and reference the state belongs to.
 int? get lapId; int? get referenceId;/// What will be sent; set by [AiController.preview].
 AiPreview? get preview; AiAnswer? get answer; AiFailed<AiAnswer>? get failure; String? get questionAnswer; AiFailed<String>? get questionFailure; bool get busy;
/// Create a copy of AiViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiViewStateCopyWith<AiViewState> get copyWith => _$AiViewStateCopyWithImpl<AiViewState>(this as AiViewState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiViewState&&(identical(other.lapId, lapId) || other.lapId == lapId)&&(identical(other.referenceId, referenceId) || other.referenceId == referenceId)&&(identical(other.preview, preview) || other.preview == preview)&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.questionAnswer, questionAnswer) || other.questionAnswer == questionAnswer)&&(identical(other.questionFailure, questionFailure) || other.questionFailure == questionFailure)&&(identical(other.busy, busy) || other.busy == busy));
}


@override
int get hashCode => Object.hash(runtimeType,lapId,referenceId,preview,answer,failure,questionAnswer,questionFailure,busy);

@override
String toString() {
  return 'AiViewState(lapId: $lapId, referenceId: $referenceId, preview: $preview, answer: $answer, failure: $failure, questionAnswer: $questionAnswer, questionFailure: $questionFailure, busy: $busy)';
}


}

/// @nodoc
abstract mixin class $AiViewStateCopyWith<$Res>  {
  factory $AiViewStateCopyWith(AiViewState value, $Res Function(AiViewState) _then) = _$AiViewStateCopyWithImpl;
@useResult
$Res call({
 int? lapId, int? referenceId, AiPreview? preview, AiAnswer? answer, AiFailed<AiAnswer>? failure, String? questionAnswer, AiFailed<String>? questionFailure, bool busy
});


$AiPreviewCopyWith<$Res>? get preview;$AiAnswerCopyWith<$Res>? get answer;

}
/// @nodoc
class _$AiViewStateCopyWithImpl<$Res>
    implements $AiViewStateCopyWith<$Res> {
  _$AiViewStateCopyWithImpl(this._self, this._then);

  final AiViewState _self;
  final $Res Function(AiViewState) _then;

/// Create a copy of AiViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lapId = freezed,Object? referenceId = freezed,Object? preview = freezed,Object? answer = freezed,Object? failure = freezed,Object? questionAnswer = freezed,Object? questionFailure = freezed,Object? busy = null,}) {
  return _then(_self.copyWith(
lapId: freezed == lapId ? _self.lapId : lapId // ignore: cast_nullable_to_non_nullable
as int?,referenceId: freezed == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as int?,preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as AiPreview?,answer: freezed == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as AiAnswer?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AiFailed<AiAnswer>?,questionAnswer: freezed == questionAnswer ? _self.questionAnswer : questionAnswer // ignore: cast_nullable_to_non_nullable
as String?,questionFailure: freezed == questionFailure ? _self.questionFailure : questionFailure // ignore: cast_nullable_to_non_nullable
as AiFailed<String>?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of AiViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AiPreviewCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $AiPreviewCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}/// Create a copy of AiViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AiAnswerCopyWith<$Res>? get answer {
    if (_self.answer == null) {
    return null;
  }

  return $AiAnswerCopyWith<$Res>(_self.answer!, (value) {
    return _then(_self.copyWith(answer: value));
  });
}
}


/// Adds pattern-matching-related methods to [AiViewState].
extension AiViewStatePatterns on AiViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiViewState value)  $default,){
final _that = this;
switch (_that) {
case _AiViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiViewState value)?  $default,){
final _that = this;
switch (_that) {
case _AiViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? lapId,  int? referenceId,  AiPreview? preview,  AiAnswer? answer,  AiFailed<AiAnswer>? failure,  String? questionAnswer,  AiFailed<String>? questionFailure,  bool busy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiViewState() when $default != null:
return $default(_that.lapId,_that.referenceId,_that.preview,_that.answer,_that.failure,_that.questionAnswer,_that.questionFailure,_that.busy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? lapId,  int? referenceId,  AiPreview? preview,  AiAnswer? answer,  AiFailed<AiAnswer>? failure,  String? questionAnswer,  AiFailed<String>? questionFailure,  bool busy)  $default,) {final _that = this;
switch (_that) {
case _AiViewState():
return $default(_that.lapId,_that.referenceId,_that.preview,_that.answer,_that.failure,_that.questionAnswer,_that.questionFailure,_that.busy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? lapId,  int? referenceId,  AiPreview? preview,  AiAnswer? answer,  AiFailed<AiAnswer>? failure,  String? questionAnswer,  AiFailed<String>? questionFailure,  bool busy)?  $default,) {final _that = this;
switch (_that) {
case _AiViewState() when $default != null:
return $default(_that.lapId,_that.referenceId,_that.preview,_that.answer,_that.failure,_that.questionAnswer,_that.questionFailure,_that.busy);case _:
  return null;

}
}

}

/// @nodoc


class _AiViewState implements AiViewState {
  const _AiViewState({this.lapId, this.referenceId, this.preview, this.answer, this.failure, this.questionAnswer, this.questionFailure, this.busy = false});
  

/// The lap and reference the state belongs to.
@override final  int? lapId;
@override final  int? referenceId;
/// What will be sent; set by [AiController.preview].
@override final  AiPreview? preview;
@override final  AiAnswer? answer;
@override final  AiFailed<AiAnswer>? failure;
@override final  String? questionAnswer;
@override final  AiFailed<String>? questionFailure;
@override@JsonKey() final  bool busy;

/// Create a copy of AiViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiViewStateCopyWith<_AiViewState> get copyWith => __$AiViewStateCopyWithImpl<_AiViewState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiViewState&&(identical(other.lapId, lapId) || other.lapId == lapId)&&(identical(other.referenceId, referenceId) || other.referenceId == referenceId)&&(identical(other.preview, preview) || other.preview == preview)&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.questionAnswer, questionAnswer) || other.questionAnswer == questionAnswer)&&(identical(other.questionFailure, questionFailure) || other.questionFailure == questionFailure)&&(identical(other.busy, busy) || other.busy == busy));
}


@override
int get hashCode => Object.hash(runtimeType,lapId,referenceId,preview,answer,failure,questionAnswer,questionFailure,busy);

@override
String toString() {
  return 'AiViewState(lapId: $lapId, referenceId: $referenceId, preview: $preview, answer: $answer, failure: $failure, questionAnswer: $questionAnswer, questionFailure: $questionFailure, busy: $busy)';
}


}

/// @nodoc
abstract mixin class _$AiViewStateCopyWith<$Res> implements $AiViewStateCopyWith<$Res> {
  factory _$AiViewStateCopyWith(_AiViewState value, $Res Function(_AiViewState) _then) = __$AiViewStateCopyWithImpl;
@override @useResult
$Res call({
 int? lapId, int? referenceId, AiPreview? preview, AiAnswer? answer, AiFailed<AiAnswer>? failure, String? questionAnswer, AiFailed<String>? questionFailure, bool busy
});


@override $AiPreviewCopyWith<$Res>? get preview;@override $AiAnswerCopyWith<$Res>? get answer;

}
/// @nodoc
class __$AiViewStateCopyWithImpl<$Res>
    implements _$AiViewStateCopyWith<$Res> {
  __$AiViewStateCopyWithImpl(this._self, this._then);

  final _AiViewState _self;
  final $Res Function(_AiViewState) _then;

/// Create a copy of AiViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lapId = freezed,Object? referenceId = freezed,Object? preview = freezed,Object? answer = freezed,Object? failure = freezed,Object? questionAnswer = freezed,Object? questionFailure = freezed,Object? busy = null,}) {
  return _then(_AiViewState(
lapId: freezed == lapId ? _self.lapId : lapId // ignore: cast_nullable_to_non_nullable
as int?,referenceId: freezed == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as int?,preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as AiPreview?,answer: freezed == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as AiAnswer?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AiFailed<AiAnswer>?,questionAnswer: freezed == questionAnswer ? _self.questionAnswer : questionAnswer // ignore: cast_nullable_to_non_nullable
as String?,questionFailure: freezed == questionFailure ? _self.questionFailure : questionFailure // ignore: cast_nullable_to_non_nullable
as AiFailed<String>?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of AiViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AiPreviewCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $AiPreviewCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}/// Create a copy of AiViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AiAnswerCopyWith<$Res>? get answer {
    if (_self.answer == null) {
    return null;
  }

  return $AiAnswerCopyWith<$Res>(_self.answer!, (value) {
    return _then(_self.copyWith(answer: value));
  });
}
}

// dart format on
