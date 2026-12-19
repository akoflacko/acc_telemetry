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
    if (h.contains(RegExp(r'[\s/:]'))) return 'Only the address, e.g. 192.168.1.20';
    final ipv4 = RegExp(r'^\d{1,3}(\.\d{1,3}){3}$');
    if (RegExp(r'^[\d.]+$').hasMatch(h)) {
      if (!ipv4.hasMatch(h) || h.split('.').any((p) => int.parse(p) > 255)) {
        return 'Not a valid IPv4 address';
      }
    }
    return null;
  }

  static String? validatePort(String port) {
    final p = int.tryParse(port.trim());
    if (p == null || p < 1 || p > 65535) return 'Port 1–65535';
    return null;
  }
}
