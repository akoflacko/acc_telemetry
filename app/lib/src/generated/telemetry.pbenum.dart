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
  static const ProtocolVersion PROTOCOL_VERSION_UNSPECIFIED =
      ProtocolVersion._(0, _omitEnumNames ? '' : 'PROTOCOL_VERSION_UNSPECIFIED');
  static const ProtocolVersion PROTOCOL_VERSION_CURRENT =
      ProtocolVersion._(1, _omitEnumNames ? '' : 'PROTOCOL_VERSION_CURRENT');

  static const $core.List<ProtocolVersion> values = <ProtocolVersion>[
    PROTOCOL_VERSION_UNSPECIFIED,
    PROTOCOL_VERSION_CURRENT,
  ];

  static final $core.List<ProtocolVersion?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 1);
  static ProtocolVersion? valueOf($core.int value) => value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ProtocolVersion._(super.value, super.name);
}

/// ACC_STATUS from the shared memory, shifted by one so that 0 stays UNSPECIFIED.
class AccStatus extends $pb.ProtobufEnum {
  static const AccStatus ACC_STATUS_UNSPECIFIED = AccStatus._(0, _omitEnumNames ? '' : 'ACC_STATUS_UNSPECIFIED');
  static const AccStatus ACC_STATUS_OFF = AccStatus._(1, _omitEnumNames ? '' : 'ACC_STATUS_OFF');
  static const AccStatus ACC_STATUS_REPLAY = AccStatus._(2, _omitEnumNames ? '' : 'ACC_STATUS_REPLAY');
  static const AccStatus ACC_STATUS_LIVE = AccStatus._(3, _omitEnumNames ? '' : 'ACC_STATUS_LIVE');
  static const AccStatus ACC_STATUS_PAUSE = AccStatus._(4, _omitEnumNames ? '' : 'ACC_STATUS_PAUSE');

  static const $core.List<AccStatus> values = <AccStatus>[
    ACC_STATUS_UNSPECIFIED,
    ACC_STATUS_OFF,
    ACC_STATUS_REPLAY,
    ACC_STATUS_LIVE,
    ACC_STATUS_PAUSE,
  ];

  static final $core.List<AccStatus?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 4);
  static AccStatus? valueOf($core.int value) => value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AccStatus._(super.value, super.name);
}

/// ACC_SESSION_TYPE from the shared memory.
class SessionType extends $pb.ProtobufEnum {
  static const SessionType SESSION_TYPE_UNSPECIFIED =
      SessionType._(0, _omitEnumNames ? '' : 'SESSION_TYPE_UNSPECIFIED');
  static const SessionType SESSION_TYPE_UNKNOWN = SessionType._(1, _omitEnumNames ? '' : 'SESSION_TYPE_UNKNOWN');
  static const SessionType SESSION_TYPE_PRACTICE = SessionType._(2, _omitEnumNames ? '' : 'SESSION_TYPE_PRACTICE');
  static const SessionType SESSION_TYPE_QUALIFY = SessionType._(3, _omitEnumNames ? '' : 'SESSION_TYPE_QUALIFY');
  static const SessionType SESSION_TYPE_RACE = SessionType._(4, _omitEnumNames ? '' : 'SESSION_TYPE_RACE');
  static const SessionType SESSION_TYPE_HOTLAP = SessionType._(5, _omitEnumNames ? '' : 'SESSION_TYPE_HOTLAP');
  static const SessionType SESSION_TYPE_TIME_ATTACK =
      SessionType._(6, _omitEnumNames ? '' : 'SESSION_TYPE_TIME_ATTACK');
  static const SessionType SESSION_TYPE_DRIFT = SessionType._(7, _omitEnumNames ? '' : 'SESSION_TYPE_DRIFT');
  static const SessionType SESSION_TYPE_DRAG = SessionType._(8, _omitEnumNames ? '' : 'SESSION_TYPE_DRAG');
  static const SessionType SESSION_TYPE_HOTSTINT = SessionType._(9, _omitEnumNames ? '' : 'SESSION_TYPE_HOTSTINT');
  static const SessionType SESSION_TYPE_HOTSTINT_SUPERPOLE =
      SessionType._(10, _omitEnumNames ? '' : 'SESSION_TYPE_HOTSTINT_SUPERPOLE');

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

  static final $core.List<SessionType?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 10);
  static SessionType? valueOf($core.int value) => value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SessionType._(super.value, super.name);
}

/// ACC_FLAG_TYPE from the shared memory.
class FlagType extends $pb.ProtobufEnum {
  static const FlagType FLAG_TYPE_UNSPECIFIED = FlagType._(0, _omitEnumNames ? '' : 'FLAG_TYPE_UNSPECIFIED');
  static const FlagType FLAG_TYPE_NONE = FlagType._(1, _omitEnumNames ? '' : 'FLAG_TYPE_NONE');
  static const FlagType FLAG_TYPE_BLUE = FlagType._(2, _omitEnumNames ? '' : 'FLAG_TYPE_BLUE');
  static const FlagType FLAG_TYPE_YELLOW = FlagType._(3, _omitEnumNames ? '' : 'FLAG_TYPE_YELLOW');
  static const FlagType FLAG_TYPE_BLACK = FlagType._(4, _omitEnumNames ? '' : 'FLAG_TYPE_BLACK');
  static const FlagType FLAG_TYPE_WHITE = FlagType._(5, _omitEnumNames ? '' : 'FLAG_TYPE_WHITE');
  static const FlagType FLAG_TYPE_CHECKERED = FlagType._(6, _omitEnumNames ? '' : 'FLAG_TYPE_CHECKERED');
  static const FlagType FLAG_TYPE_PENALTY = FlagType._(7, _omitEnumNames ? '' : 'FLAG_TYPE_PENALTY');
  static const FlagType FLAG_TYPE_GREEN = FlagType._(8, _omitEnumNames ? '' : 'FLAG_TYPE_GREEN');
  static const FlagType FLAG_TYPE_ORANGE = FlagType._(9, _omitEnumNames ? '' : 'FLAG_TYPE_ORANGE');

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

  static final $core.List<FlagType?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 9);
  static FlagType? valueOf($core.int value) => value < 0 || value >= _byValue.length ? null : _byValue[value];

  const FlagType._(super.value, super.name);
}

/// What the bridge itself is doing.
class BridgeState extends $pb.ProtobufEnum {
  static const BridgeState BRIDGE_STATE_UNSPECIFIED =
      BridgeState._(0, _omitEnumNames ? '' : 'BRIDGE_STATE_UNSPECIFIED');

  /// Shared memory files do not exist: ACC is not running. Retried every second.
  static const BridgeState BRIDGE_STATE_WAITING_FOR_GAME =
      BridgeState._(1, _omitEnumNames ? '' : 'BRIDGE_STATE_WAITING_FOR_GAME');

  /// Shared memory is open, but ACC status is not LIVE (menu, replay, pause).
  static const BridgeState BRIDGE_STATE_NOT_LIVE = BridgeState._(2, _omitEnumNames ? '' : 'BRIDGE_STATE_NOT_LIVE');

  /// Telemetry is streaming.
  static const BridgeState BRIDGE_STATE_LIVE = BridgeState._(3, _omitEnumNames ? '' : 'BRIDGE_STATE_LIVE');

  static const $core.List<BridgeState> values = <BridgeState>[
    BRIDGE_STATE_UNSPECIFIED,
    BRIDGE_STATE_WAITING_FOR_GAME,
    BRIDGE_STATE_NOT_LIVE,
    BRIDGE_STATE_LIVE,
  ];

  static final $core.List<BridgeState?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 3);
  static BridgeState? valueOf($core.int value) => value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BridgeState._(super.value, super.name);
}

const $core.bool _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
