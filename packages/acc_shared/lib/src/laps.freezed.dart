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
mixin _$LapFlags {

 bool get valid; bool get complete; bool get outLap; bool get inLap; bool get pit;
/// Create a copy of LapFlags
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LapFlagsCopyWith<LapFlags> get copyWith => _$LapFlagsCopyWithImpl<LapFlags>(this as LapFlags, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LapFlags&&(identical(other.valid, valid) || other.valid == valid)&&(identical(other.complete, complete) || other.complete == complete)&&(identical(other.outLap, outLap) || other.outLap == outLap)&&(identical(other.inLap, inLap) || other.inLap == inLap)&&(identical(other.pit, pit) || other.pit == pit));
}


@override
int get hashCode => Object.hash(runtimeType,valid,complete,outLap,inLap,pit);

@override
String toString() {
  return 'LapFlags(valid: $valid, complete: $complete, outLap: $outLap, inLap: $inLap, pit: $pit)';
}


}

/// @nodoc
abstract mixin class $LapFlagsCopyWith<$Res>  {
  factory $LapFlagsCopyWith(LapFlags value, $Res Function(LapFlags) _then) = _$LapFlagsCopyWithImpl;
@useResult
$Res call({
 bool valid, bool complete, bool outLap, bool inLap, bool pit
});




}
/// @nodoc
class _$LapFlagsCopyWithImpl<$Res>
    implements $LapFlagsCopyWith<$Res> {
  _$LapFlagsCopyWithImpl(this._self, this._then);

  final LapFlags _self;
  final $Res Function(LapFlags) _then;

/// Create a copy of LapFlags
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? valid = null,Object? complete = null,Object? outLap = null,Object? inLap = null,Object? pit = null,}) {
  return _then(_self.copyWith(
valid: null == valid ? _self.valid : valid // ignore: cast_nullable_to_non_nullable
as bool,complete: null == complete ? _self.complete : complete // ignore: cast_nullable_to_non_nullable
as bool,outLap: null == outLap ? _self.outLap : outLap // ignore: cast_nullable_to_non_nullable
as bool,inLap: null == inLap ? _self.inLap : inLap // ignore: cast_nullable_to_non_nullable
as bool,pit: null == pit ? _self.pit : pit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LapFlags].
extension LapFlagsPatterns on LapFlags {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LapFlags value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LapFlags() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LapFlags value)  $default,){
final _that = this;
switch (_that) {
case _LapFlags():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LapFlags value)?  $default,){
final _that = this;
switch (_that) {
case _LapFlags() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool valid,  bool complete,  bool outLap,  bool inLap,  bool pit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LapFlags() when $default != null:
return $default(_that.valid,_that.complete,_that.outLap,_that.inLap,_that.pit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool valid,  bool complete,  bool outLap,  bool inLap,  bool pit)  $default,) {final _that = this;
switch (_that) {
case _LapFlags():
return $default(_that.valid,_that.complete,_that.outLap,_that.inLap,_that.pit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool valid,  bool complete,  bool outLap,  bool inLap,  bool pit)?  $default,) {final _that = this;
switch (_that) {
case _LapFlags() when $default != null:
return $default(_that.valid,_that.complete,_that.outLap,_that.inLap,_that.pit);case _:
  return null;

}
}

}

/// @nodoc


class _LapFlags extends LapFlags {
  const _LapFlags({this.valid = true, this.complete = true, this.outLap = false, this.inLap = false, this.pit = false}): super._();
  

@override@JsonKey() final  bool valid;
@override@JsonKey() final  bool complete;
@override@JsonKey() final  bool outLap;
@override@JsonKey() final  bool inLap;
@override@JsonKey() final  bool pit;

/// Create a copy of LapFlags
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LapFlagsCopyWith<_LapFlags> get copyWith => __$LapFlagsCopyWithImpl<_LapFlags>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LapFlags&&(identical(other.valid, valid) || other.valid == valid)&&(identical(other.complete, complete) || other.complete == complete)&&(identical(other.outLap, outLap) || other.outLap == outLap)&&(identical(other.inLap, inLap) || other.inLap == inLap)&&(identical(other.pit, pit) || other.pit == pit));
}


@override
int get hashCode => Object.hash(runtimeType,valid,complete,outLap,inLap,pit);

@override
String toString() {
  return 'LapFlags(valid: $valid, complete: $complete, outLap: $outLap, inLap: $inLap, pit: $pit)';
}


}

/// @nodoc
abstract mixin class _$LapFlagsCopyWith<$Res> implements $LapFlagsCopyWith<$Res> {
  factory _$LapFlagsCopyWith(_LapFlags value, $Res Function(_LapFlags) _then) = __$LapFlagsCopyWithImpl;
@override @useResult
$Res call({
 bool valid, bool complete, bool outLap, bool inLap, bool pit
});




}
/// @nodoc
class __$LapFlagsCopyWithImpl<$Res>
    implements _$LapFlagsCopyWith<$Res> {
  __$LapFlagsCopyWithImpl(this._self, this._then);

  final _LapFlags _self;
  final $Res Function(_LapFlags) _then;

/// Create a copy of LapFlags
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? valid = null,Object? complete = null,Object? outLap = null,Object? inLap = null,Object? pit = null,}) {
  return _then(_LapFlags(
valid: null == valid ? _self.valid : valid // ignore: cast_nullable_to_non_nullable
as bool,complete: null == complete ? _self.complete : complete // ignore: cast_nullable_to_non_nullable
as bool,outLap: null == outLap ? _self.outLap : outLap // ignore: cast_nullable_to_non_nullable
as bool,inLap: null == inLap ? _self.inLap : inLap // ignore: cast_nullable_to_non_nullable
as bool,pit: null == pit ? _self.pit : pit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$LapConditions {

/// °C
 double get airTemp;/// °C
 double get roadTemp; String get grip; String get rain;
/// Create a copy of LapConditions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LapConditionsCopyWith<LapConditions> get copyWith => _$LapConditionsCopyWithImpl<LapConditions>(this as LapConditions, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LapConditions&&(identical(other.airTemp, airTemp) || other.airTemp == airTemp)&&(identical(other.roadTemp, roadTemp) || other.roadTemp == roadTemp)&&(identical(other.grip, grip) || other.grip == grip)&&(identical(other.rain, rain) || other.rain == rain));
}


@override
int get hashCode => Object.hash(runtimeType,airTemp,roadTemp,grip,rain);

@override
String toString() {
  return 'LapConditions(airTemp: $airTemp, roadTemp: $roadTemp, grip: $grip, rain: $rain)';
}


}

/// @nodoc
abstract mixin class $LapConditionsCopyWith<$Res>  {
  factory $LapConditionsCopyWith(LapConditions value, $Res Function(LapConditions) _then) = _$LapConditionsCopyWithImpl;
@useResult
$Res call({
 double airTemp, double roadTemp, String grip, String rain
});




}
/// @nodoc
class _$LapConditionsCopyWithImpl<$Res>
    implements $LapConditionsCopyWith<$Res> {
  _$LapConditionsCopyWithImpl(this._self, this._then);

  final LapConditions _self;
  final $Res Function(LapConditions) _then;

/// Create a copy of LapConditions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? airTemp = null,Object? roadTemp = null,Object? grip = null,Object? rain = null,}) {
  return _then(_self.copyWith(
airTemp: null == airTemp ? _self.airTemp : airTemp // ignore: cast_nullable_to_non_nullable
as double,roadTemp: null == roadTemp ? _self.roadTemp : roadTemp // ignore: cast_nullable_to_non_nullable
as double,grip: null == grip ? _self.grip : grip // ignore: cast_nullable_to_non_nullable
as String,rain: null == rain ? _self.rain : rain // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LapConditions].
extension LapConditionsPatterns on LapConditions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LapConditions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LapConditions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LapConditions value)  $default,){
final _that = this;
switch (_that) {
case _LapConditions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LapConditions value)?  $default,){
final _that = this;
switch (_that) {
case _LapConditions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double airTemp,  double roadTemp,  String grip,  String rain)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LapConditions() when $default != null:
return $default(_that.airTemp,_that.roadTemp,_that.grip,_that.rain);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double airTemp,  double roadTemp,  String grip,  String rain)  $default,) {final _that = this;
switch (_that) {
case _LapConditions():
return $default(_that.airTemp,_that.roadTemp,_that.grip,_that.rain);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double airTemp,  double roadTemp,  String grip,  String rain)?  $default,) {final _that = this;
switch (_that) {
case _LapConditions() when $default != null:
return $default(_that.airTemp,_that.roadTemp,_that.grip,_that.rain);case _:
  return null;

}
}

}

/// @nodoc


class _LapConditions implements LapConditions {
  const _LapConditions({this.airTemp = 0, this.roadTemp = 0, this.grip = '', this.rain = ''});
  

/// °C
@override@JsonKey() final  double airTemp;
/// °C
@override@JsonKey() final  double roadTemp;
@override@JsonKey() final  String grip;
@override@JsonKey() final  String rain;

/// Create a copy of LapConditions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LapConditionsCopyWith<_LapConditions> get copyWith => __$LapConditionsCopyWithImpl<_LapConditions>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LapConditions&&(identical(other.airTemp, airTemp) || other.airTemp == airTemp)&&(identical(other.roadTemp, roadTemp) || other.roadTemp == roadTemp)&&(identical(other.grip, grip) || other.grip == grip)&&(identical(other.rain, rain) || other.rain == rain));
}


@override
int get hashCode => Object.hash(runtimeType,airTemp,roadTemp,grip,rain);

@override
String toString() {
  return 'LapConditions(airTemp: $airTemp, roadTemp: $roadTemp, grip: $grip, rain: $rain)';
}


}

/// @nodoc
abstract mixin class _$LapConditionsCopyWith<$Res> implements $LapConditionsCopyWith<$Res> {
  factory _$LapConditionsCopyWith(_LapConditions value, $Res Function(_LapConditions) _then) = __$LapConditionsCopyWithImpl;
@override @useResult
$Res call({
 double airTemp, double roadTemp, String grip, String rain
});




}
/// @nodoc
class __$LapConditionsCopyWithImpl<$Res>
    implements _$LapConditionsCopyWith<$Res> {
  __$LapConditionsCopyWithImpl(this._self, this._then);

  final _LapConditions _self;
  final $Res Function(_LapConditions) _then;

/// Create a copy of LapConditions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? airTemp = null,Object? roadTemp = null,Object? grip = null,Object? rain = null,}) {
  return _then(_LapConditions(
airTemp: null == airTemp ? _self.airTemp : airTemp // ignore: cast_nullable_to_non_nullable
as double,roadTemp: null == roadTemp ? _self.roadTemp : roadTemp // ignore: cast_nullable_to_non_nullable
as double,grip: null == grip ? _self.grip : grip // ignore: cast_nullable_to_non_nullable
as String,rain: null == rain ? _self.rain : rain // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$Lap {

 int get id; int get sessionId; String get track; String get carModel; int get lapNumber; Duration? get lapTime; List<Duration> get sectors; LapFlags get flags; bool get isBest; bool get imported; LapConditions get conditions; String? get setupName; String? get note; DateTime get recordedAt;/// m
 double get trackLength;
/// Create a copy of Lap
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LapCopyWith<Lap> get copyWith => _$LapCopyWithImpl<Lap>(this as Lap, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Lap&&(identical(other.id, id) || other.id == id)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.track, track) || other.track == track)&&(identical(other.carModel, carModel) || other.carModel == carModel)&&(identical(other.lapNumber, lapNumber) || other.lapNumber == lapNumber)&&(identical(other.lapTime, lapTime) || other.lapTime == lapTime)&&const DeepCollectionEquality().equals(other.sectors, sectors)&&(identical(other.flags, flags) || other.flags == flags)&&(identical(other.isBest, isBest) || other.isBest == isBest)&&(identical(other.imported, imported) || other.imported == imported)&&(identical(other.conditions, conditions) || other.conditions == conditions)&&(identical(other.setupName, setupName) || other.setupName == setupName)&&(identical(other.note, note) || other.note == note)&&(identical(other.recordedAt, recordedAt) || other.recordedAt == recordedAt)&&(identical(other.trackLength, trackLength) || other.trackLength == trackLength));
}


@override
int get hashCode => Object.hash(runtimeType,id,sessionId,track,carModel,lapNumber,lapTime,const DeepCollectionEquality().hash(sectors),flags,isBest,imported,conditions,setupName,note,recordedAt,trackLength);

@override
String toString() {
  return 'Lap(id: $id, sessionId: $sessionId, track: $track, carModel: $carModel, lapNumber: $lapNumber, lapTime: $lapTime, sectors: $sectors, flags: $flags, isBest: $isBest, imported: $imported, conditions: $conditions, setupName: $setupName, note: $note, recordedAt: $recordedAt, trackLength: $trackLength)';
}


}

/// @nodoc
abstract mixin class $LapCopyWith<$Res>  {
  factory $LapCopyWith(Lap value, $Res Function(Lap) _then) = _$LapCopyWithImpl;
@useResult
$Res call({
 int id, int sessionId, String track, String carModel, int lapNumber, Duration? lapTime, List<Duration> sectors, LapFlags flags, bool isBest, bool imported, LapConditions conditions, String? setupName, String? note, DateTime recordedAt, double trackLength
});


$LapFlagsCopyWith<$Res> get flags;$LapConditionsCopyWith<$Res> get conditions;

}
/// @nodoc
class _$LapCopyWithImpl<$Res>
    implements $LapCopyWith<$Res> {
  _$LapCopyWithImpl(this._self, this._then);

  final Lap _self;
  final $Res Function(Lap) _then;

/// Create a copy of Lap
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? sessionId = null,Object? track = null,Object? carModel = null,Object? lapNumber = null,Object? lapTime = freezed,Object? sectors = null,Object? flags = null,Object? isBest = null,Object? imported = null,Object? conditions = null,Object? setupName = freezed,Object? note = freezed,Object? recordedAt = null,Object? trackLength = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as int,track: null == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as String,carModel: null == carModel ? _self.carModel : carModel // ignore: cast_nullable_to_non_nullable
as String,lapNumber: null == lapNumber ? _self.lapNumber : lapNumber // ignore: cast_nullable_to_non_nullable
as int,lapTime: freezed == lapTime ? _self.lapTime : lapTime // ignore: cast_nullable_to_non_nullable
as Duration?,sectors: null == sectors ? _self.sectors : sectors // ignore: cast_nullable_to_non_nullable
as List<Duration>,flags: null == flags ? _self.flags : flags // ignore: cast_nullable_to_non_nullable
as LapFlags,isBest: null == isBest ? _self.isBest : isBest // ignore: cast_nullable_to_non_nullable
as bool,imported: null == imported ? _self.imported : imported // ignore: cast_nullable_to_non_nullable
as bool,conditions: null == conditions ? _self.conditions : conditions // ignore: cast_nullable_to_non_nullable
as LapConditions,setupName: freezed == setupName ? _self.setupName : setupName // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,recordedAt: null == recordedAt ? _self.recordedAt : recordedAt // ignore: cast_nullable_to_non_nullable
as DateTime,trackLength: null == trackLength ? _self.trackLength : trackLength // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
/// Create a copy of Lap
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LapFlagsCopyWith<$Res> get flags {
  
  return $LapFlagsCopyWith<$Res>(_self.flags, (value) {
    return _then(_self.copyWith(flags: value));
  });
}/// Create a copy of Lap
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LapConditionsCopyWith<$Res> get conditions {
  
  return $LapConditionsCopyWith<$Res>(_self.conditions, (value) {
    return _then(_self.copyWith(conditions: value));
  });
}
}


/// Adds pattern-matching-related methods to [Lap].
extension LapPatterns on Lap {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Lap value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Lap() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Lap value)  $default,){
final _that = this;
switch (_that) {
case _Lap():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Lap value)?  $default,){
final _that = this;
switch (_that) {
case _Lap() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int sessionId,  String track,  String carModel,  int lapNumber,  Duration? lapTime,  List<Duration> sectors,  LapFlags flags,  bool isBest,  bool imported,  LapConditions conditions,  String? setupName,  String? note,  DateTime recordedAt,  double trackLength)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Lap() when $default != null:
return $default(_that.id,_that.sessionId,_that.track,_that.carModel,_that.lapNumber,_that.lapTime,_that.sectors,_that.flags,_that.isBest,_that.imported,_that.conditions,_that.setupName,_that.note,_that.recordedAt,_that.trackLength);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int sessionId,  String track,  String carModel,  int lapNumber,  Duration? lapTime,  List<Duration> sectors,  LapFlags flags,  bool isBest,  bool imported,  LapConditions conditions,  String? setupName,  String? note,  DateTime recordedAt,  double trackLength)  $default,) {final _that = this;
switch (_that) {
case _Lap():
return $default(_that.id,_that.sessionId,_that.track,_that.carModel,_that.lapNumber,_that.lapTime,_that.sectors,_that.flags,_that.isBest,_that.imported,_that.conditions,_that.setupName,_that.note,_that.recordedAt,_that.trackLength);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int sessionId,  String track,  String carModel,  int lapNumber,  Duration? lapTime,  List<Duration> sectors,  LapFlags flags,  bool isBest,  bool imported,  LapConditions conditions,  String? setupName,  String? note,  DateTime recordedAt,  double trackLength)?  $default,) {final _that = this;
switch (_that) {
case _Lap() when $default != null:
return $default(_that.id,_that.sessionId,_that.track,_that.carModel,_that.lapNumber,_that.lapTime,_that.sectors,_that.flags,_that.isBest,_that.imported,_that.conditions,_that.setupName,_that.note,_that.recordedAt,_that.trackLength);case _:
  return null;

}
}

}

/// @nodoc


class _Lap implements Lap {
  const _Lap({required this.id, required this.sessionId, required this.track, required this.carModel, required this.lapNumber, this.lapTime, final  List<Duration> sectors = const <Duration>[], this.flags = const LapFlags(), this.isBest = false, this.imported = false, this.conditions = const LapConditions(), this.setupName, this.note, required this.recordedAt, this.trackLength = 0}): _sectors = sectors;
  

@override final  int id;
@override final  int sessionId;
@override final  String track;
@override final  String carModel;
@override final  int lapNumber;
@override final  Duration? lapTime;
 final  List<Duration> _sectors;
@override@JsonKey() List<Duration> get sectors {
  if (_sectors is EqualUnmodifiableListView) return _sectors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sectors);
}

@override@JsonKey() final  LapFlags flags;
@override@JsonKey() final  bool isBest;
@override@JsonKey() final  bool imported;
@override@JsonKey() final  LapConditions conditions;
@override final  String? setupName;
@override final  String? note;
@override final  DateTime recordedAt;
/// m
@override@JsonKey() final  double trackLength;

/// Create a copy of Lap
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LapCopyWith<_Lap> get copyWith => __$LapCopyWithImpl<_Lap>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Lap&&(identical(other.id, id) || other.id == id)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.track, track) || other.track == track)&&(identical(other.carModel, carModel) || other.carModel == carModel)&&(identical(other.lapNumber, lapNumber) || other.lapNumber == lapNumber)&&(identical(other.lapTime, lapTime) || other.lapTime == lapTime)&&const DeepCollectionEquality().equals(other._sectors, _sectors)&&(identical(other.flags, flags) || other.flags == flags)&&(identical(other.isBest, isBest) || other.isBest == isBest)&&(identical(other.imported, imported) || other.imported == imported)&&(identical(other.conditions, conditions) || other.conditions == conditions)&&(identical(other.setupName, setupName) || other.setupName == setupName)&&(identical(other.note, note) || other.note == note)&&(identical(other.recordedAt, recordedAt) || other.recordedAt == recordedAt)&&(identical(other.trackLength, trackLength) || other.trackLength == trackLength));
}


@override
int get hashCode => Object.hash(runtimeType,id,sessionId,track,carModel,lapNumber,lapTime,const DeepCollectionEquality().hash(_sectors),flags,isBest,imported,conditions,setupName,note,recordedAt,trackLength);

@override
String toString() {
  return 'Lap(id: $id, sessionId: $sessionId, track: $track, carModel: $carModel, lapNumber: $lapNumber, lapTime: $lapTime, sectors: $sectors, flags: $flags, isBest: $isBest, imported: $imported, conditions: $conditions, setupName: $setupName, note: $note, recordedAt: $recordedAt, trackLength: $trackLength)';
}


}

/// @nodoc
abstract mixin class _$LapCopyWith<$Res> implements $LapCopyWith<$Res> {
  factory _$LapCopyWith(_Lap value, $Res Function(_Lap) _then) = __$LapCopyWithImpl;
@override @useResult
$Res call({
 int id, int sessionId, String track, String carModel, int lapNumber, Duration? lapTime, List<Duration> sectors, LapFlags flags, bool isBest, bool imported, LapConditions conditions, String? setupName, String? note, DateTime recordedAt, double trackLength
});


@override $LapFlagsCopyWith<$Res> get flags;@override $LapConditionsCopyWith<$Res> get conditions;

}
/// @nodoc
class __$LapCopyWithImpl<$Res>
    implements _$LapCopyWith<$Res> {
  __$LapCopyWithImpl(this._self, this._then);

  final _Lap _self;
  final $Res Function(_Lap) _then;

/// Create a copy of Lap
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? sessionId = null,Object? track = null,Object? carModel = null,Object? lapNumber = null,Object? lapTime = freezed,Object? sectors = null,Object? flags = null,Object? isBest = null,Object? imported = null,Object? conditions = null,Object? setupName = freezed,Object? note = freezed,Object? recordedAt = null,Object? trackLength = null,}) {
  return _then(_Lap(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as int,track: null == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as String,carModel: null == carModel ? _self.carModel : carModel // ignore: cast_nullable_to_non_nullable
as String,lapNumber: null == lapNumber ? _self.lapNumber : lapNumber // ignore: cast_nullable_to_non_nullable
as int,lapTime: freezed == lapTime ? _self.lapTime : lapTime // ignore: cast_nullable_to_non_nullable
as Duration?,sectors: null == sectors ? _self._sectors : sectors // ignore: cast_nullable_to_non_nullable
as List<Duration>,flags: null == flags ? _self.flags : flags // ignore: cast_nullable_to_non_nullable
as LapFlags,isBest: null == isBest ? _self.isBest : isBest // ignore: cast_nullable_to_non_nullable
as bool,imported: null == imported ? _self.imported : imported // ignore: cast_nullable_to_non_nullable
as bool,conditions: null == conditions ? _self.conditions : conditions // ignore: cast_nullable_to_non_nullable
as LapConditions,setupName: freezed == setupName ? _self.setupName : setupName // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,recordedAt: null == recordedAt ? _self.recordedAt : recordedAt // ignore: cast_nullable_to_non_nullable
as DateTime,trackLength: null == trackLength ? _self.trackLength : trackLength // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of Lap
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LapFlagsCopyWith<$Res> get flags {
  
  return $LapFlagsCopyWith<$Res>(_self.flags, (value) {
    return _then(_self.copyWith(flags: value));
  });
}/// Create a copy of Lap
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LapConditionsCopyWith<$Res> get conditions {
  
  return $LapConditionsCopyWith<$Res>(_self.conditions, (value) {
    return _then(_self.copyWith(conditions: value));
  });
}
}

/// @nodoc
mixin _$Session {

 int get id; DateTime get startedAt; String get track; String get carModel; String get sessionType;/// live, mock or import
 String get source;
/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionCopyWith<Session> get copyWith => _$SessionCopyWithImpl<Session>(this as Session, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Session&&(identical(other.id, id) || other.id == id)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.track, track) || other.track == track)&&(identical(other.carModel, carModel) || other.carModel == carModel)&&(identical(other.sessionType, sessionType) || other.sessionType == sessionType)&&(identical(other.source, source) || other.source == source));
}


@override
int get hashCode => Object.hash(runtimeType,id,startedAt,track,carModel,sessionType,source);

@override
String toString() {
  return 'Session(id: $id, startedAt: $startedAt, track: $track, carModel: $carModel, sessionType: $sessionType, source: $source)';
}


}

/// @nodoc
abstract mixin class $SessionCopyWith<$Res>  {
  factory $SessionCopyWith(Session value, $Res Function(Session) _then) = _$SessionCopyWithImpl;
@useResult
$Res call({
 int id, DateTime startedAt, String track, String carModel, String sessionType, String source
});




}
/// @nodoc
class _$SessionCopyWithImpl<$Res>
    implements $SessionCopyWith<$Res> {
  _$SessionCopyWithImpl(this._self, this._then);

  final Session _self;
  final $Res Function(Session) _then;

/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? startedAt = null,Object? track = null,Object? carModel = null,Object? sessionType = null,Object? source = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,track: null == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as String,carModel: null == carModel ? _self.carModel : carModel // ignore: cast_nullable_to_non_nullable
as String,sessionType: null == sessionType ? _self.sessionType : sessionType // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Session].
extension SessionPatterns on Session {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Session value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Session() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Session value)  $default,){
final _that = this;
switch (_that) {
case _Session():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Session value)?  $default,){
final _that = this;
switch (_that) {
case _Session() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  DateTime startedAt,  String track,  String carModel,  String sessionType,  String source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Session() when $default != null:
return $default(_that.id,_that.startedAt,_that.track,_that.carModel,_that.sessionType,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  DateTime startedAt,  String track,  String carModel,  String sessionType,  String source)  $default,) {final _that = this;
switch (_that) {
case _Session():
return $default(_that.id,_that.startedAt,_that.track,_that.carModel,_that.sessionType,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  DateTime startedAt,  String track,  String carModel,  String sessionType,  String source)?  $default,) {final _that = this;
switch (_that) {
case _Session() when $default != null:
return $default(_that.id,_that.startedAt,_that.track,_that.carModel,_that.sessionType,_that.source);case _:
  return null;

}
}

}

/// @nodoc


class _Session implements Session {
  const _Session({required this.id, required this.startedAt, required this.track, required this.carModel, required this.sessionType, required this.source});
  

@override final  int id;
@override final  DateTime startedAt;
@override final  String track;
@override final  String carModel;
@override final  String sessionType;
/// live, mock or import
@override final  String source;

/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionCopyWith<_Session> get copyWith => __$SessionCopyWithImpl<_Session>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Session&&(identical(other.id, id) || other.id == id)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.track, track) || other.track == track)&&(identical(other.carModel, carModel) || other.carModel == carModel)&&(identical(other.sessionType, sessionType) || other.sessionType == sessionType)&&(identical(other.source, source) || other.source == source));
}


@override
int get hashCode => Object.hash(runtimeType,id,startedAt,track,carModel,sessionType,source);

@override
String toString() {
  return 'Session(id: $id, startedAt: $startedAt, track: $track, carModel: $carModel, sessionType: $sessionType, source: $source)';
}


}

/// @nodoc
abstract mixin class _$SessionCopyWith<$Res> implements $SessionCopyWith<$Res> {
  factory _$SessionCopyWith(_Session value, $Res Function(_Session) _then) = __$SessionCopyWithImpl;
@override @useResult
$Res call({
 int id, DateTime startedAt, String track, String carModel, String sessionType, String source
});




}
/// @nodoc
class __$SessionCopyWithImpl<$Res>
    implements _$SessionCopyWith<$Res> {
  __$SessionCopyWithImpl(this._self, this._then);

  final _Session _self;
  final $Res Function(_Session) _then;

/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? startedAt = null,Object? track = null,Object? carModel = null,Object? sessionType = null,Object? source = null,}) {
  return _then(_Session(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,track: null == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as String,carModel: null == carModel ? _self.carModel : carModel // ignore: cast_nullable_to_non_nullable
as String,sessionType: null == sessionType ? _self.sessionType : sessionType // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$TrackCar {

 String get track; String get carModel;
/// Create a copy of TrackCar
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackCarCopyWith<TrackCar> get copyWith => _$TrackCarCopyWithImpl<TrackCar>(this as TrackCar, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackCar&&(identical(other.track, track) || other.track == track)&&(identical(other.carModel, carModel) || other.carModel == carModel));
}


@override
int get hashCode => Object.hash(runtimeType,track,carModel);



}

/// @nodoc
abstract mixin class $TrackCarCopyWith<$Res>  {
  factory $TrackCarCopyWith(TrackCar value, $Res Function(TrackCar) _then) = _$TrackCarCopyWithImpl;
@useResult
$Res call({
 String track, String carModel
});




}
/// @nodoc
class _$TrackCarCopyWithImpl<$Res>
    implements $TrackCarCopyWith<$Res> {
  _$TrackCarCopyWithImpl(this._self, this._then);

  final TrackCar _self;
  final $Res Function(TrackCar) _then;

/// Create a copy of TrackCar
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? track = null,Object? carModel = null,}) {
  return _then(_self.copyWith(
track: null == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as String,carModel: null == carModel ? _self.carModel : carModel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackCar].
extension TrackCarPatterns on TrackCar {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackCar value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackCar() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackCar value)  $default,){
final _that = this;
switch (_that) {
case _TrackCar():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackCar value)?  $default,){
final _that = this;
switch (_that) {
case _TrackCar() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String track,  String carModel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackCar() when $default != null:
return $default(_that.track,_that.carModel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String track,  String carModel)  $default,) {final _that = this;
switch (_that) {
case _TrackCar():
return $default(_that.track,_that.carModel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String track,  String carModel)?  $default,) {final _that = this;
switch (_that) {
case _TrackCar() when $default != null:
return $default(_that.track,_that.carModel);case _:
  return null;

}
}

}

/// @nodoc


class _TrackCar extends TrackCar {
  const _TrackCar({required this.track, required this.carModel}): super._();
  

@override final  String track;
@override final  String carModel;

/// Create a copy of TrackCar
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackCarCopyWith<_TrackCar> get copyWith => __$TrackCarCopyWithImpl<_TrackCar>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackCar&&(identical(other.track, track) || other.track == track)&&(identical(other.carModel, carModel) || other.carModel == carModel));
}


@override
int get hashCode => Object.hash(runtimeType,track,carModel);



}

/// @nodoc
abstract mixin class _$TrackCarCopyWith<$Res> implements $TrackCarCopyWith<$Res> {
  factory _$TrackCarCopyWith(_TrackCar value, $Res Function(_TrackCar) _then) = __$TrackCarCopyWithImpl;
@override @useResult
$Res call({
 String track, String carModel
});




}
/// @nodoc
class __$TrackCarCopyWithImpl<$Res>
    implements _$TrackCarCopyWith<$Res> {
  __$TrackCarCopyWithImpl(this._self, this._then);

  final _TrackCar _self;
  final $Res Function(_TrackCar) _then;

/// Create a copy of TrackCar
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? track = null,Object? carModel = null,}) {
  return _then(_TrackCar(
track: null == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as String,carModel: null == carModel ? _self.carModel : carModel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$LapEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LapEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LapEvent()';
}


}

/// @nodoc
class $LapEventCopyWith<$Res>  {
$LapEventCopyWith(LapEvent _, $Res Function(LapEvent) __);
}


/// Adds pattern-matching-related methods to [LapEvent].
extension LapEventPatterns on LapEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LapEventSessionStarted value)?  sessionStarted,TResult Function( LapEventLapSaved value)?  lapSaved,TResult Function( LapEventError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LapEventSessionStarted() when sessionStarted != null:
return sessionStarted(_that);case LapEventLapSaved() when lapSaved != null:
return lapSaved(_that);case LapEventError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LapEventSessionStarted value)  sessionStarted,required TResult Function( LapEventLapSaved value)  lapSaved,required TResult Function( LapEventError value)  error,}){
final _that = this;
switch (_that) {
case LapEventSessionStarted():
return sessionStarted(_that);case LapEventLapSaved():
return lapSaved(_that);case LapEventError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LapEventSessionStarted value)?  sessionStarted,TResult? Function( LapEventLapSaved value)?  lapSaved,TResult? Function( LapEventError value)?  error,}){
final _that = this;
switch (_that) {
case LapEventSessionStarted() when sessionStarted != null:
return sessionStarted(_that);case LapEventLapSaved() when lapSaved != null:
return lapSaved(_that);case LapEventError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int sessionId,  String track,  String carModel)?  sessionStarted,TResult Function( int lapId,  int lapNumber,  Duration? lapTime,  bool clean,  bool isBest)?  lapSaved,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LapEventSessionStarted() when sessionStarted != null:
return sessionStarted(_that.sessionId,_that.track,_that.carModel);case LapEventLapSaved() when lapSaved != null:
return lapSaved(_that.lapId,_that.lapNumber,_that.lapTime,_that.clean,_that.isBest);case LapEventError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int sessionId,  String track,  String carModel)  sessionStarted,required TResult Function( int lapId,  int lapNumber,  Duration? lapTime,  bool clean,  bool isBest)  lapSaved,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case LapEventSessionStarted():
return sessionStarted(_that.sessionId,_that.track,_that.carModel);case LapEventLapSaved():
return lapSaved(_that.lapId,_that.lapNumber,_that.lapTime,_that.clean,_that.isBest);case LapEventError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int sessionId,  String track,  String carModel)?  sessionStarted,TResult? Function( int lapId,  int lapNumber,  Duration? lapTime,  bool clean,  bool isBest)?  lapSaved,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case LapEventSessionStarted() when sessionStarted != null:
return sessionStarted(_that.sessionId,_that.track,_that.carModel);case LapEventLapSaved() when lapSaved != null:
return lapSaved(_that.lapId,_that.lapNumber,_that.lapTime,_that.clean,_that.isBest);case LapEventError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class LapEventSessionStarted implements LapEvent {
  const LapEventSessionStarted({required this.sessionId, required this.track, required this.carModel});
  

 final  int sessionId;
 final  String track;
 final  String carModel;

/// Create a copy of LapEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LapEventSessionStartedCopyWith<LapEventSessionStarted> get copyWith => _$LapEventSessionStartedCopyWithImpl<LapEventSessionStarted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LapEventSessionStarted&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.track, track) || other.track == track)&&(identical(other.carModel, carModel) || other.carModel == carModel));
}


@override
int get hashCode => Object.hash(runtimeType,sessionId,track,carModel);

@override
String toString() {
  return 'LapEvent.sessionStarted(sessionId: $sessionId, track: $track, carModel: $carModel)';
}


}

/// @nodoc
abstract mixin class $LapEventSessionStartedCopyWith<$Res> implements $LapEventCopyWith<$Res> {
  factory $LapEventSessionStartedCopyWith(LapEventSessionStarted value, $Res Function(LapEventSessionStarted) _then) = _$LapEventSessionStartedCopyWithImpl;
@useResult
$Res call({
 int sessionId, String track, String carModel
});




}
/// @nodoc
class _$LapEventSessionStartedCopyWithImpl<$Res>
    implements $LapEventSessionStartedCopyWith<$Res> {
  _$LapEventSessionStartedCopyWithImpl(this._self, this._then);

  final LapEventSessionStarted _self;
  final $Res Function(LapEventSessionStarted) _then;

/// Create a copy of LapEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? track = null,Object? carModel = null,}) {
  return _then(LapEventSessionStarted(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as int,track: null == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as String,carModel: null == carModel ? _self.carModel : carModel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LapEventLapSaved implements LapEvent {
  const LapEventLapSaved({required this.lapId, required this.lapNumber, this.lapTime, required this.clean, required this.isBest});
  

 final  int lapId;
 final  int lapNumber;
 final  Duration? lapTime;
 final  bool clean;
 final  bool isBest;

/// Create a copy of LapEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LapEventLapSavedCopyWith<LapEventLapSaved> get copyWith => _$LapEventLapSavedCopyWithImpl<LapEventLapSaved>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LapEventLapSaved&&(identical(other.lapId, lapId) || other.lapId == lapId)&&(identical(other.lapNumber, lapNumber) || other.lapNumber == lapNumber)&&(identical(other.lapTime, lapTime) || other.lapTime == lapTime)&&(identical(other.clean, clean) || other.clean == clean)&&(identical(other.isBest, isBest) || other.isBest == isBest));
}


@override
int get hashCode => Object.hash(runtimeType,lapId,lapNumber,lapTime,clean,isBest);

@override
String toString() {
  return 'LapEvent.lapSaved(lapId: $lapId, lapNumber: $lapNumber, lapTime: $lapTime, clean: $clean, isBest: $isBest)';
}


}

/// @nodoc
abstract mixin class $LapEventLapSavedCopyWith<$Res> implements $LapEventCopyWith<$Res> {
  factory $LapEventLapSavedCopyWith(LapEventLapSaved value, $Res Function(LapEventLapSaved) _then) = _$LapEventLapSavedCopyWithImpl;
@useResult
$Res call({
 int lapId, int lapNumber, Duration? lapTime, bool clean, bool isBest
});




}
/// @nodoc
class _$LapEventLapSavedCopyWithImpl<$Res>
    implements $LapEventLapSavedCopyWith<$Res> {
  _$LapEventLapSavedCopyWithImpl(this._self, this._then);

  final LapEventLapSaved _self;
  final $Res Function(LapEventLapSaved) _then;

/// Create a copy of LapEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lapId = null,Object? lapNumber = null,Object? lapTime = freezed,Object? clean = null,Object? isBest = null,}) {
  return _then(LapEventLapSaved(
lapId: null == lapId ? _self.lapId : lapId // ignore: cast_nullable_to_non_nullable
as int,lapNumber: null == lapNumber ? _self.lapNumber : lapNumber // ignore: cast_nullable_to_non_nullable
as int,lapTime: freezed == lapTime ? _self.lapTime : lapTime // ignore: cast_nullable_to_non_nullable
as Duration?,clean: null == clean ? _self.clean : clean // ignore: cast_nullable_to_non_nullable
as bool,isBest: null == isBest ? _self.isBest : isBest // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class LapEventError implements LapEvent {
  const LapEventError(this.message);
  

 final  String message;

/// Create a copy of LapEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LapEventErrorCopyWith<LapEventError> get copyWith => _$LapEventErrorCopyWithImpl<LapEventError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LapEventError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'LapEvent.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $LapEventErrorCopyWith<$Res> implements $LapEventCopyWith<$Res> {
  factory $LapEventErrorCopyWith(LapEventError value, $Res Function(LapEventError) _then) = _$LapEventErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$LapEventErrorCopyWithImpl<$Res>
    implements $LapEventErrorCopyWith<$Res> {
  _$LapEventErrorCopyWithImpl(this._self, this._then);

  final LapEventError _self;
  final $Res Function(LapEventError) _then;

/// Create a copy of LapEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(LapEventError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$Channels {

/// ms
 Float32List get time;/// km/h
 Float32List get speed; Float32List get gas; Float32List get brake; Float32List get steer; Float32List get gear;/// psi, FL FR RL RR
 List<Float32List> get pressure;/// °C, FL FR RL RR
 List<Float32List> get tyreTemp;
/// Create a copy of Channels
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelsCopyWith<Channels> get copyWith => _$ChannelsCopyWithImpl<Channels>(this as Channels, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Channels&&const DeepCollectionEquality().equals(other.time, time)&&const DeepCollectionEquality().equals(other.speed, speed)&&const DeepCollectionEquality().equals(other.gas, gas)&&const DeepCollectionEquality().equals(other.brake, brake)&&const DeepCollectionEquality().equals(other.steer, steer)&&const DeepCollectionEquality().equals(other.gear, gear)&&const DeepCollectionEquality().equals(other.pressure, pressure)&&const DeepCollectionEquality().equals(other.tyreTemp, tyreTemp));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(time),const DeepCollectionEquality().hash(speed),const DeepCollectionEquality().hash(gas),const DeepCollectionEquality().hash(brake),const DeepCollectionEquality().hash(steer),const DeepCollectionEquality().hash(gear),const DeepCollectionEquality().hash(pressure),const DeepCollectionEquality().hash(tyreTemp));

@override
String toString() {
  return 'Channels(time: $time, speed: $speed, gas: $gas, brake: $brake, steer: $steer, gear: $gear, pressure: $pressure, tyreTemp: $tyreTemp)';
}


}

/// @nodoc
abstract mixin class $ChannelsCopyWith<$Res>  {
  factory $ChannelsCopyWith(Channels value, $Res Function(Channels) _then) = _$ChannelsCopyWithImpl;
@useResult
$Res call({
 Float32List time, Float32List speed, Float32List gas, Float32List brake, Float32List steer, Float32List gear, List<Float32List> pressure, List<Float32List> tyreTemp
});




}
/// @nodoc
class _$ChannelsCopyWithImpl<$Res>
    implements $ChannelsCopyWith<$Res> {
  _$ChannelsCopyWithImpl(this._self, this._then);

  final Channels _self;
  final $Res Function(Channels) _then;

/// Create a copy of Channels
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? time = null,Object? speed = null,Object? gas = null,Object? brake = null,Object? steer = null,Object? gear = null,Object? pressure = null,Object? tyreTemp = null,}) {
  return _then(_self.copyWith(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as Float32List,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as Float32List,gas: null == gas ? _self.gas : gas // ignore: cast_nullable_to_non_nullable
as Float32List,brake: null == brake ? _self.brake : brake // ignore: cast_nullable_to_non_nullable
as Float32List,steer: null == steer ? _self.steer : steer // ignore: cast_nullable_to_non_nullable
as Float32List,gear: null == gear ? _self.gear : gear // ignore: cast_nullable_to_non_nullable
as Float32List,pressure: null == pressure ? _self.pressure : pressure // ignore: cast_nullable_to_non_nullable
as List<Float32List>,tyreTemp: null == tyreTemp ? _self.tyreTemp : tyreTemp // ignore: cast_nullable_to_non_nullable
as List<Float32List>,
  ));
}

}


/// Adds pattern-matching-related methods to [Channels].
extension ChannelsPatterns on Channels {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Channels value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Channels() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Channels value)  $default,){
final _that = this;
switch (_that) {
case _Channels():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Channels value)?  $default,){
final _that = this;
switch (_that) {
case _Channels() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Float32List time,  Float32List speed,  Float32List gas,  Float32List brake,  Float32List steer,  Float32List gear,  List<Float32List> pressure,  List<Float32List> tyreTemp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Channels() when $default != null:
return $default(_that.time,_that.speed,_that.gas,_that.brake,_that.steer,_that.gear,_that.pressure,_that.tyreTemp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Float32List time,  Float32List speed,  Float32List gas,  Float32List brake,  Float32List steer,  Float32List gear,  List<Float32List> pressure,  List<Float32List> tyreTemp)  $default,) {final _that = this;
switch (_that) {
case _Channels():
return $default(_that.time,_that.speed,_that.gas,_that.brake,_that.steer,_that.gear,_that.pressure,_that.tyreTemp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Float32List time,  Float32List speed,  Float32List gas,  Float32List brake,  Float32List steer,  Float32List gear,  List<Float32List> pressure,  List<Float32List> tyreTemp)?  $default,) {final _that = this;
switch (_that) {
case _Channels() when $default != null:
return $default(_that.time,_that.speed,_that.gas,_that.brake,_that.steer,_that.gear,_that.pressure,_that.tyreTemp);case _:
  return null;

}
}

}

/// @nodoc


class _Channels implements Channels {
  const _Channels({required this.time, required this.speed, required this.gas, required this.brake, required this.steer, required this.gear, required final  List<Float32List> pressure, required final  List<Float32List> tyreTemp}): _pressure = pressure,_tyreTemp = tyreTemp;
  

/// ms
@override final  Float32List time;
/// km/h
@override final  Float32List speed;
@override final  Float32List gas;
@override final  Float32List brake;
@override final  Float32List steer;
@override final  Float32List gear;
/// psi, FL FR RL RR
 final  List<Float32List> _pressure;
/// psi, FL FR RL RR
@override List<Float32List> get pressure {
  if (_pressure is EqualUnmodifiableListView) return _pressure;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pressure);
}

/// °C, FL FR RL RR
 final  List<Float32List> _tyreTemp;
/// °C, FL FR RL RR
@override List<Float32List> get tyreTemp {
  if (_tyreTemp is EqualUnmodifiableListView) return _tyreTemp;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tyreTemp);
}


/// Create a copy of Channels
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelsCopyWith<_Channels> get copyWith => __$ChannelsCopyWithImpl<_Channels>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Channels&&const DeepCollectionEquality().equals(other.time, time)&&const DeepCollectionEquality().equals(other.speed, speed)&&const DeepCollectionEquality().equals(other.gas, gas)&&const DeepCollectionEquality().equals(other.brake, brake)&&const DeepCollectionEquality().equals(other.steer, steer)&&const DeepCollectionEquality().equals(other.gear, gear)&&const DeepCollectionEquality().equals(other._pressure, _pressure)&&const DeepCollectionEquality().equals(other._tyreTemp, _tyreTemp));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(time),const DeepCollectionEquality().hash(speed),const DeepCollectionEquality().hash(gas),const DeepCollectionEquality().hash(brake),const DeepCollectionEquality().hash(steer),const DeepCollectionEquality().hash(gear),const DeepCollectionEquality().hash(_pressure),const DeepCollectionEquality().hash(_tyreTemp));

@override
String toString() {
  return 'Channels(time: $time, speed: $speed, gas: $gas, brake: $brake, steer: $steer, gear: $gear, pressure: $pressure, tyreTemp: $tyreTemp)';
}


}

/// @nodoc
abstract mixin class _$ChannelsCopyWith<$Res> implements $ChannelsCopyWith<$Res> {
  factory _$ChannelsCopyWith(_Channels value, $Res Function(_Channels) _then) = __$ChannelsCopyWithImpl;
@override @useResult
$Res call({
 Float32List time, Float32List speed, Float32List gas, Float32List brake, Float32List steer, Float32List gear, List<Float32List> pressure, List<Float32List> tyreTemp
});




}
/// @nodoc
class __$ChannelsCopyWithImpl<$Res>
    implements _$ChannelsCopyWith<$Res> {
  __$ChannelsCopyWithImpl(this._self, this._then);

  final _Channels _self;
  final $Res Function(_Channels) _then;

/// Create a copy of Channels
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? time = null,Object? speed = null,Object? gas = null,Object? brake = null,Object? steer = null,Object? gear = null,Object? pressure = null,Object? tyreTemp = null,}) {
  return _then(_Channels(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as Float32List,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as Float32List,gas: null == gas ? _self.gas : gas // ignore: cast_nullable_to_non_nullable
as Float32List,brake: null == brake ? _self.brake : brake // ignore: cast_nullable_to_non_nullable
as Float32List,steer: null == steer ? _self.steer : steer // ignore: cast_nullable_to_non_nullable
as Float32List,gear: null == gear ? _self.gear : gear // ignore: cast_nullable_to_non_nullable
as Float32List,pressure: null == pressure ? _self._pressure : pressure // ignore: cast_nullable_to_non_nullable
as List<Float32List>,tyreTemp: null == tyreTemp ? _self._tyreTemp : tyreTemp // ignore: cast_nullable_to_non_nullable
as List<Float32List>,
  ));
}


}

/// @nodoc
mixin _$SegmentMetrics {

 Duration get time; double get entrySpeed; double get exitSpeed; double get minSpeed; double get minSpeedPos; double? get brakeStartPos; double get brakePeak; double? get brakeReleasePos; double? get fullThrottlePos;
/// Create a copy of SegmentMetrics
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SegmentMetricsCopyWith<SegmentMetrics> get copyWith => _$SegmentMetricsCopyWithImpl<SegmentMetrics>(this as SegmentMetrics, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SegmentMetrics&&(identical(other.time, time) || other.time == time)&&(identical(other.entrySpeed, entrySpeed) || other.entrySpeed == entrySpeed)&&(identical(other.exitSpeed, exitSpeed) || other.exitSpeed == exitSpeed)&&(identical(other.minSpeed, minSpeed) || other.minSpeed == minSpeed)&&(identical(other.minSpeedPos, minSpeedPos) || other.minSpeedPos == minSpeedPos)&&(identical(other.brakeStartPos, brakeStartPos) || other.brakeStartPos == brakeStartPos)&&(identical(other.brakePeak, brakePeak) || other.brakePeak == brakePeak)&&(identical(other.brakeReleasePos, brakeReleasePos) || other.brakeReleasePos == brakeReleasePos)&&(identical(other.fullThrottlePos, fullThrottlePos) || other.fullThrottlePos == fullThrottlePos));
}


@override
int get hashCode => Object.hash(runtimeType,time,entrySpeed,exitSpeed,minSpeed,minSpeedPos,brakeStartPos,brakePeak,brakeReleasePos,fullThrottlePos);

@override
String toString() {
  return 'SegmentMetrics(time: $time, entrySpeed: $entrySpeed, exitSpeed: $exitSpeed, minSpeed: $minSpeed, minSpeedPos: $minSpeedPos, brakeStartPos: $brakeStartPos, brakePeak: $brakePeak, brakeReleasePos: $brakeReleasePos, fullThrottlePos: $fullThrottlePos)';
}


}

/// @nodoc
abstract mixin class $SegmentMetricsCopyWith<$Res>  {
  factory $SegmentMetricsCopyWith(SegmentMetrics value, $Res Function(SegmentMetrics) _then) = _$SegmentMetricsCopyWithImpl;
@useResult
$Res call({
 Duration time, double entrySpeed, double exitSpeed, double minSpeed, double minSpeedPos, double? brakeStartPos, double brakePeak, double? brakeReleasePos, double? fullThrottlePos
});




}
/// @nodoc
class _$SegmentMetricsCopyWithImpl<$Res>
    implements $SegmentMetricsCopyWith<$Res> {
  _$SegmentMetricsCopyWithImpl(this._self, this._then);

  final SegmentMetrics _self;
  final $Res Function(SegmentMetrics) _then;

/// Create a copy of SegmentMetrics
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? time = null,Object? entrySpeed = null,Object? exitSpeed = null,Object? minSpeed = null,Object? minSpeedPos = null,Object? brakeStartPos = freezed,Object? brakePeak = null,Object? brakeReleasePos = freezed,Object? fullThrottlePos = freezed,}) {
  return _then(_self.copyWith(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as Duration,entrySpeed: null == entrySpeed ? _self.entrySpeed : entrySpeed // ignore: cast_nullable_to_non_nullable
as double,exitSpeed: null == exitSpeed ? _self.exitSpeed : exitSpeed // ignore: cast_nullable_to_non_nullable
as double,minSpeed: null == minSpeed ? _self.minSpeed : minSpeed // ignore: cast_nullable_to_non_nullable
as double,minSpeedPos: null == minSpeedPos ? _self.minSpeedPos : minSpeedPos // ignore: cast_nullable_to_non_nullable
as double,brakeStartPos: freezed == brakeStartPos ? _self.brakeStartPos : brakeStartPos // ignore: cast_nullable_to_non_nullable
as double?,brakePeak: null == brakePeak ? _self.brakePeak : brakePeak // ignore: cast_nullable_to_non_nullable
as double,brakeReleasePos: freezed == brakeReleasePos ? _self.brakeReleasePos : brakeReleasePos // ignore: cast_nullable_to_non_nullable
as double?,fullThrottlePos: freezed == fullThrottlePos ? _self.fullThrottlePos : fullThrottlePos // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [SegmentMetrics].
extension SegmentMetricsPatterns on SegmentMetrics {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SegmentMetrics value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SegmentMetrics() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SegmentMetrics value)  $default,){
final _that = this;
switch (_that) {
case _SegmentMetrics():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SegmentMetrics value)?  $default,){
final _that = this;
switch (_that) {
case _SegmentMetrics() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Duration time,  double entrySpeed,  double exitSpeed,  double minSpeed,  double minSpeedPos,  double? brakeStartPos,  double brakePeak,  double? brakeReleasePos,  double? fullThrottlePos)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SegmentMetrics() when $default != null:
return $default(_that.time,_that.entrySpeed,_that.exitSpeed,_that.minSpeed,_that.minSpeedPos,_that.brakeStartPos,_that.brakePeak,_that.brakeReleasePos,_that.fullThrottlePos);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Duration time,  double entrySpeed,  double exitSpeed,  double minSpeed,  double minSpeedPos,  double? brakeStartPos,  double brakePeak,  double? brakeReleasePos,  double? fullThrottlePos)  $default,) {final _that = this;
switch (_that) {
case _SegmentMetrics():
return $default(_that.time,_that.entrySpeed,_that.exitSpeed,_that.minSpeed,_that.minSpeedPos,_that.brakeStartPos,_that.brakePeak,_that.brakeReleasePos,_that.fullThrottlePos);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Duration time,  double entrySpeed,  double exitSpeed,  double minSpeed,  double minSpeedPos,  double? brakeStartPos,  double brakePeak,  double? brakeReleasePos,  double? fullThrottlePos)?  $default,) {final _that = this;
switch (_that) {
case _SegmentMetrics() when $default != null:
return $default(_that.time,_that.entrySpeed,_that.exitSpeed,_that.minSpeed,_that.minSpeedPos,_that.brakeStartPos,_that.brakePeak,_that.brakeReleasePos,_that.fullThrottlePos);case _:
  return null;

}
}

}

/// @nodoc


class _SegmentMetrics implements SegmentMetrics {
  const _SegmentMetrics({required this.time, required this.entrySpeed, required this.exitSpeed, required this.minSpeed, required this.minSpeedPos, this.brakeStartPos, required this.brakePeak, this.brakeReleasePos, this.fullThrottlePos});
  

@override final  Duration time;
@override final  double entrySpeed;
@override final  double exitSpeed;
@override final  double minSpeed;
@override final  double minSpeedPos;
@override final  double? brakeStartPos;
@override final  double brakePeak;
@override final  double? brakeReleasePos;
@override final  double? fullThrottlePos;

/// Create a copy of SegmentMetrics
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SegmentMetricsCopyWith<_SegmentMetrics> get copyWith => __$SegmentMetricsCopyWithImpl<_SegmentMetrics>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SegmentMetrics&&(identical(other.time, time) || other.time == time)&&(identical(other.entrySpeed, entrySpeed) || other.entrySpeed == entrySpeed)&&(identical(other.exitSpeed, exitSpeed) || other.exitSpeed == exitSpeed)&&(identical(other.minSpeed, minSpeed) || other.minSpeed == minSpeed)&&(identical(other.minSpeedPos, minSpeedPos) || other.minSpeedPos == minSpeedPos)&&(identical(other.brakeStartPos, brakeStartPos) || other.brakeStartPos == brakeStartPos)&&(identical(other.brakePeak, brakePeak) || other.brakePeak == brakePeak)&&(identical(other.brakeReleasePos, brakeReleasePos) || other.brakeReleasePos == brakeReleasePos)&&(identical(other.fullThrottlePos, fullThrottlePos) || other.fullThrottlePos == fullThrottlePos));
}


@override
int get hashCode => Object.hash(runtimeType,time,entrySpeed,exitSpeed,minSpeed,minSpeedPos,brakeStartPos,brakePeak,brakeReleasePos,fullThrottlePos);

@override
String toString() {
  return 'SegmentMetrics(time: $time, entrySpeed: $entrySpeed, exitSpeed: $exitSpeed, minSpeed: $minSpeed, minSpeedPos: $minSpeedPos, brakeStartPos: $brakeStartPos, brakePeak: $brakePeak, brakeReleasePos: $brakeReleasePos, fullThrottlePos: $fullThrottlePos)';
}


}

/// @nodoc
abstract mixin class _$SegmentMetricsCopyWith<$Res> implements $SegmentMetricsCopyWith<$Res> {
  factory _$SegmentMetricsCopyWith(_SegmentMetrics value, $Res Function(_SegmentMetrics) _then) = __$SegmentMetricsCopyWithImpl;
@override @useResult
$Res call({
 Duration time, double entrySpeed, double exitSpeed, double minSpeed, double minSpeedPos, double? brakeStartPos, double brakePeak, double? brakeReleasePos, double? fullThrottlePos
});




}
/// @nodoc
class __$SegmentMetricsCopyWithImpl<$Res>
    implements _$SegmentMetricsCopyWith<$Res> {
  __$SegmentMetricsCopyWithImpl(this._self, this._then);

  final _SegmentMetrics _self;
  final $Res Function(_SegmentMetrics) _then;

/// Create a copy of SegmentMetrics
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? time = null,Object? entrySpeed = null,Object? exitSpeed = null,Object? minSpeed = null,Object? minSpeedPos = null,Object? brakeStartPos = freezed,Object? brakePeak = null,Object? brakeReleasePos = freezed,Object? fullThrottlePos = freezed,}) {
  return _then(_SegmentMetrics(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as Duration,entrySpeed: null == entrySpeed ? _self.entrySpeed : entrySpeed // ignore: cast_nullable_to_non_nullable
as double,exitSpeed: null == exitSpeed ? _self.exitSpeed : exitSpeed // ignore: cast_nullable_to_non_nullable
as double,minSpeed: null == minSpeed ? _self.minSpeed : minSpeed // ignore: cast_nullable_to_non_nullable
as double,minSpeedPos: null == minSpeedPos ? _self.minSpeedPos : minSpeedPos // ignore: cast_nullable_to_non_nullable
as double,brakeStartPos: freezed == brakeStartPos ? _self.brakeStartPos : brakeStartPos // ignore: cast_nullable_to_non_nullable
as double?,brakePeak: null == brakePeak ? _self.brakePeak : brakePeak // ignore: cast_nullable_to_non_nullable
as double,brakeReleasePos: freezed == brakeReleasePos ? _self.brakeReleasePos : brakeReleasePos // ignore: cast_nullable_to_non_nullable
as double?,fullThrottlePos: freezed == fullThrottlePos ? _self.fullThrottlePos : fullThrottlePos // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

/// @nodoc
mixin _$SegmentResult {

 int get index; String get name; bool get isCorner; double get start;/// Smaller than [start] across the finish line.
 double get end;/// Positive = time lost.
 Duration get delta; SegmentMetrics get lap; SegmentMetrics get reference;
/// Create a copy of SegmentResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SegmentResultCopyWith<SegmentResult> get copyWith => _$SegmentResultCopyWithImpl<SegmentResult>(this as SegmentResult, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SegmentResult&&(identical(other.index, index) || other.index == index)&&(identical(other.name, name) || other.name == name)&&(identical(other.isCorner, isCorner) || other.isCorner == isCorner)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.delta, delta) || other.delta == delta)&&(identical(other.lap, lap) || other.lap == lap)&&(identical(other.reference, reference) || other.reference == reference));
}


@override
int get hashCode => Object.hash(runtimeType,index,name,isCorner,start,end,delta,lap,reference);

@override
String toString() {
  return 'SegmentResult(index: $index, name: $name, isCorner: $isCorner, start: $start, end: $end, delta: $delta, lap: $lap, reference: $reference)';
}


}

/// @nodoc
abstract mixin class $SegmentResultCopyWith<$Res>  {
  factory $SegmentResultCopyWith(SegmentResult value, $Res Function(SegmentResult) _then) = _$SegmentResultCopyWithImpl;
@useResult
$Res call({
 int index, String name, bool isCorner, double start, double end, Duration delta, SegmentMetrics lap, SegmentMetrics reference
});


$SegmentMetricsCopyWith<$Res> get lap;$SegmentMetricsCopyWith<$Res> get reference;

}
/// @nodoc
class _$SegmentResultCopyWithImpl<$Res>
    implements $SegmentResultCopyWith<$Res> {
  _$SegmentResultCopyWithImpl(this._self, this._then);

  final SegmentResult _self;
  final $Res Function(SegmentResult) _then;

/// Create a copy of SegmentResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = null,Object? name = null,Object? isCorner = null,Object? start = null,Object? end = null,Object? delta = null,Object? lap = null,Object? reference = null,}) {
  return _then(_self.copyWith(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isCorner: null == isCorner ? _self.isCorner : isCorner // ignore: cast_nullable_to_non_nullable
as bool,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double,delta: null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as Duration,lap: null == lap ? _self.lap : lap // ignore: cast_nullable_to_non_nullable
as SegmentMetrics,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as SegmentMetrics,
  ));
}
/// Create a copy of SegmentResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SegmentMetricsCopyWith<$Res> get lap {
  
  return $SegmentMetricsCopyWith<$Res>(_self.lap, (value) {
    return _then(_self.copyWith(lap: value));
  });
}/// Create a copy of SegmentResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SegmentMetricsCopyWith<$Res> get reference {
  
  return $SegmentMetricsCopyWith<$Res>(_self.reference, (value) {
    return _then(_self.copyWith(reference: value));
  });
}
}


/// Adds pattern-matching-related methods to [SegmentResult].
extension SegmentResultPatterns on SegmentResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SegmentResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SegmentResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SegmentResult value)  $default,){
final _that = this;
switch (_that) {
case _SegmentResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SegmentResult value)?  $default,){
final _that = this;
switch (_that) {
case _SegmentResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int index,  String name,  bool isCorner,  double start,  double end,  Duration delta,  SegmentMetrics lap,  SegmentMetrics reference)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SegmentResult() when $default != null:
return $default(_that.index,_that.name,_that.isCorner,_that.start,_that.end,_that.delta,_that.lap,_that.reference);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int index,  String name,  bool isCorner,  double start,  double end,  Duration delta,  SegmentMetrics lap,  SegmentMetrics reference)  $default,) {final _that = this;
switch (_that) {
case _SegmentResult():
return $default(_that.index,_that.name,_that.isCorner,_that.start,_that.end,_that.delta,_that.lap,_that.reference);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int index,  String name,  bool isCorner,  double start,  double end,  Duration delta,  SegmentMetrics lap,  SegmentMetrics reference)?  $default,) {final _that = this;
switch (_that) {
case _SegmentResult() when $default != null:
return $default(_that.index,_that.name,_that.isCorner,_that.start,_that.end,_that.delta,_that.lap,_that.reference);case _:
  return null;

}
}

}

/// @nodoc


class _SegmentResult extends SegmentResult {
  const _SegmentResult({required this.index, required this.name, required this.isCorner, required this.start, required this.end, required this.delta, required this.lap, required this.reference}): super._();
  

@override final  int index;
@override final  String name;
@override final  bool isCorner;
@override final  double start;
/// Smaller than [start] across the finish line.
@override final  double end;
/// Positive = time lost.
@override final  Duration delta;
@override final  SegmentMetrics lap;
@override final  SegmentMetrics reference;

/// Create a copy of SegmentResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SegmentResultCopyWith<_SegmentResult> get copyWith => __$SegmentResultCopyWithImpl<_SegmentResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SegmentResult&&(identical(other.index, index) || other.index == index)&&(identical(other.name, name) || other.name == name)&&(identical(other.isCorner, isCorner) || other.isCorner == isCorner)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.delta, delta) || other.delta == delta)&&(identical(other.lap, lap) || other.lap == lap)&&(identical(other.reference, reference) || other.reference == reference));
}


@override
int get hashCode => Object.hash(runtimeType,index,name,isCorner,start,end,delta,lap,reference);

@override
String toString() {
  return 'SegmentResult(index: $index, name: $name, isCorner: $isCorner, start: $start, end: $end, delta: $delta, lap: $lap, reference: $reference)';
}


}

/// @nodoc
abstract mixin class _$SegmentResultCopyWith<$Res> implements $SegmentResultCopyWith<$Res> {
  factory _$SegmentResultCopyWith(_SegmentResult value, $Res Function(_SegmentResult) _then) = __$SegmentResultCopyWithImpl;
@override @useResult
$Res call({
 int index, String name, bool isCorner, double start, double end, Duration delta, SegmentMetrics lap, SegmentMetrics reference
});


@override $SegmentMetricsCopyWith<$Res> get lap;@override $SegmentMetricsCopyWith<$Res> get reference;

}
/// @nodoc
class __$SegmentResultCopyWithImpl<$Res>
    implements _$SegmentResultCopyWith<$Res> {
  __$SegmentResultCopyWithImpl(this._self, this._then);

  final _SegmentResult _self;
  final $Res Function(_SegmentResult) _then;

/// Create a copy of SegmentResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = null,Object? name = null,Object? isCorner = null,Object? start = null,Object? end = null,Object? delta = null,Object? lap = null,Object? reference = null,}) {
  return _then(_SegmentResult(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isCorner: null == isCorner ? _self.isCorner : isCorner // ignore: cast_nullable_to_non_nullable
as bool,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double,delta: null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as Duration,lap: null == lap ? _self.lap : lap // ignore: cast_nullable_to_non_nullable
as SegmentMetrics,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as SegmentMetrics,
  ));
}

/// Create a copy of SegmentResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SegmentMetricsCopyWith<$Res> get lap {
  
  return $SegmentMetricsCopyWith<$Res>(_self.lap, (value) {
    return _then(_self.copyWith(lap: value));
  });
}/// Create a copy of SegmentResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SegmentMetricsCopyWith<$Res> get reference {
  
  return $SegmentMetricsCopyWith<$Res>(_self.reference, (value) {
    return _then(_self.copyWith(reference: value));
  });
}
}

/// @nodoc
mixin _$TyreStats {

 String get wheel; double get pressureMin; double get pressureAvg; double get pressureMax;/// 0..1
 double get inWindow; bool get low; bool get high; double get tempAvg; double get tempMax;
/// Create a copy of TyreStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TyreStatsCopyWith<TyreStats> get copyWith => _$TyreStatsCopyWithImpl<TyreStats>(this as TyreStats, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TyreStats&&(identical(other.wheel, wheel) || other.wheel == wheel)&&(identical(other.pressureMin, pressureMin) || other.pressureMin == pressureMin)&&(identical(other.pressureAvg, pressureAvg) || other.pressureAvg == pressureAvg)&&(identical(other.pressureMax, pressureMax) || other.pressureMax == pressureMax)&&(identical(other.inWindow, inWindow) || other.inWindow == inWindow)&&(identical(other.low, low) || other.low == low)&&(identical(other.high, high) || other.high == high)&&(identical(other.tempAvg, tempAvg) || other.tempAvg == tempAvg)&&(identical(other.tempMax, tempMax) || other.tempMax == tempMax));
}


@override
int get hashCode => Object.hash(runtimeType,wheel,pressureMin,pressureAvg,pressureMax,inWindow,low,high,tempAvg,tempMax);

@override
String toString() {
  return 'TyreStats(wheel: $wheel, pressureMin: $pressureMin, pressureAvg: $pressureAvg, pressureMax: $pressureMax, inWindow: $inWindow, low: $low, high: $high, tempAvg: $tempAvg, tempMax: $tempMax)';
}


}

/// @nodoc
abstract mixin class $TyreStatsCopyWith<$Res>  {
  factory $TyreStatsCopyWith(TyreStats value, $Res Function(TyreStats) _then) = _$TyreStatsCopyWithImpl;
@useResult
$Res call({
 String wheel, double pressureMin, double pressureAvg, double pressureMax, double inWindow, bool low, bool high, double tempAvg, double tempMax
});




}
/// @nodoc
class _$TyreStatsCopyWithImpl<$Res>
    implements $TyreStatsCopyWith<$Res> {
  _$TyreStatsCopyWithImpl(this._self, this._then);

  final TyreStats _self;
  final $Res Function(TyreStats) _then;

/// Create a copy of TyreStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wheel = null,Object? pressureMin = null,Object? pressureAvg = null,Object? pressureMax = null,Object? inWindow = null,Object? low = null,Object? high = null,Object? tempAvg = null,Object? tempMax = null,}) {
  return _then(_self.copyWith(
wheel: null == wheel ? _self.wheel : wheel // ignore: cast_nullable_to_non_nullable
as String,pressureMin: null == pressureMin ? _self.pressureMin : pressureMin // ignore: cast_nullable_to_non_nullable
as double,pressureAvg: null == pressureAvg ? _self.pressureAvg : pressureAvg // ignore: cast_nullable_to_non_nullable
as double,pressureMax: null == pressureMax ? _self.pressureMax : pressureMax // ignore: cast_nullable_to_non_nullable
as double,inWindow: null == inWindow ? _self.inWindow : inWindow // ignore: cast_nullable_to_non_nullable
as double,low: null == low ? _self.low : low // ignore: cast_nullable_to_non_nullable
as bool,high: null == high ? _self.high : high // ignore: cast_nullable_to_non_nullable
as bool,tempAvg: null == tempAvg ? _self.tempAvg : tempAvg // ignore: cast_nullable_to_non_nullable
as double,tempMax: null == tempMax ? _self.tempMax : tempMax // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [TyreStats].
extension TyreStatsPatterns on TyreStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TyreStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TyreStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TyreStats value)  $default,){
final _that = this;
switch (_that) {
case _TyreStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TyreStats value)?  $default,){
final _that = this;
switch (_that) {
case _TyreStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String wheel,  double pressureMin,  double pressureAvg,  double pressureMax,  double inWindow,  bool low,  bool high,  double tempAvg,  double tempMax)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TyreStats() when $default != null:
return $default(_that.wheel,_that.pressureMin,_that.pressureAvg,_that.pressureMax,_that.inWindow,_that.low,_that.high,_that.tempAvg,_that.tempMax);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String wheel,  double pressureMin,  double pressureAvg,  double pressureMax,  double inWindow,  bool low,  bool high,  double tempAvg,  double tempMax)  $default,) {final _that = this;
switch (_that) {
case _TyreStats():
return $default(_that.wheel,_that.pressureMin,_that.pressureAvg,_that.pressureMax,_that.inWindow,_that.low,_that.high,_that.tempAvg,_that.tempMax);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String wheel,  double pressureMin,  double pressureAvg,  double pressureMax,  double inWindow,  bool low,  bool high,  double tempAvg,  double tempMax)?  $default,) {final _that = this;
switch (_that) {
case _TyreStats() when $default != null:
return $default(_that.wheel,_that.pressureMin,_that.pressureAvg,_that.pressureMax,_that.inWindow,_that.low,_that.high,_that.tempAvg,_that.tempMax);case _:
  return null;

}
}

}

/// @nodoc


class _TyreStats implements TyreStats {
  const _TyreStats({required this.wheel, required this.pressureMin, required this.pressureAvg, required this.pressureMax, required this.inWindow, required this.low, required this.high, required this.tempAvg, required this.tempMax});
  

@override final  String wheel;
@override final  double pressureMin;
@override final  double pressureAvg;
@override final  double pressureMax;
/// 0..1
@override final  double inWindow;
@override final  bool low;
@override final  bool high;
@override final  double tempAvg;
@override final  double tempMax;

/// Create a copy of TyreStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TyreStatsCopyWith<_TyreStats> get copyWith => __$TyreStatsCopyWithImpl<_TyreStats>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TyreStats&&(identical(other.wheel, wheel) || other.wheel == wheel)&&(identical(other.pressureMin, pressureMin) || other.pressureMin == pressureMin)&&(identical(other.pressureAvg, pressureAvg) || other.pressureAvg == pressureAvg)&&(identical(other.pressureMax, pressureMax) || other.pressureMax == pressureMax)&&(identical(other.inWindow, inWindow) || other.inWindow == inWindow)&&(identical(other.low, low) || other.low == low)&&(identical(other.high, high) || other.high == high)&&(identical(other.tempAvg, tempAvg) || other.tempAvg == tempAvg)&&(identical(other.tempMax, tempMax) || other.tempMax == tempMax));
}


@override
int get hashCode => Object.hash(runtimeType,wheel,pressureMin,pressureAvg,pressureMax,inWindow,low,high,tempAvg,tempMax);

@override
String toString() {
  return 'TyreStats(wheel: $wheel, pressureMin: $pressureMin, pressureAvg: $pressureAvg, pressureMax: $pressureMax, inWindow: $inWindow, low: $low, high: $high, tempAvg: $tempAvg, tempMax: $tempMax)';
}


}

/// @nodoc
abstract mixin class _$TyreStatsCopyWith<$Res> implements $TyreStatsCopyWith<$Res> {
  factory _$TyreStatsCopyWith(_TyreStats value, $Res Function(_TyreStats) _then) = __$TyreStatsCopyWithImpl;
@override @useResult
$Res call({
 String wheel, double pressureMin, double pressureAvg, double pressureMax, double inWindow, bool low, bool high, double tempAvg, double tempMax
});




}
/// @nodoc
class __$TyreStatsCopyWithImpl<$Res>
    implements _$TyreStatsCopyWith<$Res> {
  __$TyreStatsCopyWithImpl(this._self, this._then);

  final _TyreStats _self;
  final $Res Function(_TyreStats) _then;

/// Create a copy of TyreStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wheel = null,Object? pressureMin = null,Object? pressureAvg = null,Object? pressureMax = null,Object? inWindow = null,Object? low = null,Object? high = null,Object? tempAvg = null,Object? tempMax = null,}) {
  return _then(_TyreStats(
wheel: null == wheel ? _self.wheel : wheel // ignore: cast_nullable_to_non_nullable
as String,pressureMin: null == pressureMin ? _self.pressureMin : pressureMin // ignore: cast_nullable_to_non_nullable
as double,pressureAvg: null == pressureAvg ? _self.pressureAvg : pressureAvg // ignore: cast_nullable_to_non_nullable
as double,pressureMax: null == pressureMax ? _self.pressureMax : pressureMax // ignore: cast_nullable_to_non_nullable
as double,inWindow: null == inWindow ? _self.inWindow : inWindow // ignore: cast_nullable_to_non_nullable
as double,low: null == low ? _self.low : low // ignore: cast_nullable_to_non_nullable
as bool,high: null == high ? _self.high : high // ignore: cast_nullable_to_non_nullable
as bool,tempAvg: null == tempAvg ? _self.tempAvg : tempAvg // ignore: cast_nullable_to_non_nullable
as double,tempMax: null == tempMax ? _self.tempMax : tempMax // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$LapAnalysis {

 Lap get lap; Lap get reference; String get trackName; bool get cornersProvisional; Float32List get pos;/// lap − reference, ms
 Float32List get delta; Channels get lapChannels; Channels get referenceChannels; Float32List get mapX; Float32List get mapZ;/// Both cars over the lap, for the close-up.
 CarTrace get lapTrace; CarTrace get referenceTrace;/// From the ACC installation; null when not available.
 TrackEdges? get edges; List<SegmentResult> get segments; List<TyreStats> get tyres; List<TyreStats> get referenceTyres; double get pressureLow; double get pressureHigh; double get trackLength;
/// Create a copy of LapAnalysis
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LapAnalysisCopyWith<LapAnalysis> get copyWith => _$LapAnalysisCopyWithImpl<LapAnalysis>(this as LapAnalysis, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LapAnalysis&&(identical(other.lap, lap) || other.lap == lap)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.trackName, trackName) || other.trackName == trackName)&&(identical(other.cornersProvisional, cornersProvisional) || other.cornersProvisional == cornersProvisional)&&const DeepCollectionEquality().equals(other.pos, pos)&&const DeepCollectionEquality().equals(other.delta, delta)&&(identical(other.lapChannels, lapChannels) || other.lapChannels == lapChannels)&&(identical(other.referenceChannels, referenceChannels) || other.referenceChannels == referenceChannels)&&const DeepCollectionEquality().equals(other.mapX, mapX)&&const DeepCollectionEquality().equals(other.mapZ, mapZ)&&(identical(other.lapTrace, lapTrace) || other.lapTrace == lapTrace)&&(identical(other.referenceTrace, referenceTrace) || other.referenceTrace == referenceTrace)&&(identical(other.edges, edges) || other.edges == edges)&&const DeepCollectionEquality().equals(other.segments, segments)&&const DeepCollectionEquality().equals(other.tyres, tyres)&&const DeepCollectionEquality().equals(other.referenceTyres, referenceTyres)&&(identical(other.pressureLow, pressureLow) || other.pressureLow == pressureLow)&&(identical(other.pressureHigh, pressureHigh) || other.pressureHigh == pressureHigh)&&(identical(other.trackLength, trackLength) || other.trackLength == trackLength));
}


@override
int get hashCode => Object.hashAll([runtimeType,lap,reference,trackName,cornersProvisional,const DeepCollectionEquality().hash(pos),const DeepCollectionEquality().hash(delta),lapChannels,referenceChannels,const DeepCollectionEquality().hash(mapX),const DeepCollectionEquality().hash(mapZ),lapTrace,referenceTrace,edges,const DeepCollectionEquality().hash(segments),const DeepCollectionEquality().hash(tyres),const DeepCollectionEquality().hash(referenceTyres),pressureLow,pressureHigh,trackLength]);

@override
String toString() {
  return 'LapAnalysis(lap: $lap, reference: $reference, trackName: $trackName, cornersProvisional: $cornersProvisional, pos: $pos, delta: $delta, lapChannels: $lapChannels, referenceChannels: $referenceChannels, mapX: $mapX, mapZ: $mapZ, lapTrace: $lapTrace, referenceTrace: $referenceTrace, edges: $edges, segments: $segments, tyres: $tyres, referenceTyres: $referenceTyres, pressureLow: $pressureLow, pressureHigh: $pressureHigh, trackLength: $trackLength)';
}


}

/// @nodoc
abstract mixin class $LapAnalysisCopyWith<$Res>  {
  factory $LapAnalysisCopyWith(LapAnalysis value, $Res Function(LapAnalysis) _then) = _$LapAnalysisCopyWithImpl;
@useResult
$Res call({
 Lap lap, Lap reference, String trackName, bool cornersProvisional, Float32List pos, Float32List delta, Channels lapChannels, Channels referenceChannels, Float32List mapX, Float32List mapZ, CarTrace lapTrace, CarTrace referenceTrace, TrackEdges? edges, List<SegmentResult> segments, List<TyreStats> tyres, List<TyreStats> referenceTyres, double pressureLow, double pressureHigh, double trackLength
});


$LapCopyWith<$Res> get lap;$LapCopyWith<$Res> get reference;$ChannelsCopyWith<$Res> get lapChannels;$ChannelsCopyWith<$Res> get referenceChannels;$CarTraceCopyWith<$Res> get lapTrace;$CarTraceCopyWith<$Res> get referenceTrace;$TrackEdgesCopyWith<$Res>? get edges;

}
/// @nodoc
class _$LapAnalysisCopyWithImpl<$Res>
    implements $LapAnalysisCopyWith<$Res> {
  _$LapAnalysisCopyWithImpl(this._self, this._then);

  final LapAnalysis _self;
  final $Res Function(LapAnalysis) _then;

/// Create a copy of LapAnalysis
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lap = null,Object? reference = null,Object? trackName = null,Object? cornersProvisional = null,Object? pos = null,Object? delta = null,Object? lapChannels = null,Object? referenceChannels = null,Object? mapX = null,Object? mapZ = null,Object? lapTrace = null,Object? referenceTrace = null,Object? edges = freezed,Object? segments = null,Object? tyres = null,Object? referenceTyres = null,Object? pressureLow = null,Object? pressureHigh = null,Object? trackLength = null,}) {
  return _then(_self.copyWith(
lap: null == lap ? _self.lap : lap // ignore: cast_nullable_to_non_nullable
as Lap,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as Lap,trackName: null == trackName ? _self.trackName : trackName // ignore: cast_nullable_to_non_nullable
as String,cornersProvisional: null == cornersProvisional ? _self.cornersProvisional : cornersProvisional // ignore: cast_nullable_to_non_nullable
as bool,pos: null == pos ? _self.pos : pos // ignore: cast_nullable_to_non_nullable
as Float32List,delta: null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as Float32List,lapChannels: null == lapChannels ? _self.lapChannels : lapChannels // ignore: cast_nullable_to_non_nullable
as Channels,referenceChannels: null == referenceChannels ? _self.referenceChannels : referenceChannels // ignore: cast_nullable_to_non_nullable
as Channels,mapX: null == mapX ? _self.mapX : mapX // ignore: cast_nullable_to_non_nullable
as Float32List,mapZ: null == mapZ ? _self.mapZ : mapZ // ignore: cast_nullable_to_non_nullable
as Float32List,lapTrace: null == lapTrace ? _self.lapTrace : lapTrace // ignore: cast_nullable_to_non_nullable
as CarTrace,referenceTrace: null == referenceTrace ? _self.referenceTrace : referenceTrace // ignore: cast_nullable_to_non_nullable
as CarTrace,edges: freezed == edges ? _self.edges : edges // ignore: cast_nullable_to_non_nullable
as TrackEdges?,segments: null == segments ? _self.segments : segments // ignore: cast_nullable_to_non_nullable
as List<SegmentResult>,tyres: null == tyres ? _self.tyres : tyres // ignore: cast_nullable_to_non_nullable
as List<TyreStats>,referenceTyres: null == referenceTyres ? _self.referenceTyres : referenceTyres // ignore: cast_nullable_to_non_nullable
as List<TyreStats>,pressureLow: null == pressureLow ? _self.pressureLow : pressureLow // ignore: cast_nullable_to_non_nullable
as double,pressureHigh: null == pressureHigh ? _self.pressureHigh : pressureHigh // ignore: cast_nullable_to_non_nullable
as double,trackLength: null == trackLength ? _self.trackLength : trackLength // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
/// Create a copy of LapAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LapCopyWith<$Res> get lap {
  
  return $LapCopyWith<$Res>(_self.lap, (value) {
    return _then(_self.copyWith(lap: value));
  });
}/// Create a copy of LapAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LapCopyWith<$Res> get reference {
  
  return $LapCopyWith<$Res>(_self.reference, (value) {
    return _then(_self.copyWith(reference: value));
  });
}/// Create a copy of LapAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelsCopyWith<$Res> get lapChannels {
  
  return $ChannelsCopyWith<$Res>(_self.lapChannels, (value) {
    return _then(_self.copyWith(lapChannels: value));
  });
}/// Create a copy of LapAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelsCopyWith<$Res> get referenceChannels {
  
  return $ChannelsCopyWith<$Res>(_self.referenceChannels, (value) {
    return _then(_self.copyWith(referenceChannels: value));
  });
}/// Create a copy of LapAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CarTraceCopyWith<$Res> get lapTrace {
  
  return $CarTraceCopyWith<$Res>(_self.lapTrace, (value) {
    return _then(_self.copyWith(lapTrace: value));
  });
}/// Create a copy of LapAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CarTraceCopyWith<$Res> get referenceTrace {
  
  return $CarTraceCopyWith<$Res>(_self.referenceTrace, (value) {
    return _then(_self.copyWith(referenceTrace: value));
  });
}/// Create a copy of LapAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrackEdgesCopyWith<$Res>? get edges {
    if (_self.edges == null) {
    return null;
  }

  return $TrackEdgesCopyWith<$Res>(_self.edges!, (value) {
    return _then(_self.copyWith(edges: value));
  });
}
}


/// Adds pattern-matching-related methods to [LapAnalysis].
extension LapAnalysisPatterns on LapAnalysis {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LapAnalysis value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LapAnalysis() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LapAnalysis value)  $default,){
final _that = this;
switch (_that) {
case _LapAnalysis():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LapAnalysis value)?  $default,){
final _that = this;
switch (_that) {
case _LapAnalysis() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Lap lap,  Lap reference,  String trackName,  bool cornersProvisional,  Float32List pos,  Float32List delta,  Channels lapChannels,  Channels referenceChannels,  Float32List mapX,  Float32List mapZ,  CarTrace lapTrace,  CarTrace referenceTrace,  TrackEdges? edges,  List<SegmentResult> segments,  List<TyreStats> tyres,  List<TyreStats> referenceTyres,  double pressureLow,  double pressureHigh,  double trackLength)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LapAnalysis() when $default != null:
return $default(_that.lap,_that.reference,_that.trackName,_that.cornersProvisional,_that.pos,_that.delta,_that.lapChannels,_that.referenceChannels,_that.mapX,_that.mapZ,_that.lapTrace,_that.referenceTrace,_that.edges,_that.segments,_that.tyres,_that.referenceTyres,_that.pressureLow,_that.pressureHigh,_that.trackLength);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Lap lap,  Lap reference,  String trackName,  bool cornersProvisional,  Float32List pos,  Float32List delta,  Channels lapChannels,  Channels referenceChannels,  Float32List mapX,  Float32List mapZ,  CarTrace lapTrace,  CarTrace referenceTrace,  TrackEdges? edges,  List<SegmentResult> segments,  List<TyreStats> tyres,  List<TyreStats> referenceTyres,  double pressureLow,  double pressureHigh,  double trackLength)  $default,) {final _that = this;
switch (_that) {
case _LapAnalysis():
return $default(_that.lap,_that.reference,_that.trackName,_that.cornersProvisional,_that.pos,_that.delta,_that.lapChannels,_that.referenceChannels,_that.mapX,_that.mapZ,_that.lapTrace,_that.referenceTrace,_that.edges,_that.segments,_that.tyres,_that.referenceTyres,_that.pressureLow,_that.pressureHigh,_that.trackLength);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Lap lap,  Lap reference,  String trackName,  bool cornersProvisional,  Float32List pos,  Float32List delta,  Channels lapChannels,  Channels referenceChannels,  Float32List mapX,  Float32List mapZ,  CarTrace lapTrace,  CarTrace referenceTrace,  TrackEdges? edges,  List<SegmentResult> segments,  List<TyreStats> tyres,  List<TyreStats> referenceTyres,  double pressureLow,  double pressureHigh,  double trackLength)?  $default,) {final _that = this;
switch (_that) {
case _LapAnalysis() when $default != null:
return $default(_that.lap,_that.reference,_that.trackName,_that.cornersProvisional,_that.pos,_that.delta,_that.lapChannels,_that.referenceChannels,_that.mapX,_that.mapZ,_that.lapTrace,_that.referenceTrace,_that.edges,_that.segments,_that.tyres,_that.referenceTyres,_that.pressureLow,_that.pressureHigh,_that.trackLength);case _:
  return null;

}
}

}

/// @nodoc


class _LapAnalysis extends LapAnalysis {
  const _LapAnalysis({required this.lap, required this.reference, required this.trackName, required this.cornersProvisional, required this.pos, required this.delta, required this.lapChannels, required this.referenceChannels, required this.mapX, required this.mapZ, required this.lapTrace, required this.referenceTrace, this.edges, required final  List<SegmentResult> segments, required final  List<TyreStats> tyres, required final  List<TyreStats> referenceTyres, required this.pressureLow, required this.pressureHigh, required this.trackLength}): _segments = segments,_tyres = tyres,_referenceTyres = referenceTyres,super._();
  

@override final  Lap lap;
@override final  Lap reference;
@override final  String trackName;
@override final  bool cornersProvisional;
@override final  Float32List pos;
/// lap − reference, ms
@override final  Float32List delta;
@override final  Channels lapChannels;
@override final  Channels referenceChannels;
@override final  Float32List mapX;
@override final  Float32List mapZ;
/// Both cars over the lap, for the close-up.
@override final  CarTrace lapTrace;
@override final  CarTrace referenceTrace;
/// From the ACC installation; null when not available.
@override final  TrackEdges? edges;
 final  List<SegmentResult> _segments;
@override List<SegmentResult> get segments {
  if (_segments is EqualUnmodifiableListView) return _segments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_segments);
}

 final  List<TyreStats> _tyres;
@override List<TyreStats> get tyres {
  if (_tyres is EqualUnmodifiableListView) return _tyres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tyres);
}

 final  List<TyreStats> _referenceTyres;
@override List<TyreStats> get referenceTyres {
  if (_referenceTyres is EqualUnmodifiableListView) return _referenceTyres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_referenceTyres);
}

@override final  double pressureLow;
@override final  double pressureHigh;
@override final  double trackLength;

/// Create a copy of LapAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LapAnalysisCopyWith<_LapAnalysis> get copyWith => __$LapAnalysisCopyWithImpl<_LapAnalysis>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LapAnalysis&&(identical(other.lap, lap) || other.lap == lap)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.trackName, trackName) || other.trackName == trackName)&&(identical(other.cornersProvisional, cornersProvisional) || other.cornersProvisional == cornersProvisional)&&const DeepCollectionEquality().equals(other.pos, pos)&&const DeepCollectionEquality().equals(other.delta, delta)&&(identical(other.lapChannels, lapChannels) || other.lapChannels == lapChannels)&&(identical(other.referenceChannels, referenceChannels) || other.referenceChannels == referenceChannels)&&const DeepCollectionEquality().equals(other.mapX, mapX)&&const DeepCollectionEquality().equals(other.mapZ, mapZ)&&(identical(other.lapTrace, lapTrace) || other.lapTrace == lapTrace)&&(identical(other.referenceTrace, referenceTrace) || other.referenceTrace == referenceTrace)&&(identical(other.edges, edges) || other.edges == edges)&&const DeepCollectionEquality().equals(other._segments, _segments)&&const DeepCollectionEquality().equals(other._tyres, _tyres)&&const DeepCollectionEquality().equals(other._referenceTyres, _referenceTyres)&&(identical(other.pressureLow, pressureLow) || other.pressureLow == pressureLow)&&(identical(other.pressureHigh, pressureHigh) || other.pressureHigh == pressureHigh)&&(identical(other.trackLength, trackLength) || other.trackLength == trackLength));
}


@override
int get hashCode => Object.hashAll([runtimeType,lap,reference,trackName,cornersProvisional,const DeepCollectionEquality().hash(pos),const DeepCollectionEquality().hash(delta),lapChannels,referenceChannels,const DeepCollectionEquality().hash(mapX),const DeepCollectionEquality().hash(mapZ),lapTrace,referenceTrace,edges,const DeepCollectionEquality().hash(_segments),const DeepCollectionEquality().hash(_tyres),const DeepCollectionEquality().hash(_referenceTyres),pressureLow,pressureHigh,trackLength]);

@override
String toString() {
  return 'LapAnalysis(lap: $lap, reference: $reference, trackName: $trackName, cornersProvisional: $cornersProvisional, pos: $pos, delta: $delta, lapChannels: $lapChannels, referenceChannels: $referenceChannels, mapX: $mapX, mapZ: $mapZ, lapTrace: $lapTrace, referenceTrace: $referenceTrace, edges: $edges, segments: $segments, tyres: $tyres, referenceTyres: $referenceTyres, pressureLow: $pressureLow, pressureHigh: $pressureHigh, trackLength: $trackLength)';
}


}

/// @nodoc
abstract mixin class _$LapAnalysisCopyWith<$Res> implements $LapAnalysisCopyWith<$Res> {
  factory _$LapAnalysisCopyWith(_LapAnalysis value, $Res Function(_LapAnalysis) _then) = __$LapAnalysisCopyWithImpl;
@override @useResult
$Res call({
 Lap lap, Lap reference, String trackName, bool cornersProvisional, Float32List pos, Float32List delta, Channels lapChannels, Channels referenceChannels, Float32List mapX, Float32List mapZ, CarTrace lapTrace, CarTrace referenceTrace, TrackEdges? edges, List<SegmentResult> segments, List<TyreStats> tyres, List<TyreStats> referenceTyres, double pressureLow, double pressureHigh, double trackLength
});


@override $LapCopyWith<$Res> get lap;@override $LapCopyWith<$Res> get reference;@override $ChannelsCopyWith<$Res> get lapChannels;@override $ChannelsCopyWith<$Res> get referenceChannels;@override $CarTraceCopyWith<$Res> get lapTrace;@override $CarTraceCopyWith<$Res> get referenceTrace;@override $TrackEdgesCopyWith<$Res>? get edges;

}
/// @nodoc
class __$LapAnalysisCopyWithImpl<$Res>
    implements _$LapAnalysisCopyWith<$Res> {
  __$LapAnalysisCopyWithImpl(this._self, this._then);

  final _LapAnalysis _self;
  final $Res Function(_LapAnalysis) _then;

/// Create a copy of LapAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lap = null,Object? reference = null,Object? trackName = null,Object? cornersProvisional = null,Object? pos = null,Object? delta = null,Object? lapChannels = null,Object? referenceChannels = null,Object? mapX = null,Object? mapZ = null,Object? lapTrace = null,Object? referenceTrace = null,Object? edges = freezed,Object? segments = null,Object? tyres = null,Object? referenceTyres = null,Object? pressureLow = null,Object? pressureHigh = null,Object? trackLength = null,}) {
  return _then(_LapAnalysis(
lap: null == lap ? _self.lap : lap // ignore: cast_nullable_to_non_nullable
as Lap,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as Lap,trackName: null == trackName ? _self.trackName : trackName // ignore: cast_nullable_to_non_nullable
as String,cornersProvisional: null == cornersProvisional ? _self.cornersProvisional : cornersProvisional // ignore: cast_nullable_to_non_nullable
as bool,pos: null == pos ? _self.pos : pos // ignore: cast_nullable_to_non_nullable
as Float32List,delta: null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as Float32List,lapChannels: null == lapChannels ? _self.lapChannels : lapChannels // ignore: cast_nullable_to_non_nullable
as Channels,referenceChannels: null == referenceChannels ? _self.referenceChannels : referenceChannels // ignore: cast_nullable_to_non_nullable
as Channels,mapX: null == mapX ? _self.mapX : mapX // ignore: cast_nullable_to_non_nullable
as Float32List,mapZ: null == mapZ ? _self.mapZ : mapZ // ignore: cast_nullable_to_non_nullable
as Float32List,lapTrace: null == lapTrace ? _self.lapTrace : lapTrace // ignore: cast_nullable_to_non_nullable
as CarTrace,referenceTrace: null == referenceTrace ? _self.referenceTrace : referenceTrace // ignore: cast_nullable_to_non_nullable
as CarTrace,edges: freezed == edges ? _self.edges : edges // ignore: cast_nullable_to_non_nullable
as TrackEdges?,segments: null == segments ? _self._segments : segments // ignore: cast_nullable_to_non_nullable
as List<SegmentResult>,tyres: null == tyres ? _self._tyres : tyres // ignore: cast_nullable_to_non_nullable
as List<TyreStats>,referenceTyres: null == referenceTyres ? _self._referenceTyres : referenceTyres // ignore: cast_nullable_to_non_nullable
as List<TyreStats>,pressureLow: null == pressureLow ? _self.pressureLow : pressureLow // ignore: cast_nullable_to_non_nullable
as double,pressureHigh: null == pressureHigh ? _self.pressureHigh : pressureHigh // ignore: cast_nullable_to_non_nullable
as double,trackLength: null == trackLength ? _self.trackLength : trackLength // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of LapAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LapCopyWith<$Res> get lap {
  
  return $LapCopyWith<$Res>(_self.lap, (value) {
    return _then(_self.copyWith(lap: value));
  });
}/// Create a copy of LapAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LapCopyWith<$Res> get reference {
  
  return $LapCopyWith<$Res>(_self.reference, (value) {
    return _then(_self.copyWith(reference: value));
  });
}/// Create a copy of LapAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelsCopyWith<$Res> get lapChannels {
  
  return $ChannelsCopyWith<$Res>(_self.lapChannels, (value) {
    return _then(_self.copyWith(lapChannels: value));
  });
}/// Create a copy of LapAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelsCopyWith<$Res> get referenceChannels {
  
  return $ChannelsCopyWith<$Res>(_self.referenceChannels, (value) {
    return _then(_self.copyWith(referenceChannels: value));
  });
}/// Create a copy of LapAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CarTraceCopyWith<$Res> get lapTrace {
  
  return $CarTraceCopyWith<$Res>(_self.lapTrace, (value) {
    return _then(_self.copyWith(lapTrace: value));
  });
}/// Create a copy of LapAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CarTraceCopyWith<$Res> get referenceTrace {
  
  return $CarTraceCopyWith<$Res>(_self.referenceTrace, (value) {
    return _then(_self.copyWith(referenceTrace: value));
  });
}/// Create a copy of LapAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrackEdgesCopyWith<$Res>? get edges {
    if (_self.edges == null) {
    return null;
  }

  return $TrackEdgesCopyWith<$Res>(_self.edges!, (value) {
    return _then(_self.copyWith(edges: value));
  });
}
}

/// @nodoc
mixin _$TheoreticalPart {

 String get name; Duration get time; int get lapId;
/// Create a copy of TheoreticalPart
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TheoreticalPartCopyWith<TheoreticalPart> get copyWith => _$TheoreticalPartCopyWithImpl<TheoreticalPart>(this as TheoreticalPart, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TheoreticalPart&&(identical(other.name, name) || other.name == name)&&(identical(other.time, time) || other.time == time)&&(identical(other.lapId, lapId) || other.lapId == lapId));
}


@override
int get hashCode => Object.hash(runtimeType,name,time,lapId);

@override
String toString() {
  return 'TheoreticalPart(name: $name, time: $time, lapId: $lapId)';
}


}

/// @nodoc
abstract mixin class $TheoreticalPartCopyWith<$Res>  {
  factory $TheoreticalPartCopyWith(TheoreticalPart value, $Res Function(TheoreticalPart) _then) = _$TheoreticalPartCopyWithImpl;
@useResult
$Res call({
 String name, Duration time, int lapId
});




}
/// @nodoc
class _$TheoreticalPartCopyWithImpl<$Res>
    implements $TheoreticalPartCopyWith<$Res> {
  _$TheoreticalPartCopyWithImpl(this._self, this._then);

  final TheoreticalPart _self;
  final $Res Function(TheoreticalPart) _then;

/// Create a copy of TheoreticalPart
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? time = null,Object? lapId = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as Duration,lapId: null == lapId ? _self.lapId : lapId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TheoreticalPart].
extension TheoreticalPartPatterns on TheoreticalPart {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TheoreticalPart value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TheoreticalPart() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TheoreticalPart value)  $default,){
final _that = this;
switch (_that) {
case _TheoreticalPart():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TheoreticalPart value)?  $default,){
final _that = this;
switch (_that) {
case _TheoreticalPart() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  Duration time,  int lapId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TheoreticalPart() when $default != null:
return $default(_that.name,_that.time,_that.lapId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  Duration time,  int lapId)  $default,) {final _that = this;
switch (_that) {
case _TheoreticalPart():
return $default(_that.name,_that.time,_that.lapId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  Duration time,  int lapId)?  $default,) {final _that = this;
switch (_that) {
case _TheoreticalPart() when $default != null:
return $default(_that.name,_that.time,_that.lapId);case _:
  return null;

}
}

}

/// @nodoc


class _TheoreticalPart implements TheoreticalPart {
  const _TheoreticalPart({required this.name, required this.time, required this.lapId});
  

@override final  String name;
@override final  Duration time;
@override final  int lapId;

/// Create a copy of TheoreticalPart
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TheoreticalPartCopyWith<_TheoreticalPart> get copyWith => __$TheoreticalPartCopyWithImpl<_TheoreticalPart>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TheoreticalPart&&(identical(other.name, name) || other.name == name)&&(identical(other.time, time) || other.time == time)&&(identical(other.lapId, lapId) || other.lapId == lapId));
}


@override
int get hashCode => Object.hash(runtimeType,name,time,lapId);

@override
String toString() {
  return 'TheoreticalPart(name: $name, time: $time, lapId: $lapId)';
}


}

/// @nodoc
abstract mixin class _$TheoreticalPartCopyWith<$Res> implements $TheoreticalPartCopyWith<$Res> {
  factory _$TheoreticalPartCopyWith(_TheoreticalPart value, $Res Function(_TheoreticalPart) _then) = __$TheoreticalPartCopyWithImpl;
@override @useResult
$Res call({
 String name, Duration time, int lapId
});




}
/// @nodoc
class __$TheoreticalPartCopyWithImpl<$Res>
    implements _$TheoreticalPartCopyWith<$Res> {
  __$TheoreticalPartCopyWithImpl(this._self, this._then);

  final _TheoreticalPart _self;
  final $Res Function(_TheoreticalPart) _then;

/// Create a copy of TheoreticalPart
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? time = null,Object? lapId = null,}) {
  return _then(_TheoreticalPart(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as Duration,lapId: null == lapId ? _self.lapId : lapId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$Theoretical {

 Duration get total; List<TheoreticalPart> get parts;
/// Create a copy of Theoretical
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TheoreticalCopyWith<Theoretical> get copyWith => _$TheoreticalCopyWithImpl<Theoretical>(this as Theoretical, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Theoretical&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.parts, parts));
}


@override
int get hashCode => Object.hash(runtimeType,total,const DeepCollectionEquality().hash(parts));

@override
String toString() {
  return 'Theoretical(total: $total, parts: $parts)';
}


}

/// @nodoc
abstract mixin class $TheoreticalCopyWith<$Res>  {
  factory $TheoreticalCopyWith(Theoretical value, $Res Function(Theoretical) _then) = _$TheoreticalCopyWithImpl;
@useResult
$Res call({
 Duration total, List<TheoreticalPart> parts
});




}
/// @nodoc
class _$TheoreticalCopyWithImpl<$Res>
    implements $TheoreticalCopyWith<$Res> {
  _$TheoreticalCopyWithImpl(this._self, this._then);

  final Theoretical _self;
  final $Res Function(Theoretical) _then;

/// Create a copy of Theoretical
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? total = null,Object? parts = null,}) {
  return _then(_self.copyWith(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Duration,parts: null == parts ? _self.parts : parts // ignore: cast_nullable_to_non_nullable
as List<TheoreticalPart>,
  ));
}

}


/// Adds pattern-matching-related methods to [Theoretical].
extension TheoreticalPatterns on Theoretical {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Theoretical value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Theoretical() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Theoretical value)  $default,){
final _that = this;
switch (_that) {
case _Theoretical():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Theoretical value)?  $default,){
final _that = this;
switch (_that) {
case _Theoretical() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Duration total,  List<TheoreticalPart> parts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Theoretical() when $default != null:
return $default(_that.total,_that.parts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Duration total,  List<TheoreticalPart> parts)  $default,) {final _that = this;
switch (_that) {
case _Theoretical():
return $default(_that.total,_that.parts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Duration total,  List<TheoreticalPart> parts)?  $default,) {final _that = this;
switch (_that) {
case _Theoretical() when $default != null:
return $default(_that.total,_that.parts);case _:
  return null;

}
}

}

/// @nodoc


class _Theoretical implements Theoretical {
  const _Theoretical({required this.total, required final  List<TheoreticalPart> parts}): _parts = parts;
  

@override final  Duration total;
 final  List<TheoreticalPart> _parts;
@override List<TheoreticalPart> get parts {
  if (_parts is EqualUnmodifiableListView) return _parts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parts);
}


/// Create a copy of Theoretical
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TheoreticalCopyWith<_Theoretical> get copyWith => __$TheoreticalCopyWithImpl<_Theoretical>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Theoretical&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other._parts, _parts));
}


@override
int get hashCode => Object.hash(runtimeType,total,const DeepCollectionEquality().hash(_parts));

@override
String toString() {
  return 'Theoretical(total: $total, parts: $parts)';
}


}

/// @nodoc
abstract mixin class _$TheoreticalCopyWith<$Res> implements $TheoreticalCopyWith<$Res> {
  factory _$TheoreticalCopyWith(_Theoretical value, $Res Function(_Theoretical) _then) = __$TheoreticalCopyWithImpl;
@override @useResult
$Res call({
 Duration total, List<TheoreticalPart> parts
});




}
/// @nodoc
class __$TheoreticalCopyWithImpl<$Res>
    implements _$TheoreticalCopyWith<$Res> {
  __$TheoreticalCopyWithImpl(this._self, this._then);

  final _Theoretical _self;
  final $Res Function(_Theoretical) _then;

/// Create a copy of Theoretical
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = null,Object? parts = null,}) {
  return _then(_Theoretical(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Duration,parts: null == parts ? _self._parts : parts // ignore: cast_nullable_to_non_nullable
as List<TheoreticalPart>,
  ));
}


}

/// @nodoc
mixin _$Overview {

 TrackCar get pair; String get trackName; Lap? get bestLap; Float32List get mapX; Float32List get mapZ; Theoretical? get bySectors; Theoretical? get bySegments; Session? get lastSession; List<Lap> get lastSessionLaps;
/// Create a copy of Overview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverviewCopyWith<Overview> get copyWith => _$OverviewCopyWithImpl<Overview>(this as Overview, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Overview&&(identical(other.pair, pair) || other.pair == pair)&&(identical(other.trackName, trackName) || other.trackName == trackName)&&(identical(other.bestLap, bestLap) || other.bestLap == bestLap)&&const DeepCollectionEquality().equals(other.mapX, mapX)&&const DeepCollectionEquality().equals(other.mapZ, mapZ)&&(identical(other.bySectors, bySectors) || other.bySectors == bySectors)&&(identical(other.bySegments, bySegments) || other.bySegments == bySegments)&&(identical(other.lastSession, lastSession) || other.lastSession == lastSession)&&const DeepCollectionEquality().equals(other.lastSessionLaps, lastSessionLaps));
}


@override
int get hashCode => Object.hash(runtimeType,pair,trackName,bestLap,const DeepCollectionEquality().hash(mapX),const DeepCollectionEquality().hash(mapZ),bySectors,bySegments,lastSession,const DeepCollectionEquality().hash(lastSessionLaps));

@override
String toString() {
  return 'Overview(pair: $pair, trackName: $trackName, bestLap: $bestLap, mapX: $mapX, mapZ: $mapZ, bySectors: $bySectors, bySegments: $bySegments, lastSession: $lastSession, lastSessionLaps: $lastSessionLaps)';
}


}

/// @nodoc
abstract mixin class $OverviewCopyWith<$Res>  {
  factory $OverviewCopyWith(Overview value, $Res Function(Overview) _then) = _$OverviewCopyWithImpl;
@useResult
$Res call({
 TrackCar pair, String trackName, Lap? bestLap, Float32List mapX, Float32List mapZ, Theoretical? bySectors, Theoretical? bySegments, Session? lastSession, List<Lap> lastSessionLaps
});


$TrackCarCopyWith<$Res> get pair;$LapCopyWith<$Res>? get bestLap;$TheoreticalCopyWith<$Res>? get bySectors;$TheoreticalCopyWith<$Res>? get bySegments;$SessionCopyWith<$Res>? get lastSession;

}
/// @nodoc
class _$OverviewCopyWithImpl<$Res>
    implements $OverviewCopyWith<$Res> {
  _$OverviewCopyWithImpl(this._self, this._then);

  final Overview _self;
  final $Res Function(Overview) _then;

/// Create a copy of Overview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pair = null,Object? trackName = null,Object? bestLap = freezed,Object? mapX = null,Object? mapZ = null,Object? bySectors = freezed,Object? bySegments = freezed,Object? lastSession = freezed,Object? lastSessionLaps = null,}) {
  return _then(_self.copyWith(
pair: null == pair ? _self.pair : pair // ignore: cast_nullable_to_non_nullable
as TrackCar,trackName: null == trackName ? _self.trackName : trackName // ignore: cast_nullable_to_non_nullable
as String,bestLap: freezed == bestLap ? _self.bestLap : bestLap // ignore: cast_nullable_to_non_nullable
as Lap?,mapX: null == mapX ? _self.mapX : mapX // ignore: cast_nullable_to_non_nullable
as Float32List,mapZ: null == mapZ ? _self.mapZ : mapZ // ignore: cast_nullable_to_non_nullable
as Float32List,bySectors: freezed == bySectors ? _self.bySectors : bySectors // ignore: cast_nullable_to_non_nullable
as Theoretical?,bySegments: freezed == bySegments ? _self.bySegments : bySegments // ignore: cast_nullable_to_non_nullable
as Theoretical?,lastSession: freezed == lastSession ? _self.lastSession : lastSession // ignore: cast_nullable_to_non_nullable
as Session?,lastSessionLaps: null == lastSessionLaps ? _self.lastSessionLaps : lastSessionLaps // ignore: cast_nullable_to_non_nullable
as List<Lap>,
  ));
}
/// Create a copy of Overview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrackCarCopyWith<$Res> get pair {
  
  return $TrackCarCopyWith<$Res>(_self.pair, (value) {
    return _then(_self.copyWith(pair: value));
  });
}/// Create a copy of Overview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LapCopyWith<$Res>? get bestLap {
    if (_self.bestLap == null) {
    return null;
  }

  return $LapCopyWith<$Res>(_self.bestLap!, (value) {
    return _then(_self.copyWith(bestLap: value));
  });
}/// Create a copy of Overview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TheoreticalCopyWith<$Res>? get bySectors {
    if (_self.bySectors == null) {
    return null;
  }

  return $TheoreticalCopyWith<$Res>(_self.bySectors!, (value) {
    return _then(_self.copyWith(bySectors: value));
  });
}/// Create a copy of Overview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TheoreticalCopyWith<$Res>? get bySegments {
    if (_self.bySegments == null) {
    return null;
  }

  return $TheoreticalCopyWith<$Res>(_self.bySegments!, (value) {
    return _then(_self.copyWith(bySegments: value));
  });
}/// Create a copy of Overview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionCopyWith<$Res>? get lastSession {
    if (_self.lastSession == null) {
    return null;
  }

  return $SessionCopyWith<$Res>(_self.lastSession!, (value) {
    return _then(_self.copyWith(lastSession: value));
  });
}
}


/// Adds pattern-matching-related methods to [Overview].
extension OverviewPatterns on Overview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Overview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Overview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Overview value)  $default,){
final _that = this;
switch (_that) {
case _Overview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Overview value)?  $default,){
final _that = this;
switch (_that) {
case _Overview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TrackCar pair,  String trackName,  Lap? bestLap,  Float32List mapX,  Float32List mapZ,  Theoretical? bySectors,  Theoretical? bySegments,  Session? lastSession,  List<Lap> lastSessionLaps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Overview() when $default != null:
return $default(_that.pair,_that.trackName,_that.bestLap,_that.mapX,_that.mapZ,_that.bySectors,_that.bySegments,_that.lastSession,_that.lastSessionLaps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TrackCar pair,  String trackName,  Lap? bestLap,  Float32List mapX,  Float32List mapZ,  Theoretical? bySectors,  Theoretical? bySegments,  Session? lastSession,  List<Lap> lastSessionLaps)  $default,) {final _that = this;
switch (_that) {
case _Overview():
return $default(_that.pair,_that.trackName,_that.bestLap,_that.mapX,_that.mapZ,_that.bySectors,_that.bySegments,_that.lastSession,_that.lastSessionLaps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TrackCar pair,  String trackName,  Lap? bestLap,  Float32List mapX,  Float32List mapZ,  Theoretical? bySectors,  Theoretical? bySegments,  Session? lastSession,  List<Lap> lastSessionLaps)?  $default,) {final _that = this;
switch (_that) {
case _Overview() when $default != null:
return $default(_that.pair,_that.trackName,_that.bestLap,_that.mapX,_that.mapZ,_that.bySectors,_that.bySegments,_that.lastSession,_that.lastSessionLaps);case _:
  return null;

}
}

}

/// @nodoc


class _Overview extends Overview {
  const _Overview({required this.pair, required this.trackName, this.bestLap, required this.mapX, required this.mapZ, this.bySectors, this.bySegments, this.lastSession, final  List<Lap> lastSessionLaps = const <Lap>[]}): _lastSessionLaps = lastSessionLaps,super._();
  

@override final  TrackCar pair;
@override final  String trackName;
@override final  Lap? bestLap;
@override final  Float32List mapX;
@override final  Float32List mapZ;
@override final  Theoretical? bySectors;
@override final  Theoretical? bySegments;
@override final  Session? lastSession;
 final  List<Lap> _lastSessionLaps;
@override@JsonKey() List<Lap> get lastSessionLaps {
  if (_lastSessionLaps is EqualUnmodifiableListView) return _lastSessionLaps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lastSessionLaps);
}


/// Create a copy of Overview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OverviewCopyWith<_Overview> get copyWith => __$OverviewCopyWithImpl<_Overview>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Overview&&(identical(other.pair, pair) || other.pair == pair)&&(identical(other.trackName, trackName) || other.trackName == trackName)&&(identical(other.bestLap, bestLap) || other.bestLap == bestLap)&&const DeepCollectionEquality().equals(other.mapX, mapX)&&const DeepCollectionEquality().equals(other.mapZ, mapZ)&&(identical(other.bySectors, bySectors) || other.bySectors == bySectors)&&(identical(other.bySegments, bySegments) || other.bySegments == bySegments)&&(identical(other.lastSession, lastSession) || other.lastSession == lastSession)&&const DeepCollectionEquality().equals(other._lastSessionLaps, _lastSessionLaps));
}


@override
int get hashCode => Object.hash(runtimeType,pair,trackName,bestLap,const DeepCollectionEquality().hash(mapX),const DeepCollectionEquality().hash(mapZ),bySectors,bySegments,lastSession,const DeepCollectionEquality().hash(_lastSessionLaps));

@override
String toString() {
  return 'Overview(pair: $pair, trackName: $trackName, bestLap: $bestLap, mapX: $mapX, mapZ: $mapZ, bySectors: $bySectors, bySegments: $bySegments, lastSession: $lastSession, lastSessionLaps: $lastSessionLaps)';
}


}

/// @nodoc
abstract mixin class _$OverviewCopyWith<$Res> implements $OverviewCopyWith<$Res> {
  factory _$OverviewCopyWith(_Overview value, $Res Function(_Overview) _then) = __$OverviewCopyWithImpl;
@override @useResult
$Res call({
 TrackCar pair, String trackName, Lap? bestLap, Float32List mapX, Float32List mapZ, Theoretical? bySectors, Theoretical? bySegments, Session? lastSession, List<Lap> lastSessionLaps
});


@override $TrackCarCopyWith<$Res> get pair;@override $LapCopyWith<$Res>? get bestLap;@override $TheoreticalCopyWith<$Res>? get bySectors;@override $TheoreticalCopyWith<$Res>? get bySegments;@override $SessionCopyWith<$Res>? get lastSession;

}
/// @nodoc
class __$OverviewCopyWithImpl<$Res>
    implements _$OverviewCopyWith<$Res> {
  __$OverviewCopyWithImpl(this._self, this._then);

  final _Overview _self;
  final $Res Function(_Overview) _then;

/// Create a copy of Overview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pair = null,Object? trackName = null,Object? bestLap = freezed,Object? mapX = null,Object? mapZ = null,Object? bySectors = freezed,Object? bySegments = freezed,Object? lastSession = freezed,Object? lastSessionLaps = null,}) {
  return _then(_Overview(
pair: null == pair ? _self.pair : pair // ignore: cast_nullable_to_non_nullable
as TrackCar,trackName: null == trackName ? _self.trackName : trackName // ignore: cast_nullable_to_non_nullable
as String,bestLap: freezed == bestLap ? _self.bestLap : bestLap // ignore: cast_nullable_to_non_nullable
as Lap?,mapX: null == mapX ? _self.mapX : mapX // ignore: cast_nullable_to_non_nullable
as Float32List,mapZ: null == mapZ ? _self.mapZ : mapZ // ignore: cast_nullable_to_non_nullable
as Float32List,bySectors: freezed == bySectors ? _self.bySectors : bySectors // ignore: cast_nullable_to_non_nullable
as Theoretical?,bySegments: freezed == bySegments ? _self.bySegments : bySegments // ignore: cast_nullable_to_non_nullable
as Theoretical?,lastSession: freezed == lastSession ? _self.lastSession : lastSession // ignore: cast_nullable_to_non_nullable
as Session?,lastSessionLaps: null == lastSessionLaps ? _self._lastSessionLaps : lastSessionLaps // ignore: cast_nullable_to_non_nullable
as List<Lap>,
  ));
}

/// Create a copy of Overview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrackCarCopyWith<$Res> get pair {
  
  return $TrackCarCopyWith<$Res>(_self.pair, (value) {
    return _then(_self.copyWith(pair: value));
  });
}/// Create a copy of Overview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LapCopyWith<$Res>? get bestLap {
    if (_self.bestLap == null) {
    return null;
  }

  return $LapCopyWith<$Res>(_self.bestLap!, (value) {
    return _then(_self.copyWith(bestLap: value));
  });
}/// Create a copy of Overview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TheoreticalCopyWith<$Res>? get bySectors {
    if (_self.bySectors == null) {
    return null;
  }

  return $TheoreticalCopyWith<$Res>(_self.bySectors!, (value) {
    return _then(_self.copyWith(bySectors: value));
  });
}/// Create a copy of Overview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TheoreticalCopyWith<$Res>? get bySegments {
    if (_self.bySegments == null) {
    return null;
  }

  return $TheoreticalCopyWith<$Res>(_self.bySegments!, (value) {
    return _then(_self.copyWith(bySegments: value));
  });
}/// Create a copy of Overview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionCopyWith<$Res>? get lastSession {
    if (_self.lastSession == null) {
    return null;
  }

  return $SessionCopyWith<$Res>(_self.lastSession!, (value) {
    return _then(_self.copyWith(lastSession: value));
  });
}
}

/// @nodoc
mixin _$DayProgress {

 DateTime get day; Duration get bestLap; int get laps; List<double> get bestSegmentMs;
/// Create a copy of DayProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DayProgressCopyWith<DayProgress> get copyWith => _$DayProgressCopyWithImpl<DayProgress>(this as DayProgress, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DayProgress&&(identical(other.day, day) || other.day == day)&&(identical(other.bestLap, bestLap) || other.bestLap == bestLap)&&(identical(other.laps, laps) || other.laps == laps)&&const DeepCollectionEquality().equals(other.bestSegmentMs, bestSegmentMs));
}


@override
int get hashCode => Object.hash(runtimeType,day,bestLap,laps,const DeepCollectionEquality().hash(bestSegmentMs));

@override
String toString() {
  return 'DayProgress(day: $day, bestLap: $bestLap, laps: $laps, bestSegmentMs: $bestSegmentMs)';
}


}

/// @nodoc
abstract mixin class $DayProgressCopyWith<$Res>  {
  factory $DayProgressCopyWith(DayProgress value, $Res Function(DayProgress) _then) = _$DayProgressCopyWithImpl;
@useResult
$Res call({
 DateTime day, Duration bestLap, int laps, List<double> bestSegmentMs
});




}
/// @nodoc
class _$DayProgressCopyWithImpl<$Res>
    implements $DayProgressCopyWith<$Res> {
  _$DayProgressCopyWithImpl(this._self, this._then);

  final DayProgress _self;
  final $Res Function(DayProgress) _then;

/// Create a copy of DayProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? day = null,Object? bestLap = null,Object? laps = null,Object? bestSegmentMs = null,}) {
  return _then(_self.copyWith(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,bestLap: null == bestLap ? _self.bestLap : bestLap // ignore: cast_nullable_to_non_nullable
as Duration,laps: null == laps ? _self.laps : laps // ignore: cast_nullable_to_non_nullable
as int,bestSegmentMs: null == bestSegmentMs ? _self.bestSegmentMs : bestSegmentMs // ignore: cast_nullable_to_non_nullable
as List<double>,
  ));
}

}


/// Adds pattern-matching-related methods to [DayProgress].
extension DayProgressPatterns on DayProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DayProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DayProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DayProgress value)  $default,){
final _that = this;
switch (_that) {
case _DayProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DayProgress value)?  $default,){
final _that = this;
switch (_that) {
case _DayProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime day,  Duration bestLap,  int laps,  List<double> bestSegmentMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DayProgress() when $default != null:
return $default(_that.day,_that.bestLap,_that.laps,_that.bestSegmentMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime day,  Duration bestLap,  int laps,  List<double> bestSegmentMs)  $default,) {final _that = this;
switch (_that) {
case _DayProgress():
return $default(_that.day,_that.bestLap,_that.laps,_that.bestSegmentMs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime day,  Duration bestLap,  int laps,  List<double> bestSegmentMs)?  $default,) {final _that = this;
switch (_that) {
case _DayProgress() when $default != null:
return $default(_that.day,_that.bestLap,_that.laps,_that.bestSegmentMs);case _:
  return null;

}
}

}

/// @nodoc


class _DayProgress implements DayProgress {
  const _DayProgress({required this.day, required this.bestLap, required this.laps, required final  List<double> bestSegmentMs}): _bestSegmentMs = bestSegmentMs;
  

@override final  DateTime day;
@override final  Duration bestLap;
@override final  int laps;
 final  List<double> _bestSegmentMs;
@override List<double> get bestSegmentMs {
  if (_bestSegmentMs is EqualUnmodifiableListView) return _bestSegmentMs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bestSegmentMs);
}


/// Create a copy of DayProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DayProgressCopyWith<_DayProgress> get copyWith => __$DayProgressCopyWithImpl<_DayProgress>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DayProgress&&(identical(other.day, day) || other.day == day)&&(identical(other.bestLap, bestLap) || other.bestLap == bestLap)&&(identical(other.laps, laps) || other.laps == laps)&&const DeepCollectionEquality().equals(other._bestSegmentMs, _bestSegmentMs));
}


@override
int get hashCode => Object.hash(runtimeType,day,bestLap,laps,const DeepCollectionEquality().hash(_bestSegmentMs));

@override
String toString() {
  return 'DayProgress(day: $day, bestLap: $bestLap, laps: $laps, bestSegmentMs: $bestSegmentMs)';
}


}

/// @nodoc
abstract mixin class _$DayProgressCopyWith<$Res> implements $DayProgressCopyWith<$Res> {
  factory _$DayProgressCopyWith(_DayProgress value, $Res Function(_DayProgress) _then) = __$DayProgressCopyWithImpl;
@override @useResult
$Res call({
 DateTime day, Duration bestLap, int laps, List<double> bestSegmentMs
});




}
/// @nodoc
class __$DayProgressCopyWithImpl<$Res>
    implements _$DayProgressCopyWith<$Res> {
  __$DayProgressCopyWithImpl(this._self, this._then);

  final _DayProgress _self;
  final $Res Function(_DayProgress) _then;

/// Create a copy of DayProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? day = null,Object? bestLap = null,Object? laps = null,Object? bestSegmentMs = null,}) {
  return _then(_DayProgress(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,bestLap: null == bestLap ? _self.bestLap : bestLap // ignore: cast_nullable_to_non_nullable
as Duration,laps: null == laps ? _self.laps : laps // ignore: cast_nullable_to_non_nullable
as int,bestSegmentMs: null == bestSegmentMs ? _self._bestSegmentMs : bestSegmentMs // ignore: cast_nullable_to_non_nullable
as List<double>,
  ));
}


}

/// @nodoc
mixin _$Progress {

 List<String> get segmentNames; List<DayProgress> get days;
/// Create a copy of Progress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgressCopyWith<Progress> get copyWith => _$ProgressCopyWithImpl<Progress>(this as Progress, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Progress&&const DeepCollectionEquality().equals(other.segmentNames, segmentNames)&&const DeepCollectionEquality().equals(other.days, days));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(segmentNames),const DeepCollectionEquality().hash(days));

@override
String toString() {
  return 'Progress(segmentNames: $segmentNames, days: $days)';
}


}

/// @nodoc
abstract mixin class $ProgressCopyWith<$Res>  {
  factory $ProgressCopyWith(Progress value, $Res Function(Progress) _then) = _$ProgressCopyWithImpl;
@useResult
$Res call({
 List<String> segmentNames, List<DayProgress> days
});




}
/// @nodoc
class _$ProgressCopyWithImpl<$Res>
    implements $ProgressCopyWith<$Res> {
  _$ProgressCopyWithImpl(this._self, this._then);

  final Progress _self;
  final $Res Function(Progress) _then;

/// Create a copy of Progress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? segmentNames = null,Object? days = null,}) {
  return _then(_self.copyWith(
segmentNames: null == segmentNames ? _self.segmentNames : segmentNames // ignore: cast_nullable_to_non_nullable
as List<String>,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<DayProgress>,
  ));
}

}


/// Adds pattern-matching-related methods to [Progress].
extension ProgressPatterns on Progress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Progress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Progress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Progress value)  $default,){
final _that = this;
switch (_that) {
case _Progress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Progress value)?  $default,){
final _that = this;
switch (_that) {
case _Progress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> segmentNames,  List<DayProgress> days)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Progress() when $default != null:
return $default(_that.segmentNames,_that.days);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> segmentNames,  List<DayProgress> days)  $default,) {final _that = this;
switch (_that) {
case _Progress():
return $default(_that.segmentNames,_that.days);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> segmentNames,  List<DayProgress> days)?  $default,) {final _that = this;
switch (_that) {
case _Progress() when $default != null:
return $default(_that.segmentNames,_that.days);case _:
  return null;

}
}

}

/// @nodoc


class _Progress implements Progress {
  const _Progress({required final  List<String> segmentNames, required final  List<DayProgress> days}): _segmentNames = segmentNames,_days = days;
  

 final  List<String> _segmentNames;
@override List<String> get segmentNames {
  if (_segmentNames is EqualUnmodifiableListView) return _segmentNames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_segmentNames);
}

 final  List<DayProgress> _days;
@override List<DayProgress> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}


/// Create a copy of Progress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProgressCopyWith<_Progress> get copyWith => __$ProgressCopyWithImpl<_Progress>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Progress&&const DeepCollectionEquality().equals(other._segmentNames, _segmentNames)&&const DeepCollectionEquality().equals(other._days, _days));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_segmentNames),const DeepCollectionEquality().hash(_days));

@override
String toString() {
  return 'Progress(segmentNames: $segmentNames, days: $days)';
}


}

/// @nodoc
abstract mixin class _$ProgressCopyWith<$Res> implements $ProgressCopyWith<$Res> {
  factory _$ProgressCopyWith(_Progress value, $Res Function(_Progress) _then) = __$ProgressCopyWithImpl;
@override @useResult
$Res call({
 List<String> segmentNames, List<DayProgress> days
});




}
/// @nodoc
class __$ProgressCopyWithImpl<$Res>
    implements _$ProgressCopyWith<$Res> {
  __$ProgressCopyWithImpl(this._self, this._then);

  final _Progress _self;
  final $Res Function(_Progress) _then;

/// Create a copy of Progress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? segmentNames = null,Object? days = null,}) {
  return _then(_Progress(
segmentNames: null == segmentNames ? _self._segmentNames : segmentNames // ignore: cast_nullable_to_non_nullable
as List<String>,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<DayProgress>,
  ));
}


}

// dart format on
