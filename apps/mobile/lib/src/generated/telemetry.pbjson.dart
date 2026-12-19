// This is a generated file - do not edit.
//
// Generated from telemetry.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use protocolVersionDescriptor instead')
const ProtocolVersion$json = {
  '1': 'ProtocolVersion',
  '2': [
    {'1': 'PROTOCOL_VERSION_UNSPECIFIED', '2': 0},
    {'1': 'PROTOCOL_VERSION_CURRENT', '2': 1},
  ],
};

/// Descriptor for `ProtocolVersion`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List protocolVersionDescriptor =
    $convert.base64Decode('Cg9Qcm90b2NvbFZlcnNpb24SIAocUFJPVE9DT0xfVkVSU0lPTl9VTlNQRUNJRklFRBAAEhwKGF'
        'BST1RPQ09MX1ZFUlNJT05fQ1VSUkVOVBAB');

@$core.Deprecated('Use accStatusDescriptor instead')
const AccStatus$json = {
  '1': 'AccStatus',
  '2': [
    {'1': 'ACC_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'ACC_STATUS_OFF', '2': 1},
    {'1': 'ACC_STATUS_REPLAY', '2': 2},
    {'1': 'ACC_STATUS_LIVE', '2': 3},
    {'1': 'ACC_STATUS_PAUSE', '2': 4},
  ],
};

/// Descriptor for `AccStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List accStatusDescriptor =
    $convert.base64Decode('CglBY2NTdGF0dXMSGgoWQUNDX1NUQVRVU19VTlNQRUNJRklFRBAAEhIKDkFDQ19TVEFUVVNfT0'
        'ZGEAESFQoRQUNDX1NUQVRVU19SRVBMQVkQAhITCg9BQ0NfU1RBVFVTX0xJVkUQAxIUChBBQ0Nf'
        'U1RBVFVTX1BBVVNFEAQ=');

@$core.Deprecated('Use sessionTypeDescriptor instead')
const SessionType$json = {
  '1': 'SessionType',
  '2': [
    {'1': 'SESSION_TYPE_UNSPECIFIED', '2': 0},
    {'1': 'SESSION_TYPE_UNKNOWN', '2': 1},
    {'1': 'SESSION_TYPE_PRACTICE', '2': 2},
    {'1': 'SESSION_TYPE_QUALIFY', '2': 3},
    {'1': 'SESSION_TYPE_RACE', '2': 4},
    {'1': 'SESSION_TYPE_HOTLAP', '2': 5},
    {'1': 'SESSION_TYPE_TIME_ATTACK', '2': 6},
    {'1': 'SESSION_TYPE_DRIFT', '2': 7},
    {'1': 'SESSION_TYPE_DRAG', '2': 8},
    {'1': 'SESSION_TYPE_HOTSTINT', '2': 9},
    {'1': 'SESSION_TYPE_HOTSTINT_SUPERPOLE', '2': 10},
  ],
};

/// Descriptor for `SessionType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List sessionTypeDescriptor =
    $convert.base64Decode('CgtTZXNzaW9uVHlwZRIcChhTRVNTSU9OX1RZUEVfVU5TUEVDSUZJRUQQABIYChRTRVNTSU9OX1'
        'RZUEVfVU5LTk9XThABEhkKFVNFU1NJT05fVFlQRV9QUkFDVElDRRACEhgKFFNFU1NJT05fVFlQ'
        'RV9RVUFMSUZZEAMSFQoRU0VTU0lPTl9UWVBFX1JBQ0UQBBIXChNTRVNTSU9OX1RZUEVfSE9UTE'
        'FQEAUSHAoYU0VTU0lPTl9UWVBFX1RJTUVfQVRUQUNLEAYSFgoSU0VTU0lPTl9UWVBFX0RSSUZU'
        'EAcSFQoRU0VTU0lPTl9UWVBFX0RSQUcQCBIZChVTRVNTSU9OX1RZUEVfSE9UU1RJTlQQCRIjCh'
        '9TRVNTSU9OX1RZUEVfSE9UU1RJTlRfU1VQRVJQT0xFEAo=');

@$core.Deprecated('Use flagTypeDescriptor instead')
const FlagType$json = {
  '1': 'FlagType',
  '2': [
    {'1': 'FLAG_TYPE_UNSPECIFIED', '2': 0},
    {'1': 'FLAG_TYPE_NONE', '2': 1},
    {'1': 'FLAG_TYPE_BLUE', '2': 2},
    {'1': 'FLAG_TYPE_YELLOW', '2': 3},
    {'1': 'FLAG_TYPE_BLACK', '2': 4},
    {'1': 'FLAG_TYPE_WHITE', '2': 5},
    {'1': 'FLAG_TYPE_CHECKERED', '2': 6},
    {'1': 'FLAG_TYPE_PENALTY', '2': 7},
    {'1': 'FLAG_TYPE_GREEN', '2': 8},
    {'1': 'FLAG_TYPE_ORANGE', '2': 9},
  ],
};

/// Descriptor for `FlagType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List flagTypeDescriptor =
    $convert.base64Decode('CghGbGFnVHlwZRIZChVGTEFHX1RZUEVfVU5TUEVDSUZJRUQQABISCg5GTEFHX1RZUEVfTk9ORR'
        'ABEhIKDkZMQUdfVFlQRV9CTFVFEAISFAoQRkxBR19UWVBFX1lFTExPVxADEhMKD0ZMQUdfVFlQ'
        'RV9CTEFDSxAEEhMKD0ZMQUdfVFlQRV9XSElURRAFEhcKE0ZMQUdfVFlQRV9DSEVDS0VSRUQQBh'
        'IVChFGTEFHX1RZUEVfUEVOQUxUWRAHEhMKD0ZMQUdfVFlQRV9HUkVFThAIEhQKEEZMQUdfVFlQ'
        'RV9PUkFOR0UQCQ==');

@$core.Deprecated('Use trackGripDescriptor instead')
const TrackGrip$json = {
  '1': 'TrackGrip',
  '2': [
    {'1': 'TRACK_GRIP_UNSPECIFIED', '2': 0},
    {'1': 'TRACK_GRIP_GREEN', '2': 1},
    {'1': 'TRACK_GRIP_FAST', '2': 2},
    {'1': 'TRACK_GRIP_OPTIMUM', '2': 3},
    {'1': 'TRACK_GRIP_GREASY', '2': 4},
    {'1': 'TRACK_GRIP_DAMP', '2': 5},
    {'1': 'TRACK_GRIP_WET', '2': 6},
    {'1': 'TRACK_GRIP_FLOODED', '2': 7},
  ],
};

/// Descriptor for `TrackGrip`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List trackGripDescriptor =
    $convert.base64Decode('CglUcmFja0dyaXASGgoWVFJBQ0tfR1JJUF9VTlNQRUNJRklFRBAAEhQKEFRSQUNLX0dSSVBfR1'
        'JFRU4QARITCg9UUkFDS19HUklQX0ZBU1QQAhIWChJUUkFDS19HUklQX09QVElNVU0QAxIVChFU'
        'UkFDS19HUklQX0dSRUFTWRAEEhMKD1RSQUNLX0dSSVBfREFNUBAFEhIKDlRSQUNLX0dSSVBfV0'
        'VUEAYSFgoSVFJBQ0tfR1JJUF9GTE9PREVEEAc=');

@$core.Deprecated('Use rainIntensityDescriptor instead')
const RainIntensity$json = {
  '1': 'RainIntensity',
  '2': [
    {'1': 'RAIN_INTENSITY_UNSPECIFIED', '2': 0},
    {'1': 'RAIN_INTENSITY_NONE', '2': 1},
    {'1': 'RAIN_INTENSITY_DRIZZLE', '2': 2},
    {'1': 'RAIN_INTENSITY_LIGHT', '2': 3},
    {'1': 'RAIN_INTENSITY_MEDIUM', '2': 4},
    {'1': 'RAIN_INTENSITY_HEAVY', '2': 5},
    {'1': 'RAIN_INTENSITY_THUNDERSTORM', '2': 6},
  ],
};

/// Descriptor for `RainIntensity`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List rainIntensityDescriptor =
    $convert.base64Decode('Cg1SYWluSW50ZW5zaXR5Eh4KGlJBSU5fSU5URU5TSVRZX1VOU1BFQ0lGSUVEEAASFwoTUkFJTl'
        '9JTlRFTlNJVFlfTk9ORRABEhoKFlJBSU5fSU5URU5TSVRZX0RSSVpaTEUQAhIYChRSQUlOX0lO'
        'VEVOU0lUWV9MSUdIVBADEhkKFVJBSU5fSU5URU5TSVRZX01FRElVTRAEEhgKFFJBSU5fSU5URU'
        '5TSVRZX0hFQVZZEAUSHwobUkFJTl9JTlRFTlNJVFlfVEhVTkRFUlNUT1JNEAY=');

@$core.Deprecated('Use bridgeStateDescriptor instead')
const BridgeState$json = {
  '1': 'BridgeState',
  '2': [
    {'1': 'BRIDGE_STATE_UNSPECIFIED', '2': 0},
    {'1': 'BRIDGE_STATE_WAITING_FOR_GAME', '2': 1},
    {'1': 'BRIDGE_STATE_NOT_LIVE', '2': 2},
    {'1': 'BRIDGE_STATE_LIVE', '2': 3},
  ],
};

/// Descriptor for `BridgeState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List bridgeStateDescriptor =
    $convert.base64Decode('CgtCcmlkZ2VTdGF0ZRIcChhCUklER0VfU1RBVEVfVU5TUEVDSUZJRUQQABIhCh1CUklER0VfU1'
        'RBVEVfV0FJVElOR19GT1JfR0FNRRABEhkKFUJSSURHRV9TVEFURV9OT1RfTElWRRACEhUKEUJS'
        'SURHRV9TVEFURV9MSVZFEAM=');

@$core.Deprecated('Use frameDescriptor instead')
const Frame$json = {
  '1': 'Frame',
  '2': [
    {'1': 'physics', '3': 1, '4': 1, '5': 11, '6': '.acc.telemetry.v1.Physics', '9': 0, '10': 'physics'},
    {'1': 'graphics', '3': 2, '4': 1, '5': 11, '6': '.acc.telemetry.v1.Graphics', '9': 0, '10': 'graphics'},
    {'1': 'static_info', '3': 3, '4': 1, '5': 11, '6': '.acc.telemetry.v1.StaticInfo', '9': 0, '10': 'staticInfo'},
    {'1': 'status', '3': 4, '4': 1, '5': 11, '6': '.acc.telemetry.v1.BridgeStatus', '9': 0, '10': 'status'},
  ],
  '8': [
    {'1': 'payload'},
  ],
};

/// Descriptor for `Frame`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List frameDescriptor =
    $convert.base64Decode('CgVGcmFtZRI1CgdwaHlzaWNzGAEgASgLMhkuYWNjLnRlbGVtZXRyeS52MS5QaHlzaWNzSABSB3'
        'BoeXNpY3MSOAoIZ3JhcGhpY3MYAiABKAsyGi5hY2MudGVsZW1ldHJ5LnYxLkdyYXBoaWNzSABS'
        'CGdyYXBoaWNzEj8KC3N0YXRpY19pbmZvGAMgASgLMhwuYWNjLnRlbGVtZXRyeS52MS5TdGF0aW'
        'NJbmZvSABSCnN0YXRpY0luZm8SOAoGc3RhdHVzGAQgASgLMh4uYWNjLnRlbGVtZXRyeS52MS5C'
        'cmlkZ2VTdGF0dXNIAFIGc3RhdHVzQgkKB3BheWxvYWQ=');

@$core.Deprecated('Use vector3Descriptor instead')
const Vector3$json = {
  '1': 'Vector3',
  '2': [
    {'1': 'x', '3': 1, '4': 1, '5': 2, '10': 'x'},
    {'1': 'y', '3': 2, '4': 1, '5': 2, '10': 'y'},
    {'1': 'z', '3': 3, '4': 1, '5': 2, '10': 'z'},
  ],
};

/// Descriptor for `Vector3`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List vector3Descriptor =
    $convert.base64Decode('CgdWZWN0b3IzEgwKAXgYASABKAJSAXgSDAoBeRgCIAEoAlIBeRIMCgF6GAMgASgCUgF6');

@$core.Deprecated('Use wheelsDescriptor instead')
const Wheels$json = {
  '1': 'Wheels',
  '2': [
    {'1': 'front_left', '3': 1, '4': 1, '5': 2, '10': 'frontLeft'},
    {'1': 'front_right', '3': 2, '4': 1, '5': 2, '10': 'frontRight'},
    {'1': 'rear_left', '3': 3, '4': 1, '5': 2, '10': 'rearLeft'},
    {'1': 'rear_right', '3': 4, '4': 1, '5': 2, '10': 'rearRight'},
  ],
};

/// Descriptor for `Wheels`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List wheelsDescriptor =
    $convert.base64Decode('CgZXaGVlbHMSHQoKZnJvbnRfbGVmdBgBIAEoAlIJZnJvbnRMZWZ0Eh8KC2Zyb250X3JpZ2h0GA'
        'IgASgCUgpmcm9udFJpZ2h0EhsKCXJlYXJfbGVmdBgDIAEoAlIIcmVhckxlZnQSHQoKcmVhcl9y'
        'aWdodBgEIAEoAlIJcmVhclJpZ2h0');

@$core.Deprecated('Use wheelContactsDescriptor instead')
const WheelContacts$json = {
  '1': 'WheelContacts',
  '2': [
    {'1': 'front_left', '3': 1, '4': 1, '5': 11, '6': '.acc.telemetry.v1.Vector3', '10': 'frontLeft'},
    {'1': 'front_right', '3': 2, '4': 1, '5': 11, '6': '.acc.telemetry.v1.Vector3', '10': 'frontRight'},
    {'1': 'rear_left', '3': 3, '4': 1, '5': 11, '6': '.acc.telemetry.v1.Vector3', '10': 'rearLeft'},
    {'1': 'rear_right', '3': 4, '4': 1, '5': 11, '6': '.acc.telemetry.v1.Vector3', '10': 'rearRight'},
  ],
};

/// Descriptor for `WheelContacts`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List wheelContactsDescriptor =
    $convert.base64Decode('Cg1XaGVlbENvbnRhY3RzEjgKCmZyb250X2xlZnQYASABKAsyGS5hY2MudGVsZW1ldHJ5LnYxLl'
        'ZlY3RvcjNSCWZyb250TGVmdBI6Cgtmcm9udF9yaWdodBgCIAEoCzIZLmFjYy50ZWxlbWV0cnku'
        'djEuVmVjdG9yM1IKZnJvbnRSaWdodBI2CglyZWFyX2xlZnQYAyABKAsyGS5hY2MudGVsZW1ldH'
        'J5LnYxLlZlY3RvcjNSCHJlYXJMZWZ0EjgKCnJlYXJfcmlnaHQYBCABKAsyGS5hY2MudGVsZW1l'
        'dHJ5LnYxLlZlY3RvcjNSCXJlYXJSaWdodA==');

@$core.Deprecated('Use physicsDescriptor instead')
const Physics$json = {
  '1': 'Physics',
  '2': [
    {'1': 'packet_id', '3': 1, '4': 1, '5': 5, '10': 'packetId'},
    {'1': 'speed_kmh', '3': 2, '4': 1, '5': 2, '10': 'speedKmh'},
    {'1': 'rpm', '3': 3, '4': 1, '5': 5, '10': 'rpm'},
    {'1': 'gear', '3': 4, '4': 1, '5': 17, '10': 'gear'},
    {'1': 'gas', '3': 5, '4': 1, '5': 2, '10': 'gas'},
    {'1': 'brake', '3': 6, '4': 1, '5': 2, '10': 'brake'},
    {'1': 'fuel', '3': 7, '4': 1, '5': 2, '10': 'fuel'},
    {'1': 'tyre_pressure', '3': 8, '4': 1, '5': 11, '6': '.acc.telemetry.v1.Wheels', '10': 'tyrePressure'},
    {'1': 'tyre_core_temp', '3': 9, '4': 1, '5': 11, '6': '.acc.telemetry.v1.Wheels', '10': 'tyreCoreTemp'},
    {'1': 'brake_temp', '3': 10, '4': 1, '5': 11, '6': '.acc.telemetry.v1.Wheels', '10': 'brakeTemp'},
    {'1': 'tc_active', '3': 11, '4': 1, '5': 2, '10': 'tcActive'},
    {'1': 'abs_active', '3': 12, '4': 1, '5': 2, '10': 'absActive'},
    {'1': 'steer_angle', '3': 13, '4': 1, '5': 2, '10': 'steerAngle'},
    {'1': 'acc_g', '3': 14, '4': 1, '5': 11, '6': '.acc.telemetry.v1.Vector3', '10': 'accG'},
    {'1': 'air_temp', '3': 15, '4': 1, '5': 2, '10': 'airTemp'},
    {'1': 'road_temp', '3': 16, '4': 1, '5': 2, '10': 'roadTemp'},
    {'1': 'wheel_contact', '3': 17, '4': 1, '5': 11, '6': '.acc.telemetry.v1.WheelContacts', '10': 'wheelContact'},
  ],
};

/// Descriptor for `Physics`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List physicsDescriptor =
    $convert.base64Decode('CgdQaHlzaWNzEhsKCXBhY2tldF9pZBgBIAEoBVIIcGFja2V0SWQSGwoJc3BlZWRfa21oGAIgAS'
        'gCUghzcGVlZEttaBIQCgNycG0YAyABKAVSA3JwbRISCgRnZWFyGAQgASgRUgRnZWFyEhAKA2dh'
        'cxgFIAEoAlIDZ2FzEhQKBWJyYWtlGAYgASgCUgVicmFrZRISCgRmdWVsGAcgASgCUgRmdWVsEj'
        '0KDXR5cmVfcHJlc3N1cmUYCCABKAsyGC5hY2MudGVsZW1ldHJ5LnYxLldoZWVsc1IMdHlyZVBy'
        'ZXNzdXJlEj4KDnR5cmVfY29yZV90ZW1wGAkgASgLMhguYWNjLnRlbGVtZXRyeS52MS5XaGVlbH'
        'NSDHR5cmVDb3JlVGVtcBI3CgpicmFrZV90ZW1wGAogASgLMhguYWNjLnRlbGVtZXRyeS52MS5X'
        'aGVlbHNSCWJyYWtlVGVtcBIbCgl0Y19hY3RpdmUYCyABKAJSCHRjQWN0aXZlEh0KCmFic19hY3'
        'RpdmUYDCABKAJSCWFic0FjdGl2ZRIfCgtzdGVlcl9hbmdsZRgNIAEoAlIKc3RlZXJBbmdsZRIu'
        'CgVhY2NfZxgOIAEoCzIZLmFjYy50ZWxlbWV0cnkudjEuVmVjdG9yM1IEYWNjRxIZCghhaXJfdG'
        'VtcBgPIAEoAlIHYWlyVGVtcBIbCglyb2FkX3RlbXAYECABKAJSCHJvYWRUZW1wEkQKDXdoZWVs'
        'X2NvbnRhY3QYESABKAsyHy5hY2MudGVsZW1ldHJ5LnYxLldoZWVsQ29udGFjdHNSDHdoZWVsQ2'
        '9udGFjdA==');

@$core.Deprecated('Use graphicsDescriptor instead')
const Graphics$json = {
  '1': 'Graphics',
  '2': [
    {'1': 'packet_id', '3': 1, '4': 1, '5': 5, '10': 'packetId'},
    {'1': 'status', '3': 2, '4': 1, '5': 14, '6': '.acc.telemetry.v1.AccStatus', '10': 'status'},
    {'1': 'session', '3': 3, '4': 1, '5': 14, '6': '.acc.telemetry.v1.SessionType', '10': 'session'},
    {'1': 'current_lap_ms', '3': 4, '4': 1, '5': 5, '10': 'currentLapMs'},
    {'1': 'last_lap_ms', '3': 5, '4': 1, '5': 5, '10': 'lastLapMs'},
    {'1': 'best_lap_ms', '3': 6, '4': 1, '5': 5, '10': 'bestLapMs'},
    {'1': 'delta_lap_ms', '3': 7, '4': 1, '5': 17, '10': 'deltaLapMs'},
    {'1': 'position', '3': 8, '4': 1, '5': 5, '10': 'position'},
    {'1': 'completed_laps', '3': 9, '4': 1, '5': 5, '10': 'completedLaps'},
    {'1': 'fuel_per_lap', '3': 10, '4': 1, '5': 2, '10': 'fuelPerLap'},
    {'1': 'flag', '3': 11, '4': 1, '5': 14, '6': '.acc.telemetry.v1.FlagType', '10': 'flag'},
    {'1': 'tc_level', '3': 12, '4': 1, '5': 5, '10': 'tcLevel'},
    {'1': 'abs_level', '3': 13, '4': 1, '5': 5, '10': 'absLevel'},
    {'1': 'normalized_car_position', '3': 14, '4': 1, '5': 2, '10': 'normalizedCarPosition'},
    {'1': 'session_index', '3': 15, '4': 1, '5': 5, '10': 'sessionIndex'},
    {'1': 'delta_positive', '3': 16, '4': 1, '5': 8, '10': 'deltaPositive'},
    {'1': 'is_valid_lap', '3': 17, '4': 1, '5': 8, '10': 'isValidLap'},
    {'1': 'current_sector', '3': 18, '4': 1, '5': 5, '10': 'currentSector'},
    {'1': 'in_pit', '3': 19, '4': 1, '5': 8, '10': 'inPit'},
    {'1': 'in_pit_lane', '3': 20, '4': 1, '5': 8, '10': 'inPitLane'},
    {'1': 'track_grip', '3': 21, '4': 1, '5': 14, '6': '.acc.telemetry.v1.TrackGrip', '10': 'trackGrip'},
    {'1': 'rain_intensity', '3': 22, '4': 1, '5': 14, '6': '.acc.telemetry.v1.RainIntensity', '10': 'rainIntensity'},
    {'1': 'car_position', '3': 23, '4': 1, '5': 11, '6': '.acc.telemetry.v1.Vector3', '10': 'carPosition'},
    {'1': 'last_sector_ms', '3': 24, '4': 1, '5': 5, '10': 'lastSectorMs'},
    {'1': 'session_time_left_ms', '3': 25, '4': 1, '5': 17, '10': 'sessionTimeLeftMs'},
    {'1': 'clock_s', '3': 26, '4': 1, '5': 2, '10': 'clockS'},
  ],
};

/// Descriptor for `Graphics`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List graphicsDescriptor =
    $convert.base64Decode('CghHcmFwaGljcxIbCglwYWNrZXRfaWQYASABKAVSCHBhY2tldElkEjMKBnN0YXR1cxgCIAEoDj'
        'IbLmFjYy50ZWxlbWV0cnkudjEuQWNjU3RhdHVzUgZzdGF0dXMSNwoHc2Vzc2lvbhgDIAEoDjId'
        'LmFjYy50ZWxlbWV0cnkudjEuU2Vzc2lvblR5cGVSB3Nlc3Npb24SJAoOY3VycmVudF9sYXBfbX'
        'MYBCABKAVSDGN1cnJlbnRMYXBNcxIeCgtsYXN0X2xhcF9tcxgFIAEoBVIJbGFzdExhcE1zEh4K'
        'C2Jlc3RfbGFwX21zGAYgASgFUgliZXN0TGFwTXMSIAoMZGVsdGFfbGFwX21zGAcgASgRUgpkZW'
        'x0YUxhcE1zEhoKCHBvc2l0aW9uGAggASgFUghwb3NpdGlvbhIlCg5jb21wbGV0ZWRfbGFwcxgJ'
        'IAEoBVINY29tcGxldGVkTGFwcxIgCgxmdWVsX3Blcl9sYXAYCiABKAJSCmZ1ZWxQZXJMYXASLg'
        'oEZmxhZxgLIAEoDjIaLmFjYy50ZWxlbWV0cnkudjEuRmxhZ1R5cGVSBGZsYWcSGQoIdGNfbGV2'
        'ZWwYDCABKAVSB3RjTGV2ZWwSGwoJYWJzX2xldmVsGA0gASgFUghhYnNMZXZlbBI2Chdub3JtYW'
        'xpemVkX2Nhcl9wb3NpdGlvbhgOIAEoAlIVbm9ybWFsaXplZENhclBvc2l0aW9uEiMKDXNlc3Np'
        'b25faW5kZXgYDyABKAVSDHNlc3Npb25JbmRleBIlCg5kZWx0YV9wb3NpdGl2ZRgQIAEoCFINZG'
        'VsdGFQb3NpdGl2ZRIgCgxpc192YWxpZF9sYXAYESABKAhSCmlzVmFsaWRMYXASJQoOY3VycmVu'
        'dF9zZWN0b3IYEiABKAVSDWN1cnJlbnRTZWN0b3ISFQoGaW5fcGl0GBMgASgIUgVpblBpdBIeCg'
        'tpbl9waXRfbGFuZRgUIAEoCFIJaW5QaXRMYW5lEjoKCnRyYWNrX2dyaXAYFSABKA4yGy5hY2Mu'
        'dGVsZW1ldHJ5LnYxLlRyYWNrR3JpcFIJdHJhY2tHcmlwEkYKDnJhaW5faW50ZW5zaXR5GBYgAS'
        'gOMh8uYWNjLnRlbGVtZXRyeS52MS5SYWluSW50ZW5zaXR5Ug1yYWluSW50ZW5zaXR5EjwKDGNh'
        'cl9wb3NpdGlvbhgXIAEoCzIZLmFjYy50ZWxlbWV0cnkudjEuVmVjdG9yM1ILY2FyUG9zaXRpb2'
        '4SJAoObGFzdF9zZWN0b3JfbXMYGCABKAVSDGxhc3RTZWN0b3JNcxIvChRzZXNzaW9uX3RpbWVf'
        'bGVmdF9tcxgZIAEoEVIRc2Vzc2lvblRpbWVMZWZ0TXMSFwoHY2xvY2tfcxgaIAEoAlIGY2xvY2'
        'tT');

@$core.Deprecated('Use staticInfoDescriptor instead')
const StaticInfo$json = {
  '1': 'StaticInfo',
  '2': [
    {'1': 'sm_version', '3': 1, '4': 1, '5': 9, '10': 'smVersion'},
    {'1': 'car_model', '3': 2, '4': 1, '5': 9, '10': 'carModel'},
    {'1': 'track', '3': 3, '4': 1, '5': 9, '10': 'track'},
    {'1': 'max_rpm', '3': 4, '4': 1, '5': 5, '10': 'maxRpm'},
    {'1': 'max_fuel', '3': 5, '4': 1, '5': 2, '10': 'maxFuel'},
    {'1': 'sector_count', '3': 6, '4': 1, '5': 5, '10': 'sectorCount'},
  ],
};

/// Descriptor for `StaticInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List staticInfoDescriptor =
    $convert.base64Decode('CgpTdGF0aWNJbmZvEh0KCnNtX3ZlcnNpb24YASABKAlSCXNtVmVyc2lvbhIbCgljYXJfbW9kZW'
        'wYAiABKAlSCGNhck1vZGVsEhQKBXRyYWNrGAMgASgJUgV0cmFjaxIXCgdtYXhfcnBtGAQgASgF'
        'UgZtYXhScG0SGQoIbWF4X2Z1ZWwYBSABKAJSB21heEZ1ZWwSIQoMc2VjdG9yX2NvdW50GAYgAS'
        'gFUgtzZWN0b3JDb3VudA==');

@$core.Deprecated('Use bridgeStatusDescriptor instead')
const BridgeStatus$json = {
  '1': 'BridgeStatus',
  '2': [
    {'1': 'state', '3': 1, '4': 1, '5': 14, '6': '.acc.telemetry.v1.BridgeState', '10': 'state'},
    {'1': 'acc_status', '3': 2, '4': 1, '5': 14, '6': '.acc.telemetry.v1.AccStatus', '10': 'accStatus'},
    {'1': 'mock', '3': 3, '4': 1, '5': 8, '10': 'mock'},
    {
      '1': 'protocol_version',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.acc.telemetry.v1.ProtocolVersion',
      '10': 'protocolVersion'
    },
    {'1': 'bridge_version', '3': 5, '4': 1, '5': 9, '10': 'bridgeVersion'},
    {'1': 'message', '3': 6, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `BridgeStatus`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List bridgeStatusDescriptor =
    $convert.base64Decode('CgxCcmlkZ2VTdGF0dXMSMwoFc3RhdGUYASABKA4yHS5hY2MudGVsZW1ldHJ5LnYxLkJyaWRnZV'
        'N0YXRlUgVzdGF0ZRI6CgphY2Nfc3RhdHVzGAIgASgOMhsuYWNjLnRlbGVtZXRyeS52MS5BY2NT'
        'dGF0dXNSCWFjY1N0YXR1cxISCgRtb2NrGAMgASgIUgRtb2NrEkwKEHByb3RvY29sX3ZlcnNpb2'
        '4YBCABKA4yIS5hY2MudGVsZW1ldHJ5LnYxLlByb3RvY29sVmVyc2lvblIPcHJvdG9jb2xWZXJz'
        'aW9uEiUKDmJyaWRnZV92ZXJzaW9uGAUgASgJUg1icmlkZ2VWZXJzaW9uEhgKB21lc3NhZ2UYBi'
        'ABKAlSB21lc3NhZ2U=');
