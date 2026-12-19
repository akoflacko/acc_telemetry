// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'telemetry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LinkState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LinkState()';
}


}

/// @nodoc
class $LinkStateCopyWith<$Res>  {
$LinkStateCopyWith(LinkState _, $Res Function(LinkState) __);
}


/// Adds pattern-matching-related methods to [LinkState].
extension LinkStatePatterns on LinkState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LinkIdle value)?  idle,TResult Function( LinkConnecting value)?  connecting,TResult Function( LinkConnected value)?  connected,TResult Function( LinkReconnecting value)?  reconnecting,TResult Function( LinkSuspended value)?  suspended,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LinkIdle() when idle != null:
return idle(_that);case LinkConnecting() when connecting != null:
return connecting(_that);case LinkConnected() when connected != null:
return connected(_that);case LinkReconnecting() when reconnecting != null:
return reconnecting(_that);case LinkSuspended() when suspended != null:
return suspended(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LinkIdle value)  idle,required TResult Function( LinkConnecting value)  connecting,required TResult Function( LinkConnected value)  connected,required TResult Function( LinkReconnecting value)  reconnecting,required TResult Function( LinkSuspended value)  suspended,}){
final _that = this;
switch (_that) {
case LinkIdle():
return idle(_that);case LinkConnecting():
return connecting(_that);case LinkConnected():
return connected(_that);case LinkReconnecting():
return reconnecting(_that);case LinkSuspended():
return suspended(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LinkIdle value)?  idle,TResult? Function( LinkConnecting value)?  connecting,TResult? Function( LinkConnected value)?  connected,TResult? Function( LinkReconnecting value)?  reconnecting,TResult? Function( LinkSuspended value)?  suspended,}){
final _that = this;
switch (_that) {
case LinkIdle() when idle != null:
return idle(_that);case LinkConnecting() when connecting != null:
return connecting(_that);case LinkConnected() when connected != null:
return connected(_that);case LinkReconnecting() when reconnecting != null:
return reconnecting(_that);case LinkSuspended() when suspended != null:
return suspended(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String? reason)?  idle,TResult Function( int attempt)?  connecting,TResult Function()?  connected,TResult Function( int attempt,  Duration delay,  String reason)?  reconnecting,TResult Function()?  suspended,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LinkIdle() when idle != null:
return idle(_that.reason);case LinkConnecting() when connecting != null:
return connecting(_that.attempt);case LinkConnected() when connected != null:
return connected();case LinkReconnecting() when reconnecting != null:
return reconnecting(_that.attempt,_that.delay,_that.reason);case LinkSuspended() when suspended != null:
return suspended();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String? reason)  idle,required TResult Function( int attempt)  connecting,required TResult Function()  connected,required TResult Function( int attempt,  Duration delay,  String reason)  reconnecting,required TResult Function()  suspended,}) {final _that = this;
switch (_that) {
case LinkIdle():
return idle(_that.reason);case LinkConnecting():
return connecting(_that.attempt);case LinkConnected():
return connected();case LinkReconnecting():
return reconnecting(_that.attempt,_that.delay,_that.reason);case LinkSuspended():
return suspended();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String? reason)?  idle,TResult? Function( int attempt)?  connecting,TResult? Function()?  connected,TResult? Function( int attempt,  Duration delay,  String reason)?  reconnecting,TResult? Function()?  suspended,}) {final _that = this;
switch (_that) {
case LinkIdle() when idle != null:
return idle(_that.reason);case LinkConnecting() when connecting != null:
return connecting(_that.attempt);case LinkConnected() when connected != null:
return connected();case LinkReconnecting() when reconnecting != null:
return reconnecting(_that.attempt,_that.delay,_that.reason);case LinkSuspended() when suspended != null:
return suspended();case _:
  return null;

}
}

}

/// @nodoc


class LinkIdle extends LinkState {
  const LinkIdle({this.reason}): super._();
  

 final  String? reason;

/// Create a copy of LinkState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LinkIdleCopyWith<LinkIdle> get copyWith => _$LinkIdleCopyWithImpl<LinkIdle>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkIdle&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'LinkState.idle(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $LinkIdleCopyWith<$Res> implements $LinkStateCopyWith<$Res> {
  factory $LinkIdleCopyWith(LinkIdle value, $Res Function(LinkIdle) _then) = _$LinkIdleCopyWithImpl;
@useResult
$Res call({
 String? reason
});




}
/// @nodoc
class _$LinkIdleCopyWithImpl<$Res>
    implements $LinkIdleCopyWith<$Res> {
  _$LinkIdleCopyWithImpl(this._self, this._then);

  final LinkIdle _self;
  final $Res Function(LinkIdle) _then;

/// Create a copy of LinkState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = freezed,}) {
  return _then(LinkIdle(
reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class LinkConnecting extends LinkState {
  const LinkConnecting({required this.attempt}): super._();
  

 final  int attempt;

/// Create a copy of LinkState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LinkConnectingCopyWith<LinkConnecting> get copyWith => _$LinkConnectingCopyWithImpl<LinkConnecting>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkConnecting&&(identical(other.attempt, attempt) || other.attempt == attempt));
}


@override
int get hashCode => Object.hash(runtimeType,attempt);

@override
String toString() {
  return 'LinkState.connecting(attempt: $attempt)';
}


}

/// @nodoc
abstract mixin class $LinkConnectingCopyWith<$Res> implements $LinkStateCopyWith<$Res> {
  factory $LinkConnectingCopyWith(LinkConnecting value, $Res Function(LinkConnecting) _then) = _$LinkConnectingCopyWithImpl;
@useResult
$Res call({
 int attempt
});




}
/// @nodoc
class _$LinkConnectingCopyWithImpl<$Res>
    implements $LinkConnectingCopyWith<$Res> {
  _$LinkConnectingCopyWithImpl(this._self, this._then);

  final LinkConnecting _self;
  final $Res Function(LinkConnecting) _then;

/// Create a copy of LinkState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? attempt = null,}) {
  return _then(LinkConnecting(
attempt: null == attempt ? _self.attempt : attempt // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class LinkConnected extends LinkState {
  const LinkConnected(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkConnected);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LinkState.connected()';
}


}




/// @nodoc


class LinkReconnecting extends LinkState {
  const LinkReconnecting({required this.attempt, required this.delay, required this.reason}): super._();
  

 final  int attempt;
 final  Duration delay;
 final  String reason;

/// Create a copy of LinkState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LinkReconnectingCopyWith<LinkReconnecting> get copyWith => _$LinkReconnectingCopyWithImpl<LinkReconnecting>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkReconnecting&&(identical(other.attempt, attempt) || other.attempt == attempt)&&(identical(other.delay, delay) || other.delay == delay)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,attempt,delay,reason);

@override
String toString() {
  return 'LinkState.reconnecting(attempt: $attempt, delay: $delay, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $LinkReconnectingCopyWith<$Res> implements $LinkStateCopyWith<$Res> {
  factory $LinkReconnectingCopyWith(LinkReconnecting value, $Res Function(LinkReconnecting) _then) = _$LinkReconnectingCopyWithImpl;
@useResult
$Res call({
 int attempt, Duration delay, String reason
});




}
/// @nodoc
class _$LinkReconnectingCopyWithImpl<$Res>
    implements $LinkReconnectingCopyWith<$Res> {
  _$LinkReconnectingCopyWithImpl(this._self, this._then);

  final LinkReconnecting _self;
  final $Res Function(LinkReconnecting) _then;

/// Create a copy of LinkState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? attempt = null,Object? delay = null,Object? reason = null,}) {
  return _then(LinkReconnecting(
attempt: null == attempt ? _self.attempt : attempt // ignore: cast_nullable_to_non_nullable
as int,delay: null == delay ? _self.delay : delay // ignore: cast_nullable_to_non_nullable
as Duration,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LinkSuspended extends LinkState {
  const LinkSuspended(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkSuspended);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LinkState.suspended()';
}


}




// dart format on
