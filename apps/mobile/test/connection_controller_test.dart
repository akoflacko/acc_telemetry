import 'package:acc_dashboard/src/feature/connection/controller/connection_controller.dart';
import 'package:acc_dashboard/src/feature/connection/domain/server_address.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes.dart';

Future<void> idle(ConnectionController c) async {
  while (c.isProcessing) {
    await Future<void>.delayed(Duration.zero);
  }
}

void main() {
  test('loads the saved address', () async {
    final s = makeService();
    s.storage.value = (host: '192.168.0.7', port: 9101);
    final c = ConnectionController(service: s.service)..load();
    await idle(c);
    expect(c.state, const ConnectionFormState.ready(saved: ServerAddress(host: '192.168.0.7', port: 9101)));
  });

  test('a corrupt saved address is ignored', () async {
    final s = makeService();
    s.storage.value = (host: '999.1.1.1', port: 9100);
    final c = ConnectionController(service: s.service)..load();
    await idle(c);
    expect(c.state, const ConnectionFormState.ready());
  });

  test('rejects invalid input', () async {
    final s = makeService();
    final c = ConnectionController(service: s.service)
      ..load()
      ..submit('', '9100');
    await idle(c);
    expect(c.state, isA<ConnectionFormReady>());
    expect((c.state as ConnectionFormReady).error, isNotNull);
    c.submit('192.168.1.2', '70000');
    await idle(c);
    expect((c.state as ConnectionFormReady).error, contains('Port'));
    expect(s.telemetry.connected, isEmpty);
  });

  test('submit saves, connects and reports submitted', () async {
    final s = makeService();
    final c = ConnectionController(service: s.service)
      ..load()
      ..submit(' 192.168.1.20 ', '9100');
    await idle(c);
    expect(c.state, const ConnectionFormState.submitted(ServerAddress(host: '192.168.1.20')));
    expect(s.storage.value, (host: '192.168.1.20', port: 9100));
    expect(s.telemetry.connected.single.toString(), 'ws://192.168.1.20:9100/');
    c.reset();
    await idle(c);
    expect(c.state, const ConnectionFormState.ready(saved: ServerAddress(host: '192.168.1.20')));
  });

  test('host validation', () {
    expect(ServerAddress.validateHost('192.168.1.1'), isNull);
    expect(ServerAddress.validateHost('gaming-pc.local'), isNull);
    expect(ServerAddress.validateHost('192.168.1'), isNotNull);
    expect(ServerAddress.validateHost('ws://1.2.3.4'), isNotNull);
    expect(ServerAddress.validatePort('0'), isNotNull);
    expect(ServerAddress.validatePort('9100'), isNull);
  });

  test('QR codes: ws://host:port/ and host:port', () {
    expect(ServerAddress.fromScan('ws://192.168.1.20:9100/'), const ServerAddress(host: '192.168.1.20'));
    expect(ServerAddress.fromScan(' 192.168.1.21:9200 '), const ServerAddress(host: '192.168.1.21', port: 9200));
    expect(
      ServerAddress.fromScan('ws://gaming-pc.local:9300'),
      const ServerAddress(host: 'gaming-pc.local', port: 9300),
    );
    expect(ServerAddress.fromScan('ws://10.0.0.5'), const ServerAddress(host: '10.0.0.5'));
    expect(ServerAddress.fromScan('https://example.com/'), isNull);
    expect(ServerAddress.fromScan('hello world'), isNull);
    expect(ServerAddress.fromScan('ws://999.1.1.1:9100/'), isNull);
    expect(ServerAddress.fromScan(''), isNull);
  });

  test('a scanned bridge QR code connects right away', () async {
    final s = makeService();
    final c = ConnectionController(service: s.service)
      ..load()
      ..submitScanned('ws://192.168.1.20:9100/');
    await idle(c);
    expect(c.state, const ConnectionFormState.submitted(ServerAddress(host: '192.168.1.20')));
    expect(s.telemetry.connected.single.toString(), 'ws://192.168.1.20:9100/');
    expect(s.storage.value, (host: '192.168.1.20', port: 9100), reason: 'remembered like a typed address');
  });

  test('a foreign QR code shows an error and does not connect', () async {
    final s = makeService();
    final c = ConnectionController(service: s.service)
      ..load()
      ..submitScanned('https://example.com/menu');
    await idle(c);
    expect((c.state as ConnectionFormReady).error, contains('QR'));
    expect(s.telemetry.connected, isEmpty);
  });
}
