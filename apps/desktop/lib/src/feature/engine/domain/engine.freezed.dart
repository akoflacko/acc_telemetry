// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'engine.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EngineStatus {

 EngineState get state; AccStatus get accStatus; bool get mock; int get phoneClients;/// 0 while stopped.
 int get wsPort; List<String> get localIps; String get message;/// Why the engine could not start.
 String? get error;
/// Create a copy of EngineStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EngineStatusCopyWith<EngineStatus> get copyWith => _$EngineStatusCopyWithImpl<EngineStatus>(this as EngineStatus, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EngineStatus&&(identical(other.state, state) || other.state == state)&&(identical(other.accStatus, accStatus) || other.accStatus == accStatus)&&(identical(other.mock, mock) || other.mock == mock)&&(identical(other.phoneClients, phoneClients) || other.phoneClients == phoneClients)&&(identical(other.wsPort, wsPort) || other.wsPort == wsPort)&&const DeepCollectionEquality().equals(other.localIps, localIps)&&(identical(other.message, message) || other.message == message)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,state,accStatus,mock,phoneClients,wsPort,const DeepCollectionEquality().hash(localIps),message,error);

@override
String toString() {
  return 'EngineStatus(state: $state, accStatus: $accStatus, mock: $mock, phoneClients: $phoneClients, wsPort: $wsPort, localIps: $localIps, message: $message, error: $error)';
}


}

/// @nodoc
abstract mixin class $EngineStatusCopyWith<$Res>  {
  factory $EngineStatusCopyWith(EngineStatus value, $Res Function(EngineStatus) _then) = _$EngineStatusCopyWithImpl;
@useResult
$Res call({
 EngineState state, AccStatus accStatus, bool mock, int phoneClients, int wsPort, List<String> localIps, String message, String? error
});




}
/// @nodoc
class _$EngineStatusCopyWithImpl<$Res>
    implements $EngineStatusCopyWith<$Res> {
  _$EngineStatusCopyWithImpl(this._self, this._then);

  final EngineStatus _self;
  final $Res Function(EngineStatus) _then;

/// Create a copy of EngineStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? state = null,Object? accStatus = null,Object? mock = null,Object? phoneClients = null,Object? wsPort = null,Object? localIps = null,Object? message = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as EngineState,accStatus: null == accStatus ? _self.accStatus : accStatus // ignore: cast_nullable_to_non_nullable
as AccStatus,mock: null == mock ? _self.mock : mock // ignore: cast_nullable_to_non_nullable
as bool,phoneClients: null == phoneClients ? _self.phoneClients : phoneClients // ignore: cast_nullable_to_non_nullable
as int,wsPort: null == wsPort ? _self.wsPort : wsPort // ignore: cast_nullable_to_non_nullable
as int,localIps: null == localIps ? _self.localIps : localIps // ignore: cast_nullable_to_non_nullable
as List<String>,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EngineStatus].
extension EngineStatusPatterns on EngineStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EngineStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EngineStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EngineStatus value)  $default,){
final _that = this;
switch (_that) {
case _EngineStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EngineStatus value)?  $default,){
final _that = this;
switch (_that) {
case _EngineStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EngineState state,  AccStatus accStatus,  bool mock,  int phoneClients,  int wsPort,  List<String> localIps,  String message,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EngineStatus() when $default != null:
return $default(_that.state,_that.accStatus,_that.mock,_that.phoneClients,_that.wsPort,_that.localIps,_that.message,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EngineState state,  AccStatus accStatus,  bool mock,  int phoneClients,  int wsPort,  List<String> localIps,  String message,  String? error)  $default,) {final _that = this;
switch (_that) {
case _EngineStatus():
return $default(_that.state,_that.accStatus,_that.mock,_that.phoneClients,_that.wsPort,_that.localIps,_that.message,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EngineState state,  AccStatus accStatus,  bool mock,  int phoneClients,  int wsPort,  List<String> localIps,  String message,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _EngineStatus() when $default != null:
return $default(_that.state,_that.accStatus,_that.mock,_that.phoneClients,_that.wsPort,_that.localIps,_that.message,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _EngineStatus extends EngineStatus {
  const _EngineStatus({this.state = EngineState.stopped, this.accStatus = AccStatus.unknown, this.mock = false, this.phoneClients = 0, this.wsPort = 0, final  List<String> localIps = const <String>[], this.message = '', this.error}): _localIps = localIps,super._();
  

@override@JsonKey() final  EngineState state;
@override@JsonKey() final  AccStatus accStatus;
@override@JsonKey() final  bool mock;
@override@JsonKey() final  int phoneClients;
/// 0 while stopped.
@override@JsonKey() final  int wsPort;
 final  List<String> _localIps;
@override@JsonKey() List<String> get localIps {
  if (_localIps is EqualUnmodifiableListView) return _localIps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_localIps);
}

@override@JsonKey() final  String message;
/// Why the engine could not start.
@override final  String? error;

/// Create a copy of EngineStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EngineStatusCopyWith<_EngineStatus> get copyWith => __$EngineStatusCopyWithImpl<_EngineStatus>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EngineStatus&&(identical(other.state, state) || other.state == state)&&(identical(other.accStatus, accStatus) || other.accStatus == accStatus)&&(identical(other.mock, mock) || other.mock == mock)&&(identical(other.phoneClients, phoneClients) || other.phoneClients == phoneClients)&&(identical(other.wsPort, wsPort) || other.wsPort == wsPort)&&const DeepCollectionEquality().equals(other._localIps, _localIps)&&(identical(other.message, message) || other.message == message)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,state,accStatus,mock,phoneClients,wsPort,const DeepCollectionEquality().hash(_localIps),message,error);

@override
String toString() {
  return 'EngineStatus(state: $state, accStatus: $accStatus, mock: $mock, phoneClients: $phoneClients, wsPort: $wsPort, localIps: $localIps, message: $message, error: $error)';
}


}

/// @nodoc
abstract mixin class _$EngineStatusCopyWith<$Res> implements $EngineStatusCopyWith<$Res> {
  factory _$EngineStatusCopyWith(_EngineStatus value, $Res Function(_EngineStatus) _then) = __$EngineStatusCopyWithImpl;
@override @useResult
$Res call({
 EngineState state, AccStatus accStatus, bool mock, int phoneClients, int wsPort, List<String> localIps, String message, String? error
});




}
/// @nodoc
class __$EngineStatusCopyWithImpl<$Res>
    implements _$EngineStatusCopyWith<$Res> {
  __$EngineStatusCopyWithImpl(this._self, this._then);

  final _EngineStatus _self;
  final $Res Function(_EngineStatus) _then;

/// Create a copy of EngineStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? state = null,Object? accStatus = null,Object? mock = null,Object? phoneClients = null,Object? wsPort = null,Object? localIps = null,Object? message = null,Object? error = freezed,}) {
  return _then(_EngineStatus(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as EngineState,accStatus: null == accStatus ? _self.accStatus : accStatus // ignore: cast_nullable_to_non_nullable
as AccStatus,mock: null == mock ? _self.mock : mock // ignore: cast_nullable_to_non_nullable
as bool,phoneClients: null == phoneClients ? _self.phoneClients : phoneClients // ignore: cast_nullable_to_non_nullable
as int,wsPort: null == wsPort ? _self.wsPort : wsPort // ignore: cast_nullable_to_non_nullable
as int,localIps: null == localIps ? _self._localIps : localIps // ignore: cast_nullable_to_non_nullable
as List<String>,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$EngineSettings {

 int get wsPort; bool get mock;/// Polling and lap recording rate, Hz.
 int get recordRateHz;
/// Create a copy of EngineSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EngineSettingsCopyWith<EngineSettings> get copyWith => _$EngineSettingsCopyWithImpl<EngineSettings>(this as EngineSettings, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EngineSettings&&(identical(other.wsPort, wsPort) || other.wsPort == wsPort)&&(identical(other.mock, mock) || other.mock == mock)&&(identical(other.recordRateHz, recordRateHz) || other.recordRateHz == recordRateHz));
}


@override
int get hashCode => Object.hash(runtimeType,wsPort,mock,recordRateHz);

@override
String toString() {
  return 'EngineSettings(wsPort: $wsPort, mock: $mock, recordRateHz: $recordRateHz)';
}


}

/// @nodoc
abstract mixin class $EngineSettingsCopyWith<$Res>  {
  factory $EngineSettingsCopyWith(EngineSettings value, $Res Function(EngineSettings) _then) = _$EngineSettingsCopyWithImpl;
@useResult
$Res call({
 int wsPort, bool mock, int recordRateHz
});




}
/// @nodoc
class _$EngineSettingsCopyWithImpl<$Res>
    implements $EngineSettingsCopyWith<$Res> {
  _$EngineSettingsCopyWithImpl(this._self, this._then);

  final EngineSettings _self;
  final $Res Function(EngineSettings) _then;

/// Create a copy of EngineSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wsPort = null,Object? mock = null,Object? recordRateHz = null,}) {
  return _then(_self.copyWith(
wsPort: null == wsPort ? _self.wsPort : wsPort // ignore: cast_nullable_to_non_nullable
as int,mock: null == mock ? _self.mock : mock // ignore: cast_nullable_to_non_nullable
as bool,recordRateHz: null == recordRateHz ? _self.recordRateHz : recordRateHz // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [EngineSettings].
extension EngineSettingsPatterns on EngineSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EngineSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EngineSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EngineSettings value)  $default,){
final _that = this;
switch (_that) {
case _EngineSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EngineSettings value)?  $default,){
final _that = this;
switch (_that) {
case _EngineSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int wsPort,  bool mock,  int recordRateHz)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EngineSettings() when $default != null:
return $default(_that.wsPort,_that.mock,_that.recordRateHz);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int wsPort,  bool mock,  int recordRateHz)  $default,) {final _that = this;
switch (_that) {
case _EngineSettings():
return $default(_that.wsPort,_that.mock,_that.recordRateHz);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int wsPort,  bool mock,  int recordRateHz)?  $default,) {final _that = this;
switch (_that) {
case _EngineSettings() when $default != null:
return $default(_that.wsPort,_that.mock,_that.recordRateHz);case _:
  return null;

}
}

}

/// @nodoc


class _EngineSettings extends EngineSettings {
  const _EngineSettings({this.wsPort = 9100, this.mock = false, this.recordRateHz = 100}): super._();
  

@override@JsonKey() final  int wsPort;
@override@JsonKey() final  bool mock;
/// Polling and lap recording rate, Hz.
@override@JsonKey() final  int recordRateHz;

/// Create a copy of EngineSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EngineSettingsCopyWith<_EngineSettings> get copyWith => __$EngineSettingsCopyWithImpl<_EngineSettings>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EngineSettings&&(identical(other.wsPort, wsPort) || other.wsPort == wsPort)&&(identical(other.mock, mock) || other.mock == mock)&&(identical(other.recordRateHz, recordRateHz) || other.recordRateHz == recordRateHz));
}


@override
int get hashCode => Object.hash(runtimeType,wsPort,mock,recordRateHz);

@override
String toString() {
  return 'EngineSettings(wsPort: $wsPort, mock: $mock, recordRateHz: $recordRateHz)';
}


}

/// @nodoc
abstract mixin class _$EngineSettingsCopyWith<$Res> implements $EngineSettingsCopyWith<$Res> {
  factory _$EngineSettingsCopyWith(_EngineSettings value, $Res Function(_EngineSettings) _then) = __$EngineSettingsCopyWithImpl;
@override @useResult
$Res call({
 int wsPort, bool mock, int recordRateHz
});




}
/// @nodoc
class __$EngineSettingsCopyWithImpl<$Res>
    implements _$EngineSettingsCopyWith<$Res> {
  __$EngineSettingsCopyWithImpl(this._self, this._then);

  final _EngineSettings _self;
  final $Res Function(_EngineSettings) _then;

/// Create a copy of EngineSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wsPort = null,Object? mock = null,Object? recordRateHz = null,}) {
  return _then(_EngineSettings(
wsPort: null == wsPort ? _self.wsPort : wsPort // ignore: cast_nullable_to_non_nullable
as int,mock: null == mock ? _self.mock : mock // ignore: cast_nullable_to_non_nullable
as bool,recordRateHz: null == recordRateHz ? _self.recordRateHz : recordRateHz // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$LiveTelemetry {

/// km/h
 double get speedKmh; int get rpm; Gear get gear;/// 0..1
 double get gas;/// 0..1
 double get brake;/// litres
 double get fuel;/// 0 = unknown
 int get maxRpm; String get track; String get carModel; Duration get currentLap; Duration? get lastLap; Duration? get bestLap; Duration get delta; int get position; int get completedLaps;/// World position, m; null until the game reports it.
 double? get x; double? get z;/// Direction of the nose, rad, clockwise from east on a north-up map.
 double? get heading; CarShape get shape;/// Lap time at this frame ([currentLap] comes less often).
 Duration get lapClock;
/// Create a copy of LiveTelemetry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveTelemetryCopyWith<LiveTelemetry> get copyWith => _$LiveTelemetryCopyWithImpl<LiveTelemetry>(this as LiveTelemetry, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveTelemetry&&(identical(other.speedKmh, speedKmh) || other.speedKmh == speedKmh)&&(identical(other.rpm, rpm) || other.rpm == rpm)&&(identical(other.gear, gear) || other.gear == gear)&&(identical(other.gas, gas) || other.gas == gas)&&(identical(other.brake, brake) || other.brake == brake)&&(identical(other.fuel, fuel) || other.fuel == fuel)&&(identical(other.maxRpm, maxRpm) || other.maxRpm == maxRpm)&&(identical(other.track, track) || other.track == track)&&(identical(other.carModel, carModel) || other.carModel == carModel)&&(identical(other.currentLap, currentLap) || other.currentLap == currentLap)&&(identical(other.lastLap, lastLap) || other.lastLap == lastLap)&&(identical(other.bestLap, bestLap) || other.bestLap == bestLap)&&(identical(other.delta, delta) || other.delta == delta)&&(identical(other.position, position) || other.position == position)&&(identical(other.completedLaps, completedLaps) || other.completedLaps == completedLaps)&&(identical(other.x, x) || other.x == x)&&(identical(other.z, z) || other.z == z)&&(identical(other.heading, heading) || other.heading == heading)&&(identical(other.shape, shape) || other.shape == shape)&&(identical(other.lapClock, lapClock) || other.lapClock == lapClock));
}


@override
int get hashCode => Object.hashAll([runtimeType,speedKmh,rpm,gear,gas,brake,fuel,maxRpm,track,carModel,currentLap,lastLap,bestLap,delta,position,completedLaps,x,z,heading,shape,lapClock]);

@override
String toString() {
  return 'LiveTelemetry(speedKmh: $speedKmh, rpm: $rpm, gear: $gear, gas: $gas, brake: $brake, fuel: $fuel, maxRpm: $maxRpm, track: $track, carModel: $carModel, currentLap: $currentLap, lastLap: $lastLap, bestLap: $bestLap, delta: $delta, position: $position, completedLaps: $completedLaps, x: $x, z: $z, heading: $heading, shape: $shape, lapClock: $lapClock)';
}


}

/// @nodoc
abstract mixin class $LiveTelemetryCopyWith<$Res>  {
  factory $LiveTelemetryCopyWith(LiveTelemetry value, $Res Function(LiveTelemetry) _then) = _$LiveTelemetryCopyWithImpl;
@useResult
$Res call({
 double speedKmh, int rpm, Gear gear, double gas, double brake, double fuel, int maxRpm, String track, String carModel, Duration currentLap, Duration? lastLap, Duration? bestLap, Duration delta, int position, int completedLaps, double? x, double? z, double? heading, CarShape shape, Duration lapClock
});


$GearCopyWith<$Res> get gear;$CarShapeCopyWith<$Res> get shape;

}
/// @nodoc
class _$LiveTelemetryCopyWithImpl<$Res>
    implements $LiveTelemetryCopyWith<$Res> {
  _$LiveTelemetryCopyWithImpl(this._self, this._then);

  final LiveTelemetry _self;
  final $Res Function(LiveTelemetry) _then;

/// Create a copy of LiveTelemetry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? speedKmh = null,Object? rpm = null,Object? gear = null,Object? gas = null,Object? brake = null,Object? fuel = null,Object? maxRpm = null,Object? track = null,Object? carModel = null,Object? currentLap = null,Object? lastLap = freezed,Object? bestLap = freezed,Object? delta = null,Object? position = null,Object? completedLaps = null,Object? x = freezed,Object? z = freezed,Object? heading = freezed,Object? shape = null,Object? lapClock = null,}) {
  return _then(_self.copyWith(
speedKmh: null == speedKmh ? _self.speedKmh : speedKmh // ignore: cast_nullable_to_non_nullable
as double,rpm: null == rpm ? _self.rpm : rpm // ignore: cast_nullable_to_non_nullable
as int,gear: null == gear ? _self.gear : gear // ignore: cast_nullable_to_non_nullable
as Gear,gas: null == gas ? _self.gas : gas // ignore: cast_nullable_to_non_nullable
as double,brake: null == brake ? _self.brake : brake // ignore: cast_nullable_to_non_nullable
as double,fuel: null == fuel ? _self.fuel : fuel // ignore: cast_nullable_to_non_nullable
as double,maxRpm: null == maxRpm ? _self.maxRpm : maxRpm // ignore: cast_nullable_to_non_nullable
as int,track: null == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as String,carModel: null == carModel ? _self.carModel : carModel // ignore: cast_nullable_to_non_nullable
as String,currentLap: null == currentLap ? _self.currentLap : currentLap // ignore: cast_nullable_to_non_nullable
as Duration,lastLap: freezed == lastLap ? _self.lastLap : lastLap // ignore: cast_nullable_to_non_nullable
as Duration?,bestLap: freezed == bestLap ? _self.bestLap : bestLap // ignore: cast_nullable_to_non_nullable
as Duration?,delta: null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as Duration,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,completedLaps: null == completedLaps ? _self.completedLaps : completedLaps // ignore: cast_nullable_to_non_nullable
as int,x: freezed == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as double?,z: freezed == z ? _self.z : z // ignore: cast_nullable_to_non_nullable
as double?,heading: freezed == heading ? _self.heading : heading // ignore: cast_nullable_to_non_nullable
as double?,shape: null == shape ? _self.shape : shape // ignore: cast_nullable_to_non_nullable
as CarShape,lapClock: null == lapClock ? _self.lapClock : lapClock // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}
/// Create a copy of LiveTelemetry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearCopyWith<$Res> get gear {
  
  return $GearCopyWith<$Res>(_self.gear, (value) {
    return _then(_self.copyWith(gear: value));
  });
}/// Create a copy of LiveTelemetry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CarShapeCopyWith<$Res> get shape {
  
  return $CarShapeCopyWith<$Res>(_self.shape, (value) {
    return _then(_self.copyWith(shape: value));
  });
}
}


/// Adds pattern-matching-related methods to [LiveTelemetry].
extension LiveTelemetryPatterns on LiveTelemetry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LiveTelemetry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LiveTelemetry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LiveTelemetry value)  $default,){
final _that = this;
switch (_that) {
case _LiveTelemetry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LiveTelemetry value)?  $default,){
final _that = this;
switch (_that) {
case _LiveTelemetry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double speedKmh,  int rpm,  Gear gear,  double gas,  double brake,  double fuel,  int maxRpm,  String track,  String carModel,  Duration currentLap,  Duration? lastLap,  Duration? bestLap,  Duration delta,  int position,  int completedLaps,  double? x,  double? z,  double? heading,  CarShape shape,  Duration lapClock)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LiveTelemetry() when $default != null:
return $default(_that.speedKmh,_that.rpm,_that.gear,_that.gas,_that.brake,_that.fuel,_that.maxRpm,_that.track,_that.carModel,_that.currentLap,_that.lastLap,_that.bestLap,_that.delta,_that.position,_that.completedLaps,_that.x,_that.z,_that.heading,_that.shape,_that.lapClock);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double speedKmh,  int rpm,  Gear gear,  double gas,  double brake,  double fuel,  int maxRpm,  String track,  String carModel,  Duration currentLap,  Duration? lastLap,  Duration? bestLap,  Duration delta,  int position,  int completedLaps,  double? x,  double? z,  double? heading,  CarShape shape,  Duration lapClock)  $default,) {final _that = this;
switch (_that) {
case _LiveTelemetry():
return $default(_that.speedKmh,_that.rpm,_that.gear,_that.gas,_that.brake,_that.fuel,_that.maxRpm,_that.track,_that.carModel,_that.currentLap,_that.lastLap,_that.bestLap,_that.delta,_that.position,_that.completedLaps,_that.x,_that.z,_that.heading,_that.shape,_that.lapClock);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double speedKmh,  int rpm,  Gear gear,  double gas,  double brake,  double fuel,  int maxRpm,  String track,  String carModel,  Duration currentLap,  Duration? lastLap,  Duration? bestLap,  Duration delta,  int position,  int completedLaps,  double? x,  double? z,  double? heading,  CarShape shape,  Duration lapClock)?  $default,) {final _that = this;
switch (_that) {
case _LiveTelemetry() when $default != null:
return $default(_that.speedKmh,_that.rpm,_that.gear,_that.gas,_that.brake,_that.fuel,_that.maxRpm,_that.track,_that.carModel,_that.currentLap,_that.lastLap,_that.bestLap,_that.delta,_that.position,_that.completedLaps,_that.x,_that.z,_that.heading,_that.shape,_that.lapClock);case _:
  return null;

}
}

}

/// @nodoc


class _LiveTelemetry implements LiveTelemetry {
  const _LiveTelemetry({this.speedKmh = 0, this.rpm = 0, this.gear = const Gear.neutral(), this.gas = 0, this.brake = 0, this.fuel = 0, this.maxRpm = 0, this.track = '', this.carModel = '', this.currentLap = Duration.zero, this.lastLap, this.bestLap, this.delta = Duration.zero, this.position = 0, this.completedLaps = 0, this.x, this.z, this.heading, this.shape = const CarShape(), this.lapClock = Duration.zero});
  

/// km/h
@override@JsonKey() final  double speedKmh;
@override@JsonKey() final  int rpm;
@override@JsonKey() final  Gear gear;
/// 0..1
@override@JsonKey() final  double gas;
/// 0..1
@override@JsonKey() final  double brake;
/// litres
@override@JsonKey() final  double fuel;
/// 0 = unknown
@override@JsonKey() final  int maxRpm;
@override@JsonKey() final  String track;
@override@JsonKey() final  String carModel;
@override@JsonKey() final  Duration currentLap;
@override final  Duration? lastLap;
@override final  Duration? bestLap;
@override@JsonKey() final  Duration delta;
@override@JsonKey() final  int position;
@override@JsonKey() final  int completedLaps;
/// World position, m; null until the game reports it.
@override final  double? x;
@override final  double? z;
/// Direction of the nose, rad, clockwise from east on a north-up map.
@override final  double? heading;
@override@JsonKey() final  CarShape shape;
/// Lap time at this frame ([currentLap] comes less often).
@override@JsonKey() final  Duration lapClock;

/// Create a copy of LiveTelemetry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LiveTelemetryCopyWith<_LiveTelemetry> get copyWith => __$LiveTelemetryCopyWithImpl<_LiveTelemetry>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LiveTelemetry&&(identical(other.speedKmh, speedKmh) || other.speedKmh == speedKmh)&&(identical(other.rpm, rpm) || other.rpm == rpm)&&(identical(other.gear, gear) || other.gear == gear)&&(identical(other.gas, gas) || other.gas == gas)&&(identical(other.brake, brake) || other.brake == brake)&&(identical(other.fuel, fuel) || other.fuel == fuel)&&(identical(other.maxRpm, maxRpm) || other.maxRpm == maxRpm)&&(identical(other.track, track) || other.track == track)&&(identical(other.carModel, carModel) || other.carModel == carModel)&&(identical(other.currentLap, currentLap) || other.currentLap == currentLap)&&(identical(other.lastLap, lastLap) || other.lastLap == lastLap)&&(identical(other.bestLap, bestLap) || other.bestLap == bestLap)&&(identical(other.delta, delta) || other.delta == delta)&&(identical(other.position, position) || other.position == position)&&(identical(other.completedLaps, completedLaps) || other.completedLaps == completedLaps)&&(identical(other.x, x) || other.x == x)&&(identical(other.z, z) || other.z == z)&&(identical(other.heading, heading) || other.heading == heading)&&(identical(other.shape, shape) || other.shape == shape)&&(identical(other.lapClock, lapClock) || other.lapClock == lapClock));
}


@override
int get hashCode => Object.hashAll([runtimeType,speedKmh,rpm,gear,gas,brake,fuel,maxRpm,track,carModel,currentLap,lastLap,bestLap,delta,position,completedLaps,x,z,heading,shape,lapClock]);

@override
String toString() {
  return 'LiveTelemetry(speedKmh: $speedKmh, rpm: $rpm, gear: $gear, gas: $gas, brake: $brake, fuel: $fuel, maxRpm: $maxRpm, track: $track, carModel: $carModel, currentLap: $currentLap, lastLap: $lastLap, bestLap: $bestLap, delta: $delta, position: $position, completedLaps: $completedLaps, x: $x, z: $z, heading: $heading, shape: $shape, lapClock: $lapClock)';
}


}

/// @nodoc
abstract mixin class _$LiveTelemetryCopyWith<$Res> implements $LiveTelemetryCopyWith<$Res> {
  factory _$LiveTelemetryCopyWith(_LiveTelemetry value, $Res Function(_LiveTelemetry) _then) = __$LiveTelemetryCopyWithImpl;
@override @useResult
$Res call({
 double speedKmh, int rpm, Gear gear, double gas, double brake, double fuel, int maxRpm, String track, String carModel, Duration currentLap, Duration? lastLap, Duration? bestLap, Duration delta, int position, int completedLaps, double? x, double? z, double? heading, CarShape shape, Duration lapClock
});


@override $GearCopyWith<$Res> get gear;@override $CarShapeCopyWith<$Res> get shape;

}
/// @nodoc
class __$LiveTelemetryCopyWithImpl<$Res>
    implements _$LiveTelemetryCopyWith<$Res> {
  __$LiveTelemetryCopyWithImpl(this._self, this._then);

  final _LiveTelemetry _self;
  final $Res Function(_LiveTelemetry) _then;

/// Create a copy of LiveTelemetry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? speedKmh = null,Object? rpm = null,Object? gear = null,Object? gas = null,Object? brake = null,Object? fuel = null,Object? maxRpm = null,Object? track = null,Object? carModel = null,Object? currentLap = null,Object? lastLap = freezed,Object? bestLap = freezed,Object? delta = null,Object? position = null,Object? completedLaps = null,Object? x = freezed,Object? z = freezed,Object? heading = freezed,Object? shape = null,Object? lapClock = null,}) {
  return _then(_LiveTelemetry(
speedKmh: null == speedKmh ? _self.speedKmh : speedKmh // ignore: cast_nullable_to_non_nullable
as double,rpm: null == rpm ? _self.rpm : rpm // ignore: cast_nullable_to_non_nullable
as int,gear: null == gear ? _self.gear : gear // ignore: cast_nullable_to_non_nullable
as Gear,gas: null == gas ? _self.gas : gas // ignore: cast_nullable_to_non_nullable
as double,brake: null == brake ? _self.brake : brake // ignore: cast_nullable_to_non_nullable
as double,fuel: null == fuel ? _self.fuel : fuel // ignore: cast_nullable_to_non_nullable
as double,maxRpm: null == maxRpm ? _self.maxRpm : maxRpm // ignore: cast_nullable_to_non_nullable
as int,track: null == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as String,carModel: null == carModel ? _self.carModel : carModel // ignore: cast_nullable_to_non_nullable
as String,currentLap: null == currentLap ? _self.currentLap : currentLap // ignore: cast_nullable_to_non_nullable
as Duration,lastLap: freezed == lastLap ? _self.lastLap : lastLap // ignore: cast_nullable_to_non_nullable
as Duration?,bestLap: freezed == bestLap ? _self.bestLap : bestLap // ignore: cast_nullable_to_non_nullable
as Duration?,delta: null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as Duration,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,completedLaps: null == completedLaps ? _self.completedLaps : completedLaps // ignore: cast_nullable_to_non_nullable
as int,x: freezed == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as double?,z: freezed == z ? _self.z : z // ignore: cast_nullable_to_non_nullable
as double?,heading: freezed == heading ? _self.heading : heading // ignore: cast_nullable_to_non_nullable
as double?,shape: null == shape ? _self.shape : shape // ignore: cast_nullable_to_non_nullable
as CarShape,lapClock: null == lapClock ? _self.lapClock : lapClock // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}

/// Create a copy of LiveTelemetry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearCopyWith<$Res> get gear {
  
  return $GearCopyWith<$Res>(_self.gear, (value) {
    return _then(_self.copyWith(gear: value));
  });
}/// Create a copy of LiveTelemetry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CarShapeCopyWith<$Res> get shape {
  
  return $CarShapeCopyWith<$Res>(_self.shape, (value) {
    return _then(_self.copyWith(shape: value));
  });
}
}

// dart format on
