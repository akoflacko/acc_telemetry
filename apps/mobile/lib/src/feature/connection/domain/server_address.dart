import 'package:freezed_annotation/freezed_annotation.dart';

part 'server_address.freezed.dart';

/// Default port of the bridge (`acc-bridge --port`).
const int kDefaultBridgePort = 9100;

/// Address of the bridge on the PC.
@freezed
abstract class ServerAddress with _$ServerAddress {
  const factory ServerAddress({required String host, @Default(kDefaultBridgePort) int port}) = _ServerAddress;

  const ServerAddress._();

  /// The WebSocket URL of the bridge.
  Uri get uri => Uri(scheme: 'ws', host: host, port: port, path: '/');

  @override
  String toString() => '$host:$port';

  /// Validates user input. Returns an error message, or null when valid.
  static String? validateHost(String host) {
    final h = host.trim();
    if (h.isEmpty) return 'Enter the IP address of the PC';
    if (!RegExp(r'^[A-Za-z0-9.-]+$').hasMatch(h)) return 'Only the address, e.g. 192.168.1.20';
    final ipv4 = RegExp(r'^\d{1,3}(\.\d{1,3}){3}$');
    if (RegExp(r'^[\d.]+$').hasMatch(h)) {
      if (!ipv4.hasMatch(h) || h.split('.').any((p) => int.parse(p) > 255)) {
        return 'Not a valid IPv4 address';
      }
    }
    return null;
  }

  /// Parses the text of a QR code shown by the bridge or the desktop app
  /// (`ws://192.168.1.20:9100/`); `host:port` is accepted too. Returns null
  /// when it is not a bridge address.
  static ServerAddress? fromScan(String raw) {
    final text = raw.trim();
    final uri = Uri.tryParse(text.contains('://') ? text : 'ws://$text');
    if (uri == null || !(uri.scheme == 'ws' || uri.scheme == 'http')) return null;
    final host = uri.host;
    if (host.isEmpty || validateHost(host) != null) return null;
    final port = uri.hasPort ? uri.port : kDefaultBridgePort;
    if (validatePort('$port') != null) return null;
    return ServerAddress(host: host, port: port);
  }

  static String? validatePort(String port) {
    final p = int.tryParse(port.trim());
    if (p == null || p < 1 || p > 65535) return 'Port 1–65535';
    return null;
  }
}
