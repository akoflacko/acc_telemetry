import 'dart:async';

import 'package:acc_dashboard/src/feature/connection/data/connection_settings_repository.dart';
import 'package:acc_dashboard/src/feature/connection/domain/server_address.dart';
import 'package:acc_dashboard/src/feature/telemetry/data/telemetry_repository.dart';
import 'package:acc_dashboard/src/feature/telemetry/domain/dashboard.dart';
import 'package:acc_dashboard/src/feature/telemetry/domain/telemetry.dart';

/// Logic that spans repositories and message kinds:
/// * connecting also remembers the address (settings + telemetry repositories);
/// * fuel laps left combine physics (fuel) with graphics (fuel per lap);
/// * the shift light combines physics (rpm) with static info (max rpm).
final class TelemetryService {
  TelemetryService({required TelemetryRepository telemetry, required ConnectionSettingsRepository settings})
    : _telemetry = telemetry,
      _settings = settings {
    _current = Dashboard(link: telemetry.linkState);
    _subscriptions = [
      telemetry.events.listen(_onEvent),
      telemetry.link.listen((link) => _emit(_current.copyWith(link: link))),
    ];
  }

  /// Share of max rpm where the rev bar turns amber.
  static const approachRatio = 0.90;

  /// Share of max rpm where the shift indicator blinks.
  static const shiftRatio = 0.97;

  final TelemetryRepository _telemetry;
  final ConnectionSettingsRepository _settings;
  final StreamController<Dashboard> _updates = StreamController<Dashboard>.broadcast(sync: true);
  late final List<StreamSubscription<Object?>> _subscriptions;
  late Dashboard _current;

  Dashboard get current => _current;

  /// Every change of [current].
  Stream<Dashboard> get updates => _updates.stream;

  Future<ServerAddress?> lastAddress() => _settings.lastAddress();

  /// Remembers [address] and connects to it.
  Future<void> connect(ServerAddress address) async {
    await _settings.saveAddress(address);
    _emit(const Dashboard()); // a new bridge: forget the old session
    _telemetry.connect(address.uri);
  }

  Future<void> disconnect() => _telemetry.disconnect();

  void suspend() => _telemetry.suspend();

  void resume() => _telemetry.resume();

  void _onEvent(TelemetryEvent event) {
    final next = switch (event) {
      PhysicsEvent(:final sample) => _current.copyWith(physics: sample),
      GraphicsEvent(:final sample) => _current.copyWith(graphics: sample),
      SessionEvent(:final info) => _current.copyWith(session: info),
      BridgeEvent(:final info) => _current.copyWith(bridge: info),
    };
    _emit(derive(next));
  }

  /// Recomputes the cross-message values.
  static Dashboard derive(Dashboard d) {
    final perLap = d.graphics.fuelPerLap;
    final maxRpm = d.session?.maxRpm ?? 0;
    final ratio = maxRpm > 0 ? (d.physics.rpm / maxRpm).clamp(0.0, 1.0) : 0.0;
    return d.copyWith(
      fuelLapsLeft: perLap > 0 ? d.physics.fuel / perLap : null,
      rpmRatio: ratio,
      shiftLight: switch (ratio) {
        _ when maxRpm <= 0 => ShiftLight.off,
        >= shiftRatio => ShiftLight.shift,
        >= approachRatio => ShiftLight.approaching,
        _ => ShiftLight.off,
      },
    );
  }

  void _emit(Dashboard next) {
    if (next == _current) return;
    _current = next;
    if (!_updates.isClosed) _updates.add(next);
  }

  Future<void> dispose() async {
    for (final s in _subscriptions) {
      await s.cancel();
    }
    await _updates.close();
  }
}
