// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'engine_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EngineViewState {

 EngineStatus get status;/// null until live data arrived.
 LiveTelemetry? get live;/// A start/stop failure to show once.
 String? get error;
/// Create a copy of EngineViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EngineViewStateCopyWith<EngineViewState> get copyWith => _$EngineViewStateCopyWithImpl<EngineViewState>(this as EngineViewState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EngineViewState&&(identical(other.status, status) || other.status == status)&&(identical(other.live, live) || other.live == live)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,status,live,error);

@override
String toString() {
  return 'EngineViewState(status: $status, live: $live, error: $error)';
}


}

/// @nodoc
abstract mixin class $EngineViewStateCopyWith<$Res>  {
  factory $EngineViewStateCopyWith(EngineViewState value, $Res Function(EngineViewState) _then) = _$EngineViewStateCopyWithImpl;
@useResult
$Res call({
 EngineStatus status, LiveTelemetry? live, String? error
});


$EngineStatusCopyWith<$Res> get status;$LiveTelemetryCopyWith<$Res>? get live;

}
/// @nodoc
class _$EngineViewStateCopyWithImpl<$Res>
    implements $EngineViewStateCopyWith<$Res> {
  _$EngineViewStateCopyWithImpl(this._self, this._then);

  final EngineViewState _self;
  final $Res Function(EngineViewState) _then;

/// Create a copy of EngineViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? live = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EngineStatus,live: freezed == live ? _self.live : live // ignore: cast_nullable_to_non_nullable
as LiveTelemetry?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of EngineViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EngineStatusCopyWith<$Res> get status {
  
  return $EngineStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}/// Create a copy of EngineViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LiveTelemetryCopyWith<$Res>? get live {
    if (_self.live == null) {
    return null;
  }

  return $LiveTelemetryCopyWith<$Res>(_self.live!, (value) {
    return _then(_self.copyWith(live: value));
  });
}
}


/// Adds pattern-matching-related methods to [EngineViewState].
extension EngineViewStatePatterns on EngineViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EngineViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EngineViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EngineViewState value)  $default,){
final _that = this;
switch (_that) {
case _EngineViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EngineViewState value)?  $default,){
final _that = this;
switch (_that) {
case _EngineViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EngineStatus status,  LiveTelemetry? live,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EngineViewState() when $default != null:
return $default(_that.status,_that.live,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EngineStatus status,  LiveTelemetry? live,  String? error)  $default,) {final _that = this;
switch (_that) {
case _EngineViewState():
return $default(_that.status,_that.live,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EngineStatus status,  LiveTelemetry? live,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _EngineViewState() when $default != null:
return $default(_that.status,_that.live,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _EngineViewState implements EngineViewState {
  const _EngineViewState({this.status = const EngineStatus(), this.live, this.error});
  

@override@JsonKey() final  EngineStatus status;
/// null until live data arrived.
@override final  LiveTelemetry? live;
/// A start/stop failure to show once.
@override final  String? error;

/// Create a copy of EngineViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EngineViewStateCopyWith<_EngineViewState> get copyWith => __$EngineViewStateCopyWithImpl<_EngineViewState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EngineViewState&&(identical(other.status, status) || other.status == status)&&(identical(other.live, live) || other.live == live)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,status,live,error);

@override
String toString() {
  return 'EngineViewState(status: $status, live: $live, error: $error)';
}


}

/// @nodoc
abstract mixin class _$EngineViewStateCopyWith<$Res> implements $EngineViewStateCopyWith<$Res> {
  factory _$EngineViewStateCopyWith(_EngineViewState value, $Res Function(_EngineViewState) _then) = __$EngineViewStateCopyWithImpl;
@override @useResult
$Res call({
 EngineStatus status, LiveTelemetry? live, String? error
});


@override $EngineStatusCopyWith<$Res> get status;@override $LiveTelemetryCopyWith<$Res>? get live;

}
/// @nodoc
class __$EngineViewStateCopyWithImpl<$Res>
    implements _$EngineViewStateCopyWith<$Res> {
  __$EngineViewStateCopyWithImpl(this._self, this._then);

  final _EngineViewState _self;
  final $Res Function(_EngineViewState) _then;

/// Create a copy of EngineViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? live = freezed,Object? error = freezed,}) {
  return _then(_EngineViewState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EngineStatus,live: freezed == live ? _self.live : live // ignore: cast_nullable_to_non_nullable
as LiveTelemetry?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of EngineViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EngineStatusCopyWith<$Res> get status {
  
  return $EngineStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}/// Create a copy of EngineViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LiveTelemetryCopyWith<$Res>? get live {
    if (_self.live == null) {
    return null;
  }

  return $LiveTelemetryCopyWith<$Res>(_self.live!, (value) {
    return _then(_self.copyWith(live: value));
  });
}
}

// dart format on
