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

/// Bumped when messages gain fields the client may want to know about.
/// Sent in BridgeStatus.protocol_version.
class ProtocolVersion extends $pb.ProtobufEnum {
  static const ProtocolVersion PROTOCOL_VERSION_UNSPECIFIED = ProtocolVersion._(
      0, _omitEnumNames ? '' : 'PROTOCOL_VERSION_UNSPECIFIED');
  static const ProtocolVersion PROTOCOL_VERSION_CURRENT =
      ProtocolVersion._(1, _omitEnumNames ? '' : 'PROTOCOL_VERSION_CURRENT');

  static const $core.List<ProtocolVersion> values = <ProtocolVersion>[
    PROTOCOL_VERSION_UNSPECIFIED,
    PROTOCOL_VERSION_CURRENT,
  ];

  static final $core.List<ProtocolVersion?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static ProtocolVersion? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ProtocolVersion._(super.value, super.name);
}

/// ACC_STATUS from the shared memory, shifted by one so that 0 stays UNSPECIFIED.
class AccStatus extends $pb.ProtobufEnum {
  static const AccStatus ACC_STATUS_UNSPECIFIED =
      AccStatus._(0, _omitEnumNames ? '' : 'ACC_STATUS_UNSPECIFIED');
  static const AccStatus ACC_STATUS_OFF =
      AccStatus._(1, _omitEnumNames ? '' : 'ACC_STATUS_OFF');
  static const AccStatus ACC_STATUS_REPLAY =
      AccStatus._(2, _omitEnumNames ? '' : 'ACC_STATUS_REPLAY');
  static const AccStatus ACC_STATUS_LIVE =
      AccStatus._(3, _omitEnumNames ? '' : 'ACC_STATUS_LIVE');
  static const AccStatus ACC_STATUS_PAUSE =
      AccStatus._(4, _omitEnumNames ? '' : 'ACC_STATUS_PAUSE');

  static const $core.List<AccStatus> values = <AccStatus>[
    ACC_STATUS_UNSPECIFIED,
    ACC_STATUS_OFF,
    ACC_STATUS_REPLAY,
    ACC_STATUS_LIVE,
    ACC_STATUS_PAUSE,
  ];

  static final $core.List<AccStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static AccStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AccStatus._(super.value, super.name);
}

/// ACC_SESSION_TYPE from the shared memory.
class SessionType extends $pb.ProtobufEnum {
  static const SessionType SESSION_TYPE_UNSPECIFIED =
      SessionType._(0, _omitEnumNames ? '' : 'SESSION_TYPE_UNSPECIFIED');
  static const SessionType SESSION_TYPE_UNKNOWN =
      SessionType._(1, _omitEnumNames ? '' : 'SESSION_TYPE_UNKNOWN');
  static const SessionType SESSION_TYPE_PRACTICE =
      SessionType._(2, _omitEnumNames ? '' : 'SESSION_TYPE_PRACTICE');
  static const SessionType SESSION_TYPE_QUALIFY =
      SessionType._(3, _omitEnumNames ? '' : 'SESSION_TYPE_QUALIFY');
  static const SessionType SESSION_TYPE_RACE =
      SessionType._(4, _omitEnumNames ? '' : 'SESSION_TYPE_RACE');
  static const SessionType SESSION_TYPE_HOTLAP =
      SessionType._(5, _omitEnumNames ? '' : 'SESSION_TYPE_HOTLAP');
  static const SessionType SESSION_TYPE_TIME_ATTACK =
      SessionType._(6, _omitEnumNames ? '' : 'SESSION_TYPE_TIME_ATTACK');
  static const SessionType SESSION_TYPE_DRIFT =
      SessionType._(7, _omitEnumNames ? '' : 'SESSION_TYPE_DRIFT');
  static const SessionType SESSION_TYPE_DRAG =
      SessionType._(8, _omitEnumNames ? '' : 'SESSION_TYPE_DRAG');
  static const SessionType SESSION_TYPE_HOTSTINT =
      SessionType._(9, _omitEnumNames ? '' : 'SESSION_TYPE_HOTSTINT');
  static const SessionType SESSION_TYPE_HOTSTINT_SUPERPOLE = SessionType._(
      10, _omitEnumNames ? '' : 'SESSION_TYPE_HOTSTINT_SUPERPOLE');

  static const $core.List<SessionType> values = <SessionType>[
    SESSION_TYPE_UNSPECIFIED,
    SESSION_TYPE_UNKNOWN,
    SESSION_TYPE_PRACTICE,
    SESSION_TYPE_QUALIFY,
    SESSION_TYPE_RACE,
    SESSION_TYPE_HOTLAP,
    SESSION_TYPE_TIME_ATTACK,
    SESSION_TYPE_DRIFT,
    SESSION_TYPE_DRAG,
    SESSION_TYPE_HOTSTINT,
    SESSION_TYPE_HOTSTINT_SUPERPOLE,
  ];

  static final $core.List<SessionType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 10);
  static SessionType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SessionType._(super.value, super.name);
}

/// ACC_FLAG_TYPE from the shared memory.
class FlagType extends $pb.ProtobufEnum {
  static const FlagType FLAG_TYPE_UNSPECIFIED =
      FlagType._(0, _omitEnumNames ? '' : 'FLAG_TYPE_UNSPECIFIED');
  static const FlagType FLAG_TYPE_NONE =
      FlagType._(1, _omitEnumNames ? '' : 'FLAG_TYPE_NONE');
  static const FlagType FLAG_TYPE_BLUE =
      FlagType._(2, _omitEnumNames ? '' : 'FLAG_TYPE_BLUE');
  static const FlagType FLAG_TYPE_YELLOW =
      FlagType._(3, _omitEnumNames ? '' : 'FLAG_TYPE_YELLOW');
  static const FlagType FLAG_TYPE_BLACK =
      FlagType._(4, _omitEnumNames ? '' : 'FLAG_TYPE_BLACK');
  static const FlagType FLAG_TYPE_WHITE =
      FlagType._(5, _omitEnumNames ? '' : 'FLAG_TYPE_WHITE');
  static const FlagType FLAG_TYPE_CHECKERED =
      FlagType._(6, _omitEnumNames ? '' : 'FLAG_TYPE_CHECKERED');
  static const FlagType FLAG_TYPE_PENALTY =
      FlagType._(7, _omitEnumNames ? '' : 'FLAG_TYPE_PENALTY');
  static const FlagType FLAG_TYPE_GREEN =
      FlagType._(8, _omitEnumNames ? '' : 'FLAG_TYPE_GREEN');
  static const FlagType FLAG_TYPE_ORANGE =
      FlagType._(9, _omitEnumNames ? '' : 'FLAG_TYPE_ORANGE');

  static const $core.List<FlagType> values = <FlagType>[
    FLAG_TYPE_UNSPECIFIED,
    FLAG_TYPE_NONE,
    FLAG_TYPE_BLUE,
    FLAG_TYPE_YELLOW,
    FLAG_TYPE_BLACK,
    FLAG_TYPE_WHITE,
    FLAG_TYPE_CHECKERED,
    FLAG_TYPE_PENALTY,
    FLAG_TYPE_GREEN,
    FLAG_TYPE_ORANGE,
  ];

  static final $core.List<FlagType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 9);
  static FlagType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const FlagType._(super.value, super.name);
}

/// ACC_TRACK_GRIP_STATUS from the shared memory.
class TrackGrip extends $pb.ProtobufEnum {
  static const TrackGrip TRACK_GRIP_UNSPECIFIED =
      TrackGrip._(0, _omitEnumNames ? '' : 'TRACK_GRIP_UNSPECIFIED');
  static const TrackGrip TRACK_GRIP_GREEN =
      TrackGrip._(1, _omitEnumNames ? '' : 'TRACK_GRIP_GREEN');
  static const TrackGrip TRACK_GRIP_FAST =
      TrackGrip._(2, _omitEnumNames ? '' : 'TRACK_GRIP_FAST');
  static const TrackGrip TRACK_GRIP_OPTIMUM =
      TrackGrip._(3, _omitEnumNames ? '' : 'TRACK_GRIP_OPTIMUM');
  static const TrackGrip TRACK_GRIP_GREASY =
      TrackGrip._(4, _omitEnumNames ? '' : 'TRACK_GRIP_GREASY');
  static const TrackGrip TRACK_GRIP_DAMP =
      TrackGrip._(5, _omitEnumNames ? '' : 'TRACK_GRIP_DAMP');
  static const TrackGrip TRACK_GRIP_WET =
      TrackGrip._(6, _omitEnumNames ? '' : 'TRACK_GRIP_WET');
  static const TrackGrip TRACK_GRIP_FLOODED =
      TrackGrip._(7, _omitEnumNames ? '' : 'TRACK_GRIP_FLOODED');

  static const $core.List<TrackGrip> values = <TrackGrip>[
    TRACK_GRIP_UNSPECIFIED,
    TRACK_GRIP_GREEN,
    TRACK_GRIP_FAST,
    TRACK_GRIP_OPTIMUM,
    TRACK_GRIP_GREASY,
    TRACK_GRIP_DAMP,
    TRACK_GRIP_WET,
    TRACK_GRIP_FLOODED,
  ];

  static final $core.List<TrackGrip?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 7);
  static TrackGrip? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TrackGrip._(super.value, super.name);
}

/// ACC_RAIN_INTENSITY from the shared memory.
class RainIntensity extends $pb.ProtobufEnum {
  static const RainIntensity RAIN_INTENSITY_UNSPECIFIED =
      RainIntensity._(0, _omitEnumNames ? '' : 'RAIN_INTENSITY_UNSPECIFIED');
  static const RainIntensity RAIN_INTENSITY_NONE =
      RainIntensity._(1, _omitEnumNames ? '' : 'RAIN_INTENSITY_NONE');
  static const RainIntensity RAIN_INTENSITY_DRIZZLE =
      RainIntensity._(2, _omitEnumNames ? '' : 'RAIN_INTENSITY_DRIZZLE');
  static const RainIntensity RAIN_INTENSITY_LIGHT =
      RainIntensity._(3, _omitEnumNames ? '' : 'RAIN_INTENSITY_LIGHT');
  static const RainIntensity RAIN_INTENSITY_MEDIUM =
      RainIntensity._(4, _omitEnumNames ? '' : 'RAIN_INTENSITY_MEDIUM');
  static const RainIntensity RAIN_INTENSITY_HEAVY =
      RainIntensity._(5, _omitEnumNames ? '' : 'RAIN_INTENSITY_HEAVY');
  static const RainIntensity RAIN_INTENSITY_THUNDERSTORM =
      RainIntensity._(6, _omitEnumNames ? '' : 'RAIN_INTENSITY_THUNDERSTORM');

  static const $core.List<RainIntensity> values = <RainIntensity>[
    RAIN_INTENSITY_UNSPECIFIED,
    RAIN_INTENSITY_NONE,
    RAIN_INTENSITY_DRIZZLE,
    RAIN_INTENSITY_LIGHT,
    RAIN_INTENSITY_MEDIUM,
    RAIN_INTENSITY_HEAVY,
    RAIN_INTENSITY_THUNDERSTORM,
  ];

  static final $core.List<RainIntensity?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static RainIntensity? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const RainIntensity._(super.value, super.name);
}

/// What the bridge itself is doing.
class BridgeState extends $pb.ProtobufEnum {
  static const BridgeState BRIDGE_STATE_UNSPECIFIED =
      BridgeState._(0, _omitEnumNames ? '' : 'BRIDGE_STATE_UNSPECIFIED');

  /// Shared memory files do not exist: ACC is not running. Retried every second.
  static const BridgeState BRIDGE_STATE_WAITING_FOR_GAME =
      BridgeState._(1, _omitEnumNames ? '' : 'BRIDGE_STATE_WAITING_FOR_GAME');

  /// Shared memory is open, but ACC status is not LIVE (menu, replay, pause).
  static const BridgeState BRIDGE_STATE_NOT_LIVE =
      BridgeState._(2, _omitEnumNames ? '' : 'BRIDGE_STATE_NOT_LIVE');

  /// Telemetry is streaming.
  static const BridgeState BRIDGE_STATE_LIVE =
      BridgeState._(3, _omitEnumNames ? '' : 'BRIDGE_STATE_LIVE');

  static const $core.List<BridgeState> values = <BridgeState>[
    BRIDGE_STATE_UNSPECIFIED,
    BRIDGE_STATE_WAITING_FOR_GAME,
    BRIDGE_STATE_NOT_LIVE,
    BRIDGE_STATE_LIVE,
  ];

  static final $core.List<BridgeState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static BridgeState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BridgeState._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
