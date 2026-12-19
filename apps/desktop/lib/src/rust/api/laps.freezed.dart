// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'laps.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LapEventDto {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LapEventDto);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LapEventDto()';
}


}

/// @nodoc
class $LapEventDtoCopyWith<$Res>  {
$LapEventDtoCopyWith(LapEventDto _, $Res Function(LapEventDto) __);
}


/// Adds pattern-matching-related methods to [LapEventDto].
extension LapEventDtoPatterns on LapEventDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LapEventDto_SessionStarted value)?  sessionStarted,TResult Function( LapEventDto_LapSaved value)?  lapSaved,TResult Function( LapEventDto_Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LapEventDto_SessionStarted() when sessionStarted != null:
return sessionStarted(_that);case LapEventDto_LapSaved() when lapSaved != null:
return lapSaved(_that);case LapEventDto_Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LapEventDto_SessionStarted value)  sessionStarted,required TResult Function( LapEventDto_LapSaved value)  lapSaved,required TResult Function( LapEventDto_Error value)  error,}){
final _that = this;
switch (_that) {
case LapEventDto_SessionStarted():
return sessionStarted(_that);case LapEventDto_LapSaved():
return lapSaved(_that);case LapEventDto_Error():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LapEventDto_SessionStarted value)?  sessionStarted,TResult? Function( LapEventDto_LapSaved value)?  lapSaved,TResult? Function( LapEventDto_Error value)?  error,}){
final _that = this;
switch (_that) {
case LapEventDto_SessionStarted() when sessionStarted != null:
return sessionStarted(_that);case LapEventDto_LapSaved() when lapSaved != null:
return lapSaved(_that);case LapEventDto_Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( PlatformInt64 sessionId,  String track,  String carModel)?  sessionStarted,TResult Function( PlatformInt64 lapId,  int lapNumber,  int? lapTimeMs,  bool clean,  bool isBest)?  lapSaved,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LapEventDto_SessionStarted() when sessionStarted != null:
return sessionStarted(_that.sessionId,_that.track,_that.carModel);case LapEventDto_LapSaved() when lapSaved != null:
return lapSaved(_that.lapId,_that.lapNumber,_that.lapTimeMs,_that.clean,_that.isBest);case LapEventDto_Error() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( PlatformInt64 sessionId,  String track,  String carModel)  sessionStarted,required TResult Function( PlatformInt64 lapId,  int lapNumber,  int? lapTimeMs,  bool clean,  bool isBest)  lapSaved,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case LapEventDto_SessionStarted():
return sessionStarted(_that.sessionId,_that.track,_that.carModel);case LapEventDto_LapSaved():
return lapSaved(_that.lapId,_that.lapNumber,_that.lapTimeMs,_that.clean,_that.isBest);case LapEventDto_Error():
return error(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( PlatformInt64 sessionId,  String track,  String carModel)?  sessionStarted,TResult? Function( PlatformInt64 lapId,  int lapNumber,  int? lapTimeMs,  bool clean,  bool isBest)?  lapSaved,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case LapEventDto_SessionStarted() when sessionStarted != null:
return sessionStarted(_that.sessionId,_that.track,_that.carModel);case LapEventDto_LapSaved() when lapSaved != null:
return lapSaved(_that.lapId,_that.lapNumber,_that.lapTimeMs,_that.clean,_that.isBest);case LapEventDto_Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class LapEventDto_SessionStarted extends LapEventDto {
  const LapEventDto_SessionStarted({required this.sessionId, required this.track, required this.carModel}): super._();
  

 final  PlatformInt64 sessionId;
 final  String track;
 final  String carModel;

/// Create a copy of LapEventDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LapEventDto_SessionStartedCopyWith<LapEventDto_SessionStarted> get copyWith => _$LapEventDto_SessionStartedCopyWithImpl<LapEventDto_SessionStarted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LapEventDto_SessionStarted&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.track, track) || other.track == track)&&(identical(other.carModel, carModel) || other.carModel == carModel));
}


@override
int get hashCode => Object.hash(runtimeType,sessionId,track,carModel);

@override
String toString() {
  return 'LapEventDto.sessionStarted(sessionId: $sessionId, track: $track, carModel: $carModel)';
}


}

/// @nodoc
abstract mixin class $LapEventDto_SessionStartedCopyWith<$Res> implements $LapEventDtoCopyWith<$Res> {
  factory $LapEventDto_SessionStartedCopyWith(LapEventDto_SessionStarted value, $Res Function(LapEventDto_SessionStarted) _then) = _$LapEventDto_SessionStartedCopyWithImpl;
@useResult
$Res call({
 PlatformInt64 sessionId, String track, String carModel
});




}
/// @nodoc
class _$LapEventDto_SessionStartedCopyWithImpl<$Res>
    implements $LapEventDto_SessionStartedCopyWith<$Res> {
  _$LapEventDto_SessionStartedCopyWithImpl(this._self, this._then);

  final LapEventDto_SessionStarted _self;
  final $Res Function(LapEventDto_SessionStarted) _then;

/// Create a copy of LapEventDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? track = null,Object? carModel = null,}) {
  return _then(LapEventDto_SessionStarted(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as PlatformInt64,track: null == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as String,carModel: null == carModel ? _self.carModel : carModel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LapEventDto_LapSaved extends LapEventDto {
  const LapEventDto_LapSaved({required this.lapId, required this.lapNumber, this.lapTimeMs, required this.clean, required this.isBest}): super._();
  

 final  PlatformInt64 lapId;
 final  int lapNumber;
 final  int? lapTimeMs;
 final  bool clean;
 final  bool isBest;

/// Create a copy of LapEventDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LapEventDto_LapSavedCopyWith<LapEventDto_LapSaved> get copyWith => _$LapEventDto_LapSavedCopyWithImpl<LapEventDto_LapSaved>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LapEventDto_LapSaved&&(identical(other.lapId, lapId) || other.lapId == lapId)&&(identical(other.lapNumber, lapNumber) || other.lapNumber == lapNumber)&&(identical(other.lapTimeMs, lapTimeMs) || other.lapTimeMs == lapTimeMs)&&(identical(other.clean, clean) || other.clean == clean)&&(identical(other.isBest, isBest) || other.isBest == isBest));
}


@override
int get hashCode => Object.hash(runtimeType,lapId,lapNumber,lapTimeMs,clean,isBest);

@override
String toString() {
  return 'LapEventDto.lapSaved(lapId: $lapId, lapNumber: $lapNumber, lapTimeMs: $lapTimeMs, clean: $clean, isBest: $isBest)';
}


}

/// @nodoc
abstract mixin class $LapEventDto_LapSavedCopyWith<$Res> implements $LapEventDtoCopyWith<$Res> {
  factory $LapEventDto_LapSavedCopyWith(LapEventDto_LapSaved value, $Res Function(LapEventDto_LapSaved) _then) = _$LapEventDto_LapSavedCopyWithImpl;
@useResult
$Res call({
 PlatformInt64 lapId, int lapNumber, int? lapTimeMs, bool clean, bool isBest
});




}
/// @nodoc
class _$LapEventDto_LapSavedCopyWithImpl<$Res>
    implements $LapEventDto_LapSavedCopyWith<$Res> {
  _$LapEventDto_LapSavedCopyWithImpl(this._self, this._then);

  final LapEventDto_LapSaved _self;
  final $Res Function(LapEventDto_LapSaved) _then;

/// Create a copy of LapEventDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lapId = null,Object? lapNumber = null,Object? lapTimeMs = freezed,Object? clean = null,Object? isBest = null,}) {
  return _then(LapEventDto_LapSaved(
lapId: null == lapId ? _self.lapId : lapId // ignore: cast_nullable_to_non_nullable
as PlatformInt64,lapNumber: null == lapNumber ? _self.lapNumber : lapNumber // ignore: cast_nullable_to_non_nullable
as int,lapTimeMs: freezed == lapTimeMs ? _self.lapTimeMs : lapTimeMs // ignore: cast_nullable_to_non_nullable
as int?,clean: null == clean ? _self.clean : clean // ignore: cast_nullable_to_non_nullable
as bool,isBest: null == isBest ? _self.isBest : isBest // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class LapEventDto_Error extends LapEventDto {
  const LapEventDto_Error({required this.message}): super._();
  

 final  String message;

/// Create a copy of LapEventDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LapEventDto_ErrorCopyWith<LapEventDto_Error> get copyWith => _$LapEventDto_ErrorCopyWithImpl<LapEventDto_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LapEventDto_Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'LapEventDto.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $LapEventDto_ErrorCopyWith<$Res> implements $LapEventDtoCopyWith<$Res> {
  factory $LapEventDto_ErrorCopyWith(LapEventDto_Error value, $Res Function(LapEventDto_Error) _then) = _$LapEventDto_ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$LapEventDto_ErrorCopyWithImpl<$Res>
    implements $LapEventDto_ErrorCopyWith<$Res> {
  _$LapEventDto_ErrorCopyWithImpl(this._self, this._then);

  final LapEventDto_Error _self;
  final $Res Function(LapEventDto_Error) _then;

/// Create a copy of LapEventDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(LapEventDto_Error(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
