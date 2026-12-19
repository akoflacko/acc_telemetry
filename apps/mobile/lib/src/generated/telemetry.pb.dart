// This is a generated file - do not edit.
//
// Generated from telemetry.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'telemetry.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'telemetry.pbenum.dart';

enum Frame_Payload { physics, graphics, staticInfo, status, notSet }

/// Envelope for every message sent by the bridge.
class Frame extends $pb.GeneratedMessage {
  factory Frame({
    Physics? physics,
    Graphics? graphics,
    StaticInfo? staticInfo,
    BridgeStatus? status,
  }) {
    final result = Frame._();
    if (physics != null) result.physics = physics;
    if (graphics != null) result.graphics = graphics;
    if (staticInfo != null) result.staticInfo = staticInfo;
    if (status != null) result.status = status;
    return result;
  }

  Frame._();

  factory Frame.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Frame()..mergeFromBuffer(data, registry);
  factory Frame.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Frame()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, Frame_Payload> _Frame_PayloadByTag = {
    1: Frame_Payload.physics,
    2: Frame_Payload.graphics,
    3: Frame_Payload.staticInfo,
    4: Frame_Payload.status,
    0: Frame_Payload.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Frame',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'acc.telemetry.v1'),
      createEmptyInstance: Frame.$_createMessage)
    ..oo(0, [1, 2, 3, 4])
    ..aOM<Physics>(1, _omitFieldNames ? '' : 'physics', subBuilder: Physics.$_createMessage)
    ..aOM<Graphics>(2, _omitFieldNames ? '' : 'graphics', subBuilder: Graphics.$_createMessage)
    ..aOM<StaticInfo>(3, _omitFieldNames ? '' : 'staticInfo', subBuilder: StaticInfo.$_createMessage)
    ..aOM<BridgeStatus>(4, _omitFieldNames ? '' : 'status', subBuilder: BridgeStatus.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Frame clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Frame copyWith(void Function(Frame) updates) => super.copyWith((message) => updates(message as Frame)) as Frame;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Frame() / Frame.new instead')
  static Frame create() => Frame._();
  static $pb.GeneratedMessage $_createMessage() => Frame._();
  @$core.override
  Frame createEmptyInstance() => Frame._();
  @$core.pragma('dart2js:noInline')
  static Frame getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Frame>(Frame.$_createMessage);
  static Frame? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  Frame_Payload whichPayload() => _Frame_PayloadByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  void clearPayload() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  Physics get physics => $_getN(0);
  @$pb.TagNumber(1)
  set physics(Physics value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPhysics() => $_has(0);
  @$pb.TagNumber(1)
  void clearPhysics() => $_clearField(1);
  @$pb.TagNumber(1)
  Physics ensurePhysics() => $_ensure(0);

  @$pb.TagNumber(2)
  Graphics get graphics => $_getN(1);
  @$pb.TagNumber(2)
  set graphics(Graphics value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasGraphics() => $_has(1);
  @$pb.TagNumber(2)
  void clearGraphics() => $_clearField(2);
  @$pb.TagNumber(2)
  Graphics ensureGraphics() => $_ensure(1);

  @$pb.TagNumber(3)
  StaticInfo get staticInfo => $_getN(2);
  @$pb.TagNumber(3)
  set staticInfo(StaticInfo value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasStaticInfo() => $_has(2);
  @$pb.TagNumber(3)
  void clearStaticInfo() => $_clearField(3);
  @$pb.TagNumber(3)
  StaticInfo ensureStaticInfo() => $_ensure(2);

  @$pb.TagNumber(4)
  BridgeStatus get status => $_getN(3);
  @$pb.TagNumber(4)
  set status(BridgeStatus value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasStatus() => $_has(3);
  @$pb.TagNumber(4)
  void clearStatus() => $_clearField(4);
  @$pb.TagNumber(4)
  BridgeStatus ensureStatus() => $_ensure(3);
}

/// A 3D vector.
class Vector3 extends $pb.GeneratedMessage {
  factory Vector3({
    $core.double? x,
    $core.double? y,
    $core.double? z,
  }) {
    final result = Vector3._();
    if (x != null) result.x = x;
    if (y != null) result.y = y;
    if (z != null) result.z = z;
    return result;
  }

  Vector3._();

  factory Vector3.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Vector3()..mergeFromBuffer(data, registry);
  factory Vector3.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Vector3()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Vector3',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'acc.telemetry.v1'),
      createEmptyInstance: Vector3.$_createMessage)
    ..aD(1, _omitFieldNames ? '' : 'x', fieldType: $pb.PbFieldType.OF)
    ..aD(2, _omitFieldNames ? '' : 'y', fieldType: $pb.PbFieldType.OF)
    ..aD(3, _omitFieldNames ? '' : 'z', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Vector3 clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Vector3 copyWith(void Function(Vector3) updates) =>
      super.copyWith((message) => updates(message as Vector3)) as Vector3;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Vector3() / Vector3.new instead')
  static Vector3 create() => Vector3._();
  static $pb.GeneratedMessage $_createMessage() => Vector3._();
  @$core.override
  Vector3 createEmptyInstance() => Vector3._();
  @$core.pragma('dart2js:noInline')
  static Vector3 getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Vector3>(Vector3.$_createMessage);
  static Vector3? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get x => $_getN(0);
  @$pb.TagNumber(1)
  set x($core.double value) => $_setFloat(0, value);
  @$pb.TagNumber(1)
  $core.bool hasX() => $_has(0);
  @$pb.TagNumber(1)
  void clearX() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get y => $_getN(1);
  @$pb.TagNumber(2)
  set y($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasY() => $_has(1);
  @$pb.TagNumber(2)
  void clearY() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get z => $_getN(2);
  @$pb.TagNumber(3)
  set z($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasZ() => $_has(2);
  @$pb.TagNumber(3)
  void clearZ() => $_clearField(3);
}

/// One value per wheel. Order as in the shared memory: FL, FR, RL, RR.
class Wheels extends $pb.GeneratedMessage {
  factory Wheels({
    $core.double? frontLeft,
    $core.double? frontRight,
    $core.double? rearLeft,
    $core.double? rearRight,
  }) {
    final result = Wheels._();
    if (frontLeft != null) result.frontLeft = frontLeft;
    if (frontRight != null) result.frontRight = frontRight;
    if (rearLeft != null) result.rearLeft = rearLeft;
    if (rearRight != null) result.rearRight = rearRight;
    return result;
  }

  Wheels._();

  factory Wheels.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Wheels()..mergeFromBuffer(data, registry);
  factory Wheels.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Wheels()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Wheels',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'acc.telemetry.v1'),
      createEmptyInstance: Wheels.$_createMessage)
    ..aD(1, _omitFieldNames ? '' : 'frontLeft', fieldType: $pb.PbFieldType.OF)
    ..aD(2, _omitFieldNames ? '' : 'frontRight', fieldType: $pb.PbFieldType.OF)
    ..aD(3, _omitFieldNames ? '' : 'rearLeft', fieldType: $pb.PbFieldType.OF)
    ..aD(4, _omitFieldNames ? '' : 'rearRight', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Wheels clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Wheels copyWith(void Function(Wheels) updates) => super.copyWith((message) => updates(message as Wheels)) as Wheels;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Wheels() / Wheels.new instead')
  static Wheels create() => Wheels._();
  static $pb.GeneratedMessage $_createMessage() => Wheels._();
  @$core.override
  Wheels createEmptyInstance() => Wheels._();
  @$core.pragma('dart2js:noInline')
  static Wheels getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Wheels>(Wheels.$_createMessage);
  static Wheels? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get frontLeft => $_getN(0);
  @$pb.TagNumber(1)
  set frontLeft($core.double value) => $_setFloat(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFrontLeft() => $_has(0);
  @$pb.TagNumber(1)
  void clearFrontLeft() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get frontRight => $_getN(1);
  @$pb.TagNumber(2)
  set frontRight($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFrontRight() => $_has(1);
  @$pb.TagNumber(2)
  void clearFrontRight() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get rearLeft => $_getN(2);
  @$pb.TagNumber(3)
  set rearLeft($core.double value) => $_setFloat(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRearLeft() => $_has(2);
  @$pb.TagNumber(3)
  void clearRearLeft() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get rearRight => $_getN(3);
  @$pb.TagNumber(4)
  set rearRight($core.double value) => $_setFloat(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRearRight() => $_has(3);
  @$pb.TagNumber(4)
  void clearRearRight() => $_clearField(4);
}

/// World positions of the four tyre contact patches, m.
class WheelContacts extends $pb.GeneratedMessage {
  factory WheelContacts({
    Vector3? frontLeft,
    Vector3? frontRight,
    Vector3? rearLeft,
    Vector3? rearRight,
  }) {
    final result = WheelContacts._();
    if (frontLeft != null) result.frontLeft = frontLeft;
    if (frontRight != null) result.frontRight = frontRight;
    if (rearLeft != null) result.rearLeft = rearLeft;
    if (rearRight != null) result.rearRight = rearRight;
    return result;
  }

  WheelContacts._();

  factory WheelContacts.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WheelContacts()..mergeFromBuffer(data, registry);
  factory WheelContacts.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WheelContacts()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WheelContacts',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'acc.telemetry.v1'),
      createEmptyInstance: WheelContacts.$_createMessage)
    ..aOM<Vector3>(1, _omitFieldNames ? '' : 'frontLeft', subBuilder: Vector3.$_createMessage)
    ..aOM<Vector3>(2, _omitFieldNames ? '' : 'frontRight', subBuilder: Vector3.$_createMessage)
    ..aOM<Vector3>(3, _omitFieldNames ? '' : 'rearLeft', subBuilder: Vector3.$_createMessage)
    ..aOM<Vector3>(4, _omitFieldNames ? '' : 'rearRight', subBuilder: Vector3.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WheelContacts clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WheelContacts copyWith(void Function(WheelContacts) updates) =>
      super.copyWith((message) => updates(message as WheelContacts)) as WheelContacts;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WheelContacts() / WheelContacts.new instead')
  static WheelContacts create() => WheelContacts._();
  static $pb.GeneratedMessage $_createMessage() => WheelContacts._();
  @$core.override
  WheelContacts createEmptyInstance() => WheelContacts._();
  @$core.pragma('dart2js:noInline')
  static WheelContacts getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WheelContacts>(WheelContacts.$_createMessage);
  static WheelContacts? _defaultInstance;

  @$pb.TagNumber(1)
  Vector3 get frontLeft => $_getN(0);
  @$pb.TagNumber(1)
  set frontLeft(Vector3 value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasFrontLeft() => $_has(0);
  @$pb.TagNumber(1)
  void clearFrontLeft() => $_clearField(1);
  @$pb.TagNumber(1)
  Vector3 ensureFrontLeft() => $_ensure(0);

  @$pb.TagNumber(2)
  Vector3 get frontRight => $_getN(1);
  @$pb.TagNumber(2)
  set frontRight(Vector3 value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasFrontRight() => $_has(1);
  @$pb.TagNumber(2)
  void clearFrontRight() => $_clearField(2);
  @$pb.TagNumber(2)
  Vector3 ensureFrontRight() => $_ensure(1);

  @$pb.TagNumber(3)
  Vector3 get rearLeft => $_getN(2);
  @$pb.TagNumber(3)
  set rearLeft(Vector3 value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasRearLeft() => $_has(2);
  @$pb.TagNumber(3)
  void clearRearLeft() => $_clearField(3);
  @$pb.TagNumber(3)
  Vector3 ensureRearLeft() => $_ensure(2);

  @$pb.TagNumber(4)
  Vector3 get rearRight => $_getN(3);
  @$pb.TagNumber(4)
  set rearRight(Vector3 value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasRearRight() => $_has(3);
  @$pb.TagNumber(4)
  void clearRearRight() => $_clearField(4);
  @$pb.TagNumber(4)
  Vector3 ensureRearRight() => $_ensure(3);
}

/// SPageFilePhysics. Sent at 30 Hz while LIVE.
class Physics extends $pb.GeneratedMessage {
  factory Physics({
    $core.int? packetId,
    $core.double? speedKmh,
    $core.int? rpm,
    $core.int? gear,
    $core.double? gas,
    $core.double? brake,
    $core.double? fuel,
    Wheels? tyrePressure,
    Wheels? tyreCoreTemp,
    Wheels? brakeTemp,
    $core.double? tcActive,
    $core.double? absActive,
    $core.double? steerAngle,
    Vector3? accG,
    $core.double? airTemp,
    $core.double? roadTemp,
    WheelContacts? wheelContact,
  }) {
    final result = Physics._();
    if (packetId != null) result.packetId = packetId;
    if (speedKmh != null) result.speedKmh = speedKmh;
    if (rpm != null) result.rpm = rpm;
    if (gear != null) result.gear = gear;
    if (gas != null) result.gas = gas;
    if (brake != null) result.brake = brake;
    if (fuel != null) result.fuel = fuel;
    if (tyrePressure != null) result.tyrePressure = tyrePressure;
    if (tyreCoreTemp != null) result.tyreCoreTemp = tyreCoreTemp;
    if (brakeTemp != null) result.brakeTemp = brakeTemp;
    if (tcActive != null) result.tcActive = tcActive;
    if (absActive != null) result.absActive = absActive;
    if (steerAngle != null) result.steerAngle = steerAngle;
    if (accG != null) result.accG = accG;
    if (airTemp != null) result.airTemp = airTemp;
    if (roadTemp != null) result.roadTemp = roadTemp;
    if (wheelContact != null) result.wheelContact = wheelContact;
    return result;
  }

  Physics._();

  factory Physics.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Physics()..mergeFromBuffer(data, registry);
  factory Physics.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Physics()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Physics',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'acc.telemetry.v1'),
      createEmptyInstance: Physics.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'packetId')
    ..aD(2, _omitFieldNames ? '' : 'speedKmh', fieldType: $pb.PbFieldType.OF)
    ..aI(3, _omitFieldNames ? '' : 'rpm')
    ..aI(4, _omitFieldNames ? '' : 'gear', fieldType: $pb.PbFieldType.OS3)
    ..aD(5, _omitFieldNames ? '' : 'gas', fieldType: $pb.PbFieldType.OF)
    ..aD(6, _omitFieldNames ? '' : 'brake', fieldType: $pb.PbFieldType.OF)
    ..aD(7, _omitFieldNames ? '' : 'fuel', fieldType: $pb.PbFieldType.OF)
    ..aOM<Wheels>(8, _omitFieldNames ? '' : 'tyrePressure', subBuilder: Wheels.$_createMessage)
    ..aOM<Wheels>(9, _omitFieldNames ? '' : 'tyreCoreTemp', subBuilder: Wheels.$_createMessage)
    ..aOM<Wheels>(10, _omitFieldNames ? '' : 'brakeTemp', subBuilder: Wheels.$_createMessage)
    ..aD(11, _omitFieldNames ? '' : 'tcActive', fieldType: $pb.PbFieldType.OF)
    ..aD(12, _omitFieldNames ? '' : 'absActive', fieldType: $pb.PbFieldType.OF)
    ..aD(13, _omitFieldNames ? '' : 'steerAngle', fieldType: $pb.PbFieldType.OF)
    ..aOM<Vector3>(14, _omitFieldNames ? '' : 'accG', subBuilder: Vector3.$_createMessage)
    ..aD(15, _omitFieldNames ? '' : 'airTemp', fieldType: $pb.PbFieldType.OF)
    ..aD(16, _omitFieldNames ? '' : 'roadTemp', fieldType: $pb.PbFieldType.OF)
    ..aOM<WheelContacts>(17, _omitFieldNames ? '' : 'wheelContact', subBuilder: WheelContacts.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Physics clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Physics copyWith(void Function(Physics) updates) =>
      super.copyWith((message) => updates(message as Physics)) as Physics;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Physics() / Physics.new instead')
  static Physics create() => Physics._();
  static $pb.GeneratedMessage $_createMessage() => Physics._();
  @$core.override
  Physics createEmptyInstance() => Physics._();
  @$core.pragma('dart2js:noInline')
  static Physics getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Physics>(Physics.$_createMessage);
  static Physics? _defaultInstance;

  /// packetId: shared memory step counter.
  @$pb.TagNumber(1)
  $core.int get packetId => $_getIZ(0);
  @$pb.TagNumber(1)
  set packetId($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPacketId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPacketId() => $_clearField(1);

  /// speedKmh, km/h.
  @$pb.TagNumber(2)
  $core.double get speedKmh => $_getN(1);
  @$pb.TagNumber(2)
  set speedKmh($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSpeedKmh() => $_has(1);
  @$pb.TagNumber(2)
  void clearSpeedKmh() => $_clearField(2);

  /// rpms, revolutions per minute.
  @$pb.TagNumber(3)
  $core.int get rpm => $_getIZ(2);
  @$pb.TagNumber(3)
  set rpm($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRpm() => $_has(2);
  @$pb.TagNumber(3)
  void clearRpm() => $_clearField(3);

  /// gear, converted by the bridge: -1 = reverse, 0 = neutral, 1.. = gear number.
  /// (Shared memory: 0 = R, 1 = N, 2 = first.)
  @$pb.TagNumber(4)
  $core.int get gear => $_getIZ(3);
  @$pb.TagNumber(4)
  set gear($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasGear() => $_has(3);
  @$pb.TagNumber(4)
  void clearGear() => $_clearField(4);

  /// gas, throttle pedal 0.0 .. 1.0.
  @$pb.TagNumber(5)
  $core.double get gas => $_getN(4);
  @$pb.TagNumber(5)
  set gas($core.double value) => $_setFloat(4, value);
  @$pb.TagNumber(5)
  $core.bool hasGas() => $_has(4);
  @$pb.TagNumber(5)
  void clearGas() => $_clearField(5);

  /// brake, brake pedal 0.0 .. 1.0.
  @$pb.TagNumber(6)
  $core.double get brake => $_getN(5);
  @$pb.TagNumber(6)
  set brake($core.double value) => $_setFloat(5, value);
  @$pb.TagNumber(6)
  $core.bool hasBrake() => $_has(5);
  @$pb.TagNumber(6)
  void clearBrake() => $_clearField(6);

  /// fuel, fuel left, litres.
  @$pb.TagNumber(7)
  $core.double get fuel => $_getN(6);
  @$pb.TagNumber(7)
  set fuel($core.double value) => $_setFloat(6, value);
  @$pb.TagNumber(7)
  $core.bool hasFuel() => $_has(6);
  @$pb.TagNumber(7)
  void clearFuel() => $_clearField(7);

  /// wheelsPressure, tyre pressure, psi.
  @$pb.TagNumber(8)
  Wheels get tyrePressure => $_getN(7);
  @$pb.TagNumber(8)
  set tyrePressure(Wheels value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasTyrePressure() => $_has(7);
  @$pb.TagNumber(8)
  void clearTyrePressure() => $_clearField(8);
  @$pb.TagNumber(8)
  Wheels ensureTyrePressure() => $_ensure(7);

  /// tyreCoreTemperature, tyre core temperature, °C.
  @$pb.TagNumber(9)
  Wheels get tyreCoreTemp => $_getN(8);
  @$pb.TagNumber(9)
  set tyreCoreTemp(Wheels value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasTyreCoreTemp() => $_has(8);
  @$pb.TagNumber(9)
  void clearTyreCoreTemp() => $_clearField(9);
  @$pb.TagNumber(9)
  Wheels ensureTyreCoreTemp() => $_ensure(8);

  /// brakeTemp, brake disc temperature, °C.
  @$pb.TagNumber(10)
  Wheels get brakeTemp => $_getN(9);
  @$pb.TagNumber(10)
  set brakeTemp(Wheels value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasBrakeTemp() => $_has(9);
  @$pb.TagNumber(10)
  void clearBrakeTemp() => $_clearField(10);
  @$pb.TagNumber(10)
  Wheels ensureBrakeTemp() => $_ensure(9);

  /// tc, traction control intervention ("TC in action"), 0.0 = none.
  @$pb.TagNumber(11)
  $core.double get tcActive => $_getN(10);
  @$pb.TagNumber(11)
  set tcActive($core.double value) => $_setFloat(10, value);
  @$pb.TagNumber(11)
  $core.bool hasTcActive() => $_has(10);
  @$pb.TagNumber(11)
  void clearTcActive() => $_clearField(11);

  /// abs, ABS intervention ("ABS in action"), 0.0 = none.
  @$pb.TagNumber(12)
  $core.double get absActive => $_getN(11);
  @$pb.TagNumber(12)
  set absActive($core.double value) => $_setFloat(11, value);
  @$pb.TagNumber(12)
  $core.bool hasAbsActive() => $_has(11);
  @$pb.TagNumber(12)
  void clearAbsActive() => $_clearField(12);

  /// steerAngle, steering input -1.0 (left) .. 1.0 (right).
  @$pb.TagNumber(13)
  $core.double get steerAngle => $_getN(12);
  @$pb.TagNumber(13)
  set steerAngle($core.double value) => $_setFloat(12, value);
  @$pb.TagNumber(13)
  $core.bool hasSteerAngle() => $_has(12);
  @$pb.TagNumber(13)
  void clearSteerAngle() => $_clearField(13);

  /// accG, acceleration in the car frame, g: x lateral, y vertical, z longitudinal.
  @$pb.TagNumber(14)
  Vector3 get accG => $_getN(13);
  @$pb.TagNumber(14)
  set accG(Vector3 value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasAccG() => $_has(13);
  @$pb.TagNumber(14)
  void clearAccG() => $_clearField(14);
  @$pb.TagNumber(14)
  Vector3 ensureAccG() => $_ensure(13);

  /// airTemp, air temperature, °C.
  @$pb.TagNumber(15)
  $core.double get airTemp => $_getN(14);
  @$pb.TagNumber(15)
  set airTemp($core.double value) => $_setFloat(14, value);
  @$pb.TagNumber(15)
  $core.bool hasAirTemp() => $_has(14);
  @$pb.TagNumber(15)
  void clearAirTemp() => $_clearField(15);

  /// roadTemp, track temperature, °C.
  @$pb.TagNumber(16)
  $core.double get roadTemp => $_getN(15);
  @$pb.TagNumber(16)
  set roadTemp($core.double value) => $_setFloat(15, value);
  @$pb.TagNumber(16)
  $core.bool hasRoadTemp() => $_has(15);
  @$pb.TagNumber(16)
  void clearRoadTemp() => $_clearField(16);

  /// tyreContactPoint, where each tyre touches the ground, m (world). They give
  /// the direction of the nose: from the rear axle to the front axle.
  /// Absent while the game does not report them.
  @$pb.TagNumber(17)
  WheelContacts get wheelContact => $_getN(16);
  @$pb.TagNumber(17)
  set wheelContact(WheelContacts value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasWheelContact() => $_has(16);
  @$pb.TagNumber(17)
  void clearWheelContact() => $_clearField(17);
  @$pb.TagNumber(17)
  WheelContacts ensureWheelContact() => $_ensure(16);
}

/// SPageFileGraphic. Sent at 10 Hz while LIVE.
class Graphics extends $pb.GeneratedMessage {
  factory Graphics({
    $core.int? packetId,
    AccStatus? status,
    SessionType? session,
    $core.int? currentLapMs,
    $core.int? lastLapMs,
    $core.int? bestLapMs,
    $core.int? deltaLapMs,
    $core.int? position,
    $core.int? completedLaps,
    $core.double? fuelPerLap,
    FlagType? flag,
    $core.int? tcLevel,
    $core.int? absLevel,
    $core.double? normalizedCarPosition,
    $core.int? sessionIndex,
    $core.bool? deltaPositive,
    $core.bool? isValidLap,
    $core.int? currentSector,
    $core.bool? inPit,
    $core.bool? inPitLane,
    TrackGrip? trackGrip,
    RainIntensity? rainIntensity,
    Vector3? carPosition,
    $core.int? lastSectorMs,
    $core.int? sessionTimeLeftMs,
    $core.double? clockS,
  }) {
    final result = Graphics._();
    if (packetId != null) result.packetId = packetId;
    if (status != null) result.status = status;
    if (session != null) result.session = session;
    if (currentLapMs != null) result.currentLapMs = currentLapMs;
    if (lastLapMs != null) result.lastLapMs = lastLapMs;
    if (bestLapMs != null) result.bestLapMs = bestLapMs;
    if (deltaLapMs != null) result.deltaLapMs = deltaLapMs;
    if (position != null) result.position = position;
    if (completedLaps != null) result.completedLaps = completedLaps;
    if (fuelPerLap != null) result.fuelPerLap = fuelPerLap;
    if (flag != null) result.flag = flag;
    if (tcLevel != null) result.tcLevel = tcLevel;
    if (absLevel != null) result.absLevel = absLevel;
    if (normalizedCarPosition != null) result.normalizedCarPosition = normalizedCarPosition;
    if (sessionIndex != null) result.sessionIndex = sessionIndex;
    if (deltaPositive != null) result.deltaPositive = deltaPositive;
    if (isValidLap != null) result.isValidLap = isValidLap;
    if (currentSector != null) result.currentSector = currentSector;
    if (inPit != null) result.inPit = inPit;
    if (inPitLane != null) result.inPitLane = inPitLane;
    if (trackGrip != null) result.trackGrip = trackGrip;
    if (rainIntensity != null) result.rainIntensity = rainIntensity;
    if (carPosition != null) result.carPosition = carPosition;
    if (lastSectorMs != null) result.lastSectorMs = lastSectorMs;
    if (sessionTimeLeftMs != null) result.sessionTimeLeftMs = sessionTimeLeftMs;
    if (clockS != null) result.clockS = clockS;
    return result;
  }

  Graphics._();

  factory Graphics.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Graphics()..mergeFromBuffer(data, registry);
  factory Graphics.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Graphics()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Graphics',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'acc.telemetry.v1'),
      createEmptyInstance: Graphics.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'packetId')
    ..aE<AccStatus>(2, _omitFieldNames ? '' : 'status', enumValues: AccStatus.values)
    ..aE<SessionType>(3, _omitFieldNames ? '' : 'session', enumValues: SessionType.values)
    ..aI(4, _omitFieldNames ? '' : 'currentLapMs')
    ..aI(5, _omitFieldNames ? '' : 'lastLapMs')
    ..aI(6, _omitFieldNames ? '' : 'bestLapMs')
    ..aI(7, _omitFieldNames ? '' : 'deltaLapMs', fieldType: $pb.PbFieldType.OS3)
    ..aI(8, _omitFieldNames ? '' : 'position')
    ..aI(9, _omitFieldNames ? '' : 'completedLaps')
    ..aD(10, _omitFieldNames ? '' : 'fuelPerLap', fieldType: $pb.PbFieldType.OF)
    ..aE<FlagType>(11, _omitFieldNames ? '' : 'flag', enumValues: FlagType.values)
    ..aI(12, _omitFieldNames ? '' : 'tcLevel')
    ..aI(13, _omitFieldNames ? '' : 'absLevel')
    ..aD(14, _omitFieldNames ? '' : 'normalizedCarPosition', fieldType: $pb.PbFieldType.OF)
    ..aI(15, _omitFieldNames ? '' : 'sessionIndex')
    ..aOB(16, _omitFieldNames ? '' : 'deltaPositive')
    ..aOB(17, _omitFieldNames ? '' : 'isValidLap')
    ..aI(18, _omitFieldNames ? '' : 'currentSector')
    ..aOB(19, _omitFieldNames ? '' : 'inPit')
    ..aOB(20, _omitFieldNames ? '' : 'inPitLane')
    ..aE<TrackGrip>(21, _omitFieldNames ? '' : 'trackGrip', enumValues: TrackGrip.values)
    ..aE<RainIntensity>(22, _omitFieldNames ? '' : 'rainIntensity', enumValues: RainIntensity.values)
    ..aOM<Vector3>(23, _omitFieldNames ? '' : 'carPosition', subBuilder: Vector3.$_createMessage)
    ..aI(24, _omitFieldNames ? '' : 'lastSectorMs')
    ..aI(25, _omitFieldNames ? '' : 'sessionTimeLeftMs', fieldType: $pb.PbFieldType.OS3)
    ..aD(26, _omitFieldNames ? '' : 'clockS', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Graphics clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Graphics copyWith(void Function(Graphics) updates) =>
      super.copyWith((message) => updates(message as Graphics)) as Graphics;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Graphics() / Graphics.new instead')
  static Graphics create() => Graphics._();
  static $pb.GeneratedMessage $_createMessage() => Graphics._();
  @$core.override
  Graphics createEmptyInstance() => Graphics._();
  @$core.pragma('dart2js:noInline')
  static Graphics getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Graphics>(Graphics.$_createMessage);
  static Graphics? _defaultInstance;

  /// packetId: shared memory step counter.
  @$pb.TagNumber(1)
  $core.int get packetId => $_getIZ(0);
  @$pb.TagNumber(1)
  set packetId($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPacketId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPacketId() => $_clearField(1);

  /// status.
  @$pb.TagNumber(2)
  AccStatus get status => $_getN(1);
  @$pb.TagNumber(2)
  set status(AccStatus value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearStatus() => $_clearField(2);

  /// session.
  @$pb.TagNumber(3)
  SessionType get session => $_getN(2);
  @$pb.TagNumber(3)
  set session(SessionType value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSession() => $_has(2);
  @$pb.TagNumber(3)
  void clearSession() => $_clearField(3);

  /// iCurrentTime, current lap time, ms.
  @$pb.TagNumber(4)
  $core.int get currentLapMs => $_getIZ(3);
  @$pb.TagNumber(4)
  set currentLapMs($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCurrentLapMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearCurrentLapMs() => $_clearField(4);

  /// iLastTime, last lap time, ms. 0 = no lap yet.
  @$pb.TagNumber(5)
  $core.int get lastLapMs => $_getIZ(4);
  @$pb.TagNumber(5)
  set lastLapMs($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLastLapMs() => $_has(4);
  @$pb.TagNumber(5)
  void clearLastLapMs() => $_clearField(5);

  /// iBestTime, best lap time, ms. 0 = no lap yet.
  @$pb.TagNumber(6)
  $core.int get bestLapMs => $_getIZ(5);
  @$pb.TagNumber(6)
  set bestLapMs($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasBestLapMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearBestLapMs() => $_clearField(6);

  /// iDeltaLapTime, delta to the best lap, ms. Negative = faster than best.
  @$pb.TagNumber(7)
  $core.int get deltaLapMs => $_getIZ(6);
  @$pb.TagNumber(7)
  set deltaLapMs($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDeltaLapMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearDeltaLapMs() => $_clearField(7);

  /// position, race position, 1-based.
  @$pb.TagNumber(8)
  $core.int get position => $_getIZ(7);
  @$pb.TagNumber(8)
  set position($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasPosition() => $_has(7);
  @$pb.TagNumber(8)
  void clearPosition() => $_clearField(8);

  /// completedLaps, number of completed laps.
  @$pb.TagNumber(9)
  $core.int get completedLaps => $_getIZ(8);
  @$pb.TagNumber(9)
  set completedLaps($core.int value) => $_setSignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasCompletedLaps() => $_has(8);
  @$pb.TagNumber(9)
  void clearCompletedLaps() => $_clearField(9);

  /// fuelXLap, average fuel consumed per lap, litres/lap.
  @$pb.TagNumber(10)
  $core.double get fuelPerLap => $_getN(9);
  @$pb.TagNumber(10)
  set fuelPerLap($core.double value) => $_setFloat(9, value);
  @$pb.TagNumber(10)
  $core.bool hasFuelPerLap() => $_has(9);
  @$pb.TagNumber(10)
  void clearFuelPerLap() => $_clearField(10);

  /// flag.
  @$pb.TagNumber(11)
  FlagType get flag => $_getN(10);
  @$pb.TagNumber(11)
  set flag(FlagType value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasFlag() => $_has(10);
  @$pb.TagNumber(11)
  void clearFlag() => $_clearField(11);

  /// TC, traction control level (setting), 0 = off.
  @$pb.TagNumber(12)
  $core.int get tcLevel => $_getIZ(11);
  @$pb.TagNumber(12)
  set tcLevel($core.int value) => $_setSignedInt32(11, value);
  @$pb.TagNumber(12)
  $core.bool hasTcLevel() => $_has(11);
  @$pb.TagNumber(12)
  void clearTcLevel() => $_clearField(12);

  /// ABS, ABS level (setting), 0 = off.
  @$pb.TagNumber(13)
  $core.int get absLevel => $_getIZ(12);
  @$pb.TagNumber(13)
  set absLevel($core.int value) => $_setSignedInt32(12, value);
  @$pb.TagNumber(13)
  $core.bool hasAbsLevel() => $_has(12);
  @$pb.TagNumber(13)
  void clearAbsLevel() => $_clearField(13);

  /// normalizedCarPosition, position on the track spline, 0.0 .. 1.0.
  @$pb.TagNumber(14)
  $core.double get normalizedCarPosition => $_getN(13);
  @$pb.TagNumber(14)
  set normalizedCarPosition($core.double value) => $_setFloat(13, value);
  @$pb.TagNumber(14)
  $core.bool hasNormalizedCarPosition() => $_has(13);
  @$pb.TagNumber(14)
  void clearNormalizedCarPosition() => $_clearField(14);

  /// sessionIndex, index of the current session in the weekend.
  @$pb.TagNumber(15)
  $core.int get sessionIndex => $_getIZ(14);
  @$pb.TagNumber(15)
  set sessionIndex($core.int value) => $_setSignedInt32(14, value);
  @$pb.TagNumber(15)
  $core.bool hasSessionIndex() => $_has(14);
  @$pb.TagNumber(15)
  void clearSessionIndex() => $_clearField(15);

  /// isDeltaPositive: 1 when delta_lap_ms is positive (slower than best).
  @$pb.TagNumber(16)
  $core.bool get deltaPositive => $_getBF(15);
  @$pb.TagNumber(16)
  set deltaPositive($core.bool value) => $_setBool(15, value);
  @$pb.TagNumber(16)
  $core.bool hasDeltaPositive() => $_has(15);
  @$pb.TagNumber(16)
  void clearDeltaPositive() => $_clearField(16);

  /// isValidLap: false once the lap was invalidated (track limits, ...).
  @$pb.TagNumber(17)
  $core.bool get isValidLap => $_getBF(16);
  @$pb.TagNumber(17)
  set isValidLap($core.bool value) => $_setBool(16, value);
  @$pb.TagNumber(17)
  $core.bool hasIsValidLap() => $_has(16);
  @$pb.TagNumber(17)
  void clearIsValidLap() => $_clearField(17);

  /// currentSectorIndex, 0-based.
  @$pb.TagNumber(18)
  $core.int get currentSector => $_getIZ(17);
  @$pb.TagNumber(18)
  set currentSector($core.int value) => $_setSignedInt32(17, value);
  @$pb.TagNumber(18)
  $core.bool hasCurrentSector() => $_has(17);
  @$pb.TagNumber(18)
  void clearCurrentSector() => $_clearField(18);

  /// isInPit: car is in the pit box.
  @$pb.TagNumber(19)
  $core.bool get inPit => $_getBF(18);
  @$pb.TagNumber(19)
  set inPit($core.bool value) => $_setBool(18, value);
  @$pb.TagNumber(19)
  $core.bool hasInPit() => $_has(18);
  @$pb.TagNumber(19)
  void clearInPit() => $_clearField(19);

  /// isInPitLane: car is in the pit lane.
  @$pb.TagNumber(20)
  $core.bool get inPitLane => $_getBF(19);
  @$pb.TagNumber(20)
  set inPitLane($core.bool value) => $_setBool(19, value);
  @$pb.TagNumber(20)
  $core.bool hasInPitLane() => $_has(19);
  @$pb.TagNumber(20)
  void clearInPitLane() => $_clearField(20);

  /// trackGripStatus.
  @$pb.TagNumber(21)
  TrackGrip get trackGrip => $_getN(20);
  @$pb.TagNumber(21)
  set trackGrip(TrackGrip value) => $_setField(21, value);
  @$pb.TagNumber(21)
  $core.bool hasTrackGrip() => $_has(20);
  @$pb.TagNumber(21)
  void clearTrackGrip() => $_clearField(21);

  /// rainIntensity.
  @$pb.TagNumber(22)
  RainIntensity get rainIntensity => $_getN(21);
  @$pb.TagNumber(22)
  set rainIntensity(RainIntensity value) => $_setField(22, value);
  @$pb.TagNumber(22)
  $core.bool hasRainIntensity() => $_has(21);
  @$pb.TagNumber(22)
  void clearRainIntensity() => $_clearField(22);

  /// carCoordinates[i] where carID[i] == playerCarID: player car position, m (world).
  @$pb.TagNumber(23)
  Vector3 get carPosition => $_getN(22);
  @$pb.TagNumber(23)
  set carPosition(Vector3 value) => $_setField(23, value);
  @$pb.TagNumber(23)
  $core.bool hasCarPosition() => $_has(22);
  @$pb.TagNumber(23)
  void clearCarPosition() => $_clearField(23);
  @$pb.TagNumber(23)
  Vector3 ensureCarPosition() => $_ensure(22);

  /// lastSectorTime, time of the last completed sector, ms.
  @$pb.TagNumber(24)
  $core.int get lastSectorMs => $_getIZ(23);
  @$pb.TagNumber(24)
  set lastSectorMs($core.int value) => $_setSignedInt32(23, value);
  @$pb.TagNumber(24)
  $core.bool hasLastSectorMs() => $_has(23);
  @$pb.TagNumber(24)
  void clearLastSectorMs() => $_clearField(24);

  /// sessionTimeLeft, ms; negative = not timed.
  @$pb.TagNumber(25)
  $core.int get sessionTimeLeftMs => $_getIZ(24);
  @$pb.TagNumber(25)
  set sessionTimeLeftMs($core.int value) => $_setSignedInt32(24, value);
  @$pb.TagNumber(25)
  $core.bool hasSessionTimeLeftMs() => $_has(24);
  @$pb.TagNumber(25)
  void clearSessionTimeLeftMs() => $_clearField(25);

  /// Clock, time of day, s since midnight.
  @$pb.TagNumber(26)
  $core.double get clockS => $_getN(25);
  @$pb.TagNumber(26)
  set clockS($core.double value) => $_setFloat(25, value);
  @$pb.TagNumber(26)
  $core.bool hasClockS() => $_has(25);
  @$pb.TagNumber(26)
  void clearClockS() => $_clearField(26);
}

/// SPageFileStatic. Sent once when a client connects and on every session change.
class StaticInfo extends $pb.GeneratedMessage {
  factory StaticInfo({
    $core.String? smVersion,
    $core.String? carModel,
    $core.String? track,
    $core.int? maxRpm,
    $core.double? maxFuel,
    $core.int? sectorCount,
  }) {
    final result = StaticInfo._();
    if (smVersion != null) result.smVersion = smVersion;
    if (carModel != null) result.carModel = carModel;
    if (track != null) result.track = track;
    if (maxRpm != null) result.maxRpm = maxRpm;
    if (maxFuel != null) result.maxFuel = maxFuel;
    if (sectorCount != null) result.sectorCount = sectorCount;
    return result;
  }

  StaticInfo._();

  factory StaticInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StaticInfo()..mergeFromBuffer(data, registry);
  factory StaticInfo.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StaticInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'StaticInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'acc.telemetry.v1'),
      createEmptyInstance: StaticInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'smVersion')
    ..aOS(2, _omitFieldNames ? '' : 'carModel')
    ..aOS(3, _omitFieldNames ? '' : 'track')
    ..aI(4, _omitFieldNames ? '' : 'maxRpm')
    ..aD(5, _omitFieldNames ? '' : 'maxFuel', fieldType: $pb.PbFieldType.OF)
    ..aI(6, _omitFieldNames ? '' : 'sectorCount')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StaticInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StaticInfo copyWith(void Function(StaticInfo) updates) =>
      super.copyWith((message) => updates(message as StaticInfo)) as StaticInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use StaticInfo() / StaticInfo.new instead')
  static StaticInfo create() => StaticInfo._();
  static $pb.GeneratedMessage $_createMessage() => StaticInfo._();
  @$core.override
  StaticInfo createEmptyInstance() => StaticInfo._();
  @$core.pragma('dart2js:noInline')
  static StaticInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StaticInfo>(StaticInfo.$_createMessage);
  static StaticInfo? _defaultInstance;

  /// smVersion, shared memory version string.
  @$pb.TagNumber(1)
  $core.String get smVersion => $_getSZ(0);
  @$pb.TagNumber(1)
  set smVersion($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSmVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearSmVersion() => $_clearField(1);

  /// carModel, car model id, e.g. "porsche_991ii_gt3_r".
  @$pb.TagNumber(2)
  $core.String get carModel => $_getSZ(1);
  @$pb.TagNumber(2)
  set carModel($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCarModel() => $_has(1);
  @$pb.TagNumber(2)
  void clearCarModel() => $_clearField(2);

  /// track, track id, e.g. "monza".
  @$pb.TagNumber(3)
  $core.String get track => $_getSZ(2);
  @$pb.TagNumber(3)
  set track($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTrack() => $_has(2);
  @$pb.TagNumber(3)
  void clearTrack() => $_clearField(3);

  /// maxRpm, engine rev limit, rpm.
  @$pb.TagNumber(4)
  $core.int get maxRpm => $_getIZ(3);
  @$pb.TagNumber(4)
  set maxRpm($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMaxRpm() => $_has(3);
  @$pb.TagNumber(4)
  void clearMaxRpm() => $_clearField(4);

  /// maxFuel, fuel tank capacity, litres.
  @$pb.TagNumber(5)
  $core.double get maxFuel => $_getN(4);
  @$pb.TagNumber(5)
  set maxFuel($core.double value) => $_setFloat(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMaxFuel() => $_has(4);
  @$pb.TagNumber(5)
  void clearMaxFuel() => $_clearField(5);

  /// sectorCount.
  @$pb.TagNumber(6)
  $core.int get sectorCount => $_getIZ(5);
  @$pb.TagNumber(6)
  set sectorCount($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSectorCount() => $_has(5);
  @$pb.TagNumber(6)
  void clearSectorCount() => $_clearField(6);
}

/// State of the bridge. Sent on every change, to every new client, and once per
/// second while not LIVE.
class BridgeStatus extends $pb.GeneratedMessage {
  factory BridgeStatus({
    BridgeState? state,
    AccStatus? accStatus,
    $core.bool? mock,
    ProtocolVersion? protocolVersion,
    $core.String? bridgeVersion,
    $core.String? message,
  }) {
    final result = BridgeStatus._();
    if (state != null) result.state = state;
    if (accStatus != null) result.accStatus = accStatus;
    if (mock != null) result.mock = mock;
    if (protocolVersion != null) result.protocolVersion = protocolVersion;
    if (bridgeVersion != null) result.bridgeVersion = bridgeVersion;
    if (message != null) result.message = message;
    return result;
  }

  BridgeStatus._();

  factory BridgeStatus.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BridgeStatus()..mergeFromBuffer(data, registry);
  factory BridgeStatus.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BridgeStatus()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'BridgeStatus',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'acc.telemetry.v1'),
      createEmptyInstance: BridgeStatus.$_createMessage)
    ..aE<BridgeState>(1, _omitFieldNames ? '' : 'state', enumValues: BridgeState.values)
    ..aE<AccStatus>(2, _omitFieldNames ? '' : 'accStatus', enumValues: AccStatus.values)
    ..aOB(3, _omitFieldNames ? '' : 'mock')
    ..aE<ProtocolVersion>(4, _omitFieldNames ? '' : 'protocolVersion', enumValues: ProtocolVersion.values)
    ..aOS(5, _omitFieldNames ? '' : 'bridgeVersion')
    ..aOS(6, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BridgeStatus clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BridgeStatus copyWith(void Function(BridgeStatus) updates) =>
      super.copyWith((message) => updates(message as BridgeStatus)) as BridgeStatus;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BridgeStatus() / BridgeStatus.new instead')
  static BridgeStatus create() => BridgeStatus._();
  static $pb.GeneratedMessage $_createMessage() => BridgeStatus._();
  @$core.override
  BridgeStatus createEmptyInstance() => BridgeStatus._();
  @$core.pragma('dart2js:noInline')
  static BridgeStatus getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BridgeStatus>(BridgeStatus.$_createMessage);
  static BridgeStatus? _defaultInstance;

  @$pb.TagNumber(1)
  BridgeState get state => $_getN(0);
  @$pb.TagNumber(1)
  set state(BridgeState value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasState() => $_has(0);
  @$pb.TagNumber(1)
  void clearState() => $_clearField(1);

  /// Last known ACC status; UNSPECIFIED while the game is not running.
  @$pb.TagNumber(2)
  AccStatus get accStatus => $_getN(1);
  @$pb.TagNumber(2)
  set accStatus(AccStatus value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasAccStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearAccStatus() => $_clearField(2);

  /// True when the bridge runs with --mock.
  @$pb.TagNumber(3)
  $core.bool get mock => $_getBF(2);
  @$pb.TagNumber(3)
  set mock($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMock() => $_has(2);
  @$pb.TagNumber(3)
  void clearMock() => $_clearField(3);

  /// ProtocolVersion the bridge speaks.
  @$pb.TagNumber(4)
  ProtocolVersion get protocolVersion => $_getN(3);
  @$pb.TagNumber(4)
  set protocolVersion(ProtocolVersion value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasProtocolVersion() => $_has(3);
  @$pb.TagNumber(4)
  void clearProtocolVersion() => $_clearField(4);

  /// Bridge version, semver, e.g. "0.1.0".
  @$pb.TagNumber(5)
  $core.String get bridgeVersion => $_getSZ(4);
  @$pb.TagNumber(5)
  set bridgeVersion($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBridgeVersion() => $_has(4);
  @$pb.TagNumber(5)
  void clearBridgeVersion() => $_clearField(5);

  /// Human readable details, e.g. the last shared memory error. May be empty.
  @$pb.TagNumber(6)
  $core.String get message => $_getSZ(5);
  @$pb.TagNumber(6)
  set message($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasMessage() => $_has(5);
  @$pb.TagNumber(6)
  void clearMessage() => $_clearField(6);
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
