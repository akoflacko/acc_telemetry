import 'dart:io';
import 'dart:typed_data';

import 'package:acc_dashboard/src/feature/telemetry/data/telemetry_datasource.dart';
import 'package:acc_dashboard/src/feature/telemetry/domain/telemetry.dart';
import 'package:acc_dashboard/src/generated/telemetry.pb.dart' as pb;
import 'package:flutter_test/flutter_test.dart';
import 'package:ws/testing.dart';

Uint8List fixture(String name) => File('../../fixtures/$name.bin').readAsBytesSync();

Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 20));

void main() {
  late FakeWebSocketServer server;
  late WsTelemetryDataSource source;

  setUp(() {
    server = FakeWebSocketServer();
    source = WsTelemetryDataSource(transport: server);
  });

  tearDown(() => source.close());

  test('decodes binary messages into frames', () async {
    final frames = <pb.Frame>[];
    final sub = source.frames.listen(frames.add);
    source.connect(Uri.parse('ws://192.168.1.20:9100/'));
    await settle();
    expect(server.connections, hasLength(1));
    expect(server.last.request.url.toString(), 'ws://192.168.1.20:9100/');

    server.last
      ..sendBinary(fixture('status_live_mock'))
      ..sendBinary(fixture('static_info'))
      ..sendBinary(fixture('physics_live'));
    await settle();

    expect(frames.map((f) => f.whichPayload()), [
      pb.Frame_Payload.status,
      pb.Frame_Payload.staticInfo,
      pb.Frame_Payload.physics,
    ]);
    expect(frames.last.physics.rpm, 7840);
    await sub.cancel();
  });

  test('skips garbage without dropping the connection', () async {
    final frames = <pb.Frame>[];
    final sub = source.frames.listen(frames.add);
    source.connect(Uri.parse('ws://pc:9100/'));
    await settle();
    server.last
      ..sendBinary(Uint8List.fromList([0xFF, 0xFF, 0xFF]))
      ..sendBinary(fixture('graphics_race'));
    await settle();
    expect(frames, hasLength(1));
    expect(frames.single.graphics.position, 3);
    expect(source.linkState, const LinkState.connected());
    await sub.cancel();
  });

  test('link states follow the client and reconnect after a drop', () async {
    final states = <LinkState>[];
    final sub = source.link.listen(states.add);
    expect(source.linkState, isA<LinkIdle>());

    source.connect(Uri.parse('ws://pc:9100/'));
    await settle();
    expect(states.first, const LinkState.connecting(attempt: 0)); // ws counts attempts from 0
    expect(states.last, const LinkState.connected());
    expect(source.linkState, const LinkState.connected());

    server.last.drop();
    await settle();
    expect(states.whereType<LinkReconnecting>(), isNotEmpty);
    final reconnecting = states.whereType<LinkReconnecting>().first;
    expect(reconnecting.delay, lessThanOrEqualTo(const Duration(seconds: 5)));

    // The package reconnects by itself after the backoff delay.
    await Future<void>.delayed(reconnecting.delay + const Duration(milliseconds: 100));
    expect(server.connections, hasLength(2));
    expect(source.linkState, const LinkState.connected());

    await source.disconnect();
    await settle();
    expect(source.linkState, isA<LinkIdle>());
    await sub.cancel();
  });

  test('refused connections keep retrying with backoff', () async {
    server.autoAccept = false;
    final states = <LinkState>[];
    final sub = source.link.listen(states.add);
    source.connect(Uri.parse('ws://pc:9100/'));
    await settle();
    server.last.reject(503);
    await settle();
    expect(states.last, isA<LinkReconnecting>());
    expect((states.last as LinkReconnecting).attempt, greaterThanOrEqualTo(1));
    await sub.cancel();
  });

  test('backoff and heartbeat are configured in WebSocketOptions', () {
    final o = WsTelemetryDataSource.options();
    expect(o.reconnect.enabled, isTrue);
    expect(o.reconnect.maxDelay, const Duration(seconds: 5));
    expect(o.heartbeat, isNotNull);
    expect(o.heartbeat!.interval, const Duration(seconds: 2));
  });
}
