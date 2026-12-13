import 'package:shared_preferences/shared_preferences.dart';

/// Key-value storage of the last used bridge address.
abstract interface class ConnectionSettingsDataSource {
  Future<({String host, int port})?> read();
  Future<void> write(String host, int port);
}

final class PrefsConnectionSettingsDataSource implements ConnectionSettingsDataSource {
  PrefsConnectionSettingsDataSource(this._prefs);

  static const _hostKey = 'connection.host';
  static const _portKey = 'connection.port';

  final SharedPreferencesAsync _prefs;

  @override
  Future<({String host, int port})?> read() async {
    final host = await _prefs.getString(_hostKey);
    final port = await _prefs.getInt(_portKey);
    if (host == null || port == null) return null;
    return (host: host, port: port);
  }

  @override
  Future<void> write(String host, int port) async {
    await _prefs.setString(_hostKey, host);
    await _prefs.setInt(_portKey, port);
  }
}

/// In-memory storage, for tests.
final class MemoryConnectionSettingsDataSource implements ConnectionSettingsDataSource {
  ({String host, int port})? value;

  @override
  Future<({String host, int port})?> read() async => value;

  @override
  Future<void> write(String host, int port) async => value = (host: host, port: port);
}
