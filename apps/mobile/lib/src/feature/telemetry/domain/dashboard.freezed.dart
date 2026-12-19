// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Dashboard {

 LinkState get link; BridgeInfo? get bridge; SessionInfo? get session; PhysicsSample get physics; GraphicsSample get graphics;/// fuel / fuelPerLap; null while the consumption is unknown.
 double? get fuelLapsLeft;/// rpm / maxRpm, 0..1 (0 while maxRpm is unknown).
 double get rpmRatio; ShiftLight get shiftLight;
/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardCopyWith<Dashboard> get copyWith => _$DashboardCopyWithImpl<Dashboard>(this as Dashboard, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Dashboard&&(identical(other.link, link) || other.link == link)&&(identical(other.bridge, bridge) || other.bridge == bridge)&&(identical(other.session, session) || other.session == session)&&(identical(other.physics, physics) || other.physics == physics)&&(identical(other.graphics, graphics) || other.graphics == graphics)&&(identical(other.fuelLapsLeft, fuelLapsLeft) || other.fuelLapsLeft == fuelLapsLeft)&&(identical(other.rpmRatio, rpmRatio) || other.rpmRatio == rpmRatio)&&(identical(other.shiftLight, shiftLight) || other.shiftLight == shiftLight));
}


@override
int get hashCode => Object.hash(runtimeType,link,bridge,session,physics,graphics,fuelLapsLeft,rpmRatio,shiftLight);

@override
String toString() {
  return 'Dashboard(link: $link, bridge: $bridge, session: $session, physics: $physics, graphics: $graphics, fuelLapsLeft: $fuelLapsLeft, rpmRatio: $rpmRatio, shiftLight: $shiftLight)';
}


}

/// @nodoc
abstract mixin class $DashboardCopyWith<$Res>  {
  factory $DashboardCopyWith(Dashboard value, $Res Function(Dashboard) _then) = _$DashboardCopyWithImpl;
@useResult
$Res call({
 LinkState link, BridgeInfo? bridge, SessionInfo? session, PhysicsSample physics, GraphicsSample graphics, double? fuelLapsLeft, double rpmRatio, ShiftLight shiftLight
});


$LinkStateCopyWith<$Res> get link;$BridgeInfoCopyWith<$Res>? get bridge;$SessionInfoCopyWith<$Res>? get session;$PhysicsSampleCopyWith<$Res> get physics;$GraphicsSampleCopyWith<$Res> get graphics;

}
/// @nodoc
class _$DashboardCopyWithImpl<$Res>
    implements $DashboardCopyWith<$Res> {
  _$DashboardCopyWithImpl(this._self, this._then);

  final Dashboard _self;
  final $Res Function(Dashboard) _then;

/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? link = null,Object? bridge = freezed,Object? session = freezed,Object? physics = null,Object? graphics = null,Object? fuelLapsLeft = freezed,Object? rpmRatio = null,Object? shiftLight = null,}) {
  return _then(_self.copyWith(
link: null == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as LinkState,bridge: freezed == bridge ? _self.bridge : bridge // ignore: cast_nullable_to_non_nullable
as BridgeInfo?,session: freezed == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as SessionInfo?,physics: null == physics ? _self.physics : physics // ignore: cast_nullable_to_non_nullable
as PhysicsSample,graphics: null == graphics ? _self.graphics : graphics // ignore: cast_nullable_to_non_nullable
as GraphicsSample,fuelLapsLeft: freezed == fuelLapsLeft ? _self.fuelLapsLeft : fuelLapsLeft // ignore: cast_nullable_to_non_nullable
as double?,rpmRatio: null == rpmRatio ? _self.rpmRatio : rpmRatio // ignore: cast_nullable_to_non_nullable
as double,shiftLight: null == shiftLight ? _self.shiftLight : shiftLight // ignore: cast_nullable_to_non_nullable
as ShiftLight,
  ));
}
/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LinkStateCopyWith<$Res> get link {
  
  return $LinkStateCopyWith<$Res>(_self.link, (value) {
    return _then(_self.copyWith(link: value));
  });
}/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BridgeInfoCopyWith<$Res>? get bridge {
    if (_self.bridge == null) {
    return null;
  }

  return $BridgeInfoCopyWith<$Res>(_self.bridge!, (value) {
    return _then(_self.copyWith(bridge: value));
  });
}/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionInfoCopyWith<$Res>? get session {
    if (_self.session == null) {
    return null;
  }

  return $SessionInfoCopyWith<$Res>(_self.session!, (value) {
    return _then(_self.copyWith(session: value));
  });
}/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhysicsSampleCopyWith<$Res> get physics {
  
  return $PhysicsSampleCopyWith<$Res>(_self.physics, (value) {
    return _then(_self.copyWith(physics: value));
  });
}/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GraphicsSampleCopyWith<$Res> get graphics {
  
  return $GraphicsSampleCopyWith<$Res>(_self.graphics, (value) {
    return _then(_self.copyWith(graphics: value));
  });
}
}


/// Adds pattern-matching-related methods to [Dashboard].
extension DashboardPatterns on Dashboard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Dashboard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Dashboard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Dashboard value)  $default,){
final _that = this;
switch (_that) {
case _Dashboard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Dashboard value)?  $default,){
final _that = this;
switch (_that) {
case _Dashboard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LinkState link,  BridgeInfo? bridge,  SessionInfo? session,  PhysicsSample physics,  GraphicsSample graphics,  double? fuelLapsLeft,  double rpmRatio,  ShiftLight shiftLight)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Dashboard() when $default != null:
return $default(_that.link,_that.bridge,_that.session,_that.physics,_that.graphics,_that.fuelLapsLeft,_that.rpmRatio,_that.shiftLight);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LinkState link,  BridgeInfo? bridge,  SessionInfo? session,  PhysicsSample physics,  GraphicsSample graphics,  double? fuelLapsLeft,  double rpmRatio,  ShiftLight shiftLight)  $default,) {final _that = this;
switch (_that) {
case _Dashboard():
return $default(_that.link,_that.bridge,_that.session,_that.physics,_that.graphics,_that.fuelLapsLeft,_that.rpmRatio,_that.shiftLight);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LinkState link,  BridgeInfo? bridge,  SessionInfo? session,  PhysicsSample physics,  GraphicsSample graphics,  double? fuelLapsLeft,  double rpmRatio,  ShiftLight shiftLight)?  $default,) {final _that = this;
switch (_that) {
case _Dashboard() when $default != null:
return $default(_that.link,_that.bridge,_that.session,_that.physics,_that.graphics,_that.fuelLapsLeft,_that.rpmRatio,_that.shiftLight);case _:
  return null;

}
}

}

/// @nodoc


class _Dashboard extends Dashboard {
  const _Dashboard({this.link = const LinkState.idle(), this.bridge, this.session, this.physics = const PhysicsSample(), this.graphics = const GraphicsSample(), this.fuelLapsLeft, this.rpmRatio = 0, this.shiftLight = ShiftLight.off}): super._();
  

@override@JsonKey() final  LinkState link;
@override final  BridgeInfo? bridge;
@override final  SessionInfo? session;
@override@JsonKey() final  PhysicsSample physics;
@override@JsonKey() final  GraphicsSample graphics;
/// fuel / fuelPerLap; null while the consumption is unknown.
@override final  double? fuelLapsLeft;
/// rpm / maxRpm, 0..1 (0 while maxRpm is unknown).
@override@JsonKey() final  double rpmRatio;
@override@JsonKey() final  ShiftLight shiftLight;

/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardCopyWith<_Dashboard> get copyWith => __$DashboardCopyWithImpl<_Dashboard>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Dashboard&&(identical(other.link, link) || other.link == link)&&(identical(other.bridge, bridge) || other.bridge == bridge)&&(identical(other.session, session) || other.session == session)&&(identical(other.physics, physics) || other.physics == physics)&&(identical(other.graphics, graphics) || other.graphics == graphics)&&(identical(other.fuelLapsLeft, fuelLapsLeft) || other.fuelLapsLeft == fuelLapsLeft)&&(identical(other.rpmRatio, rpmRatio) || other.rpmRatio == rpmRatio)&&(identical(other.shiftLight, shiftLight) || other.shiftLight == shiftLight));
}


@override
int get hashCode => Object.hash(runtimeType,link,bridge,session,physics,graphics,fuelLapsLeft,rpmRatio,shiftLight);

@override
String toString() {
  return 'Dashboard(link: $link, bridge: $bridge, session: $session, physics: $physics, graphics: $graphics, fuelLapsLeft: $fuelLapsLeft, rpmRatio: $rpmRatio, shiftLight: $shiftLight)';
}


}

/// @nodoc
abstract mixin class _$DashboardCopyWith<$Res> implements $DashboardCopyWith<$Res> {
  factory _$DashboardCopyWith(_Dashboard value, $Res Function(_Dashboard) _then) = __$DashboardCopyWithImpl;
@override @useResult
$Res call({
 LinkState link, BridgeInfo? bridge, SessionInfo? session, PhysicsSample physics, GraphicsSample graphics, double? fuelLapsLeft, double rpmRatio, ShiftLight shiftLight
});


@override $LinkStateCopyWith<$Res> get link;@override $BridgeInfoCopyWith<$Res>? get bridge;@override $SessionInfoCopyWith<$Res>? get session;@override $PhysicsSampleCopyWith<$Res> get physics;@override $GraphicsSampleCopyWith<$Res> get graphics;

}
/// @nodoc
class __$DashboardCopyWithImpl<$Res>
    implements _$DashboardCopyWith<$Res> {
  __$DashboardCopyWithImpl(this._self, this._then);

  final _Dashboard _self;
  final $Res Function(_Dashboard) _then;

/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? link = null,Object? bridge = freezed,Object? session = freezed,Object? physics = null,Object? graphics = null,Object? fuelLapsLeft = freezed,Object? rpmRatio = null,Object? shiftLight = null,}) {
  return _then(_Dashboard(
link: null == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as LinkState,bridge: freezed == bridge ? _self.bridge : bridge // ignore: cast_nullable_to_non_nullable
as BridgeInfo?,session: freezed == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as SessionInfo?,physics: null == physics ? _self.physics : physics // ignore: cast_nullable_to_non_nullable
as PhysicsSample,graphics: null == graphics ? _self.graphics : graphics // ignore: cast_nullable_to_non_nullable
as GraphicsSample,fuelLapsLeft: freezed == fuelLapsLeft ? _self.fuelLapsLeft : fuelLapsLeft // ignore: cast_nullable_to_non_nullable
as double?,rpmRatio: null == rpmRatio ? _self.rpmRatio : rpmRatio // ignore: cast_nullable_to_non_nullable
as double,shiftLight: null == shiftLight ? _self.shiftLight : shiftLight // ignore: cast_nullable_to_non_nullable
as ShiftLight,
  ));
}

/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LinkStateCopyWith<$Res> get link {
  
  return $LinkStateCopyWith<$Res>(_self.link, (value) {
    return _then(_self.copyWith(link: value));
  });
}/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BridgeInfoCopyWith<$Res>? get bridge {
    if (_self.bridge == null) {
    return null;
  }

  return $BridgeInfoCopyWith<$Res>(_self.bridge!, (value) {
    return _then(_self.copyWith(bridge: value));
  });
}/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionInfoCopyWith<$Res>? get session {
    if (_self.session == null) {
    return null;
  }

  return $SessionInfoCopyWith<$Res>(_self.session!, (value) {
    return _then(_self.copyWith(session: value));
  });
}/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhysicsSampleCopyWith<$Res> get physics {
  
  return $PhysicsSampleCopyWith<$Res>(_self.physics, (value) {
    return _then(_self.copyWith(physics: value));
  });
}/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GraphicsSampleCopyWith<$Res> get graphics {
  
  return $GraphicsSampleCopyWith<$Res>(_self.graphics, (value) {
    return _then(_self.copyWith(graphics: value));
  });
}
}

// dart format on
