// The shared fixtures in ../../fixtures decode to exactly the JSON next to
// them. crates/acc_core/tests/fixtures.rs checks the same files on the Rust side.
import 'dart:convert';
import 'dart:io';

import 'package:acc_dashboard/src/generated/telemetry.pb.dart' as pb;
import 'package:flutter_test/flutter_test.dart';

final _dir = Directory('../../fixtures');

/// JSON equality with float tolerance: floats travel as f32, Dart widens
/// them to doubles (26.4f -> 26.399999618530273).
void expectJson(Object? actual, Object? expected, String path) {
  if (expected is Map) {
    expect(actual, isA<Map<Object?, Object?>>(), reason: path);
    final a = actual! as Map<Object?, Object?>;
    expect(a.keys.toSet(), expected.keys.toSet(), reason: path);
    for (final key in expected.keys) {
      expectJson(a[key], expected[key], '$path.$key');
    }
  } else if (expected is num && actual is num) {
    expect(actual.toDouble(), closeTo(expected.toDouble(), expected.abs() * 1e-6 + 1e-9), reason: path);
  } else {
    expect(actual, expected, reason: path);
  }
}

void main() {
  final cases =
      _dir
          .listSync()
          .whereType<File>()
          .where((f) => f.path.endsWith('.json'))
          .map((f) => f.uri.pathSegments.last.replaceAll('.json', ''))
          .toList()
        ..sort();

  test('fixtures are present', () => expect(cases.length, greaterThanOrEqualTo(9)));

  for (final name in cases) {
    group(name, () {
      final bytes = File('${_dir.path}/$name.bin').readAsBytesSync();
      final expected = jsonDecode(File('${_dir.path}/$name.json').readAsStringSync());

      test('decodes to the expected JSON', () {
        final frame = pb.Frame.fromBuffer(bytes);
        expectJson(frame.toProto3Json(), expected, name);
      });

      test('re-encodes to the same bytes', () {
        final frame = pb.Frame()..mergeFromProto3Json(expected);
        expect(frame.writeToBuffer(), bytes);
      });
    });
  }

  test('unknown fields from a newer bridge are skipped', () {
    final compat = pb.Frame.fromBuffer(File('${_dir.path}/forward_compat_unknown_field.bin').readAsBytesSync());
    final plain = pb.Frame.fromBuffer(File('${_dir.path}/physics_live.bin').readAsBytesSync());
    expect(compat.physics, plain.physics);
    expect(compat.whichPayload(), pb.Frame_Payload.physics);
  });

  test('spot checks', () {
    pb.Frame load(String n) => pb.Frame.fromBuffer(File('${_dir.path}/$n.bin').readAsBytesSync());
    expect(load('physics_reverse').physics.gear, -1);
    expect(load('physics_neutral').physics.hasTyrePressure(), isFalse);
    expect(load('graphics_race').graphics.deltaLapMs, -1250);
    expect(load('static_info').staticInfo.track, 'nürburgring');
    expect(load('empty_frame').whichPayload(), pb.Frame_Payload.notSet);
  });
}
