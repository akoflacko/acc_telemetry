import 'dart:async';
import 'dart:developer' as developer;
import 'dart:typed_data';

import 'package:acc_dashboard/src/feature/telemetry/domain/telemetry.dart';
import 'package:acc_dashboard/src/generated/telemetry.pb.dart' as pb;
import 'package:ws/transport.dart' show WebSocketTransport;
import 'package:ws/ws.dart';

/// Raw access to the bridge: the WebSocket client and protobuf decoding.
///
/// The `ws` package does not leave this file: connection states are mapped
/// to [LinkState] here. Decoded [pb.Frame]s go only to the repository of this
/// feature, which maps them to domain models.
abstract interface class TelemetryDataSource {
  /// Decoded frames, one per binary WebSocket message.
  Stream<pb.Frame> get frames;

  /// Connection state changes, built on `WebSocketClient.states`.
  Stream<LinkState> get link;

  LinkState get linkState;

  /// Connects (or switches) to [url]. Reconnects and heartbeat are handled by
  /// the WebSocket client according to [WsTelemetryDataSource.options].
  /// Returns without waiting for the connection.
  void connect(Uri url);

  Future<void> disconnect();

  /// App went to the background.
  void suspend();

  /// App is back in the foreground or the network changed.
  void resume();

  Future<void> close();
}

final class WsTelemetryDataSource implements TelemetryDataSource {
  WsTelemetryDataSource({WebSocketTransport? transport})
    : _client = WebSocketClient.binary(options: options(transport: transport)) {
    _linkState = mapState(_client.state);
    _states = _client.states.listen((s) => _linkState = mapState(s));
  }

  /// Reconnect backoff and heartbeat, tuned for a LAN peer: retry quickly,
  /// notice a dead Wi-Fi link within ~5 s.
  static WebSocketOptions<Uint8List> options({WebSocketTransport? transport}) => WebSocketOptions<Uint8List>(
    connectTimeout: const Duration(seconds: 4),
    reconnect: const WebSocketReconnect(
      minDelay: Duration(milliseconds: 300),
      maxDelay: Duration(seconds: 5),
      stableAfter: Duration(seconds: 3),
    ),
    heartbeat: const WebSocketHeartbeat(interval: Duration(seconds: 2), timeout: Duration(seconds: 3)),
    // A frame is < 200 bytes; anything huge is not from the bridge.
    maxMessageSize: 64 << 10,
    transport: transport,
  );

  final WebSocketClient<Uint8List> _client;
  late final StreamSubscription<WebSocketState> _states;
  late LinkState _linkState;

  @override
  late final Stream<pb.Frame> frames = _client.messages.map(_decode).where((f) => f != null).cast<pb.Frame>();

  @override
  late final Stream<LinkState> link = _client.states.map(mapState);

  @override
  LinkState get linkState => _linkState;

  static pb.Frame? _decode(Uint8List bytes) {
    try {
      return pb.Frame.fromBuffer(bytes);
    } on Object catch (e) {
      developer.log('dropping undecodable frame (${bytes.length} bytes): $e', name: 'telemetry');
      return null;
    }
  }

  /// `ws` state -> domain [LinkState].
  static LinkState mapState(WebSocketState state) => switch (state) {
    WebSocketState$Connecting(:final attempt) => LinkState.connecting(attempt: attempt),
    WebSocketState$Open() => const LinkState.connected(),
    WebSocketState$Reconnecting(:final attempt, :final delay, :final cause) => LinkState.reconnecting(
      attempt: attempt,
      delay: delay,
      reason: cause.message,
    ),
    WebSocketState$Suspended() => const LinkState.suspended(),
    WebSocketState$Disconnected(:final error) => LinkState.idle(reason: error?.message),
    WebSocketState$Disconnecting() || WebSocketState$Closed() => const LinkState.idle(),
  };

  @override
  void connect(Uri url) {
    // Completes on the first open; failures are reported through `states`
    // and retried by the client, so the future itself is not awaited.
    _client.connect(url.toString()).ignore();
  }

  @override
  Future<void> disconnect() => _client.disconnect();

  @override
  void suspend() => _client.suspend();

  @override
  void resume() => _client.resume().ignore();

  @override
  Future<void> close() async {
    await _states.cancel();
    await _client.close();
  }
}
