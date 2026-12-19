import 'package:acc_dashboard/src/feature/connection/data/connection_settings_datasource.dart';
import 'package:acc_dashboard/src/feature/connection/domain/server_address.dart';

/// The last bridge address the user connected to.
abstract interface class ConnectionSettingsRepository {
  Future<ServerAddress?> lastAddress();
  Future<void> saveAddress(ServerAddress address);
}

final class ConnectionSettingsRepositoryImpl implements ConnectionSettingsRepository {
  ConnectionSettingsRepositoryImpl(this._source);

  final ConnectionSettingsDataSource _source;

  @override
  Future<ServerAddress?> lastAddress() async {
    final stored = await _source.read();
    if (stored == null) return null;
    if (ServerAddress.validateHost(stored.host) != null) return null;
    if (ServerAddress.validatePort('${stored.port}') != null) return null;
    return ServerAddress(host: stored.host, port: stored.port);
  }

  @override
  Future<void> saveAddress(ServerAddress address) => _source.write(address.host, address.port);
}
