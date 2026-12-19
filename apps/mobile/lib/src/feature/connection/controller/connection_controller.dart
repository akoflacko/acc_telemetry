import 'package:acc_dashboard/src/feature/connection/domain/server_address.dart';
import 'package:acc_dashboard/src/feature/telemetry/service/telemetry_service.dart';
import 'package:control/control.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'connection_controller.freezed.dart';

/// State of the connection screen.
@freezed
sealed class ConnectionFormState with _$ConnectionFormState {
  /// Reading the last address.
  const factory ConnectionFormState.loading() = ConnectionFormLoading;

  /// Waiting for input; [saved] prefills the form.
  const factory ConnectionFormState.ready({ServerAddress? saved, String? error}) = ConnectionFormReady;

  /// The address was saved and the client is connecting: open the dashboard.
  const factory ConnectionFormState.submitted(ServerAddress address) = ConnectionFormSubmitted;
}

/// Loads and submits the bridge address. Sequential: a submit issued while
/// the last address is still loading runs after it.
final class ConnectionController extends StateController<ConnectionFormState> with SequentialControllerHandler {
  ConnectionController({required TelemetryService service})
    : _service = service,
      super(initialState: const ConnectionFormState.loading());

  final TelemetryService _service;

  ServerAddress? get _saved => switch (state) {
    ConnectionFormReady(:final saved) => saved,
    ConnectionFormSubmitted(:final address) => address,
    ConnectionFormLoading() => null,
  };

  void load() => handle(
    () async => setState(ConnectionFormState.ready(saved: await _service.lastAddress())),
    error: (e, _) async => setState(ConnectionFormState.ready(error: 'Cannot read settings: $e')),
    name: 'load',
  );

  void submit(String host, String port) => handle(
    () async {
      final error = ServerAddress.validateHost(host) ?? ServerAddress.validatePort(port);
      if (error != null) {
        setState(ConnectionFormState.ready(saved: _saved, error: error));
        return;
      }
      final address = ServerAddress(host: host.trim(), port: int.parse(port.trim()));
      await _service.connect(address);
      setState(ConnectionFormState.submitted(address));
    },
    error: (e, _) async => setState(ConnectionFormState.ready(saved: _saved, error: '$e')),
    name: 'submit',
  );

  /// A scanned QR code: connect right away when it is a bridge address.
  void submitScanned(String raw) => handle(
    () async {
      final address = ServerAddress.fromScan(raw);
      if (address == null) {
        setState(ConnectionFormState.ready(saved: _saved, error: 'QR-код не похож на адрес моста: $raw'));
        return;
      }
      await _service.connect(address);
      setState(ConnectionFormState.submitted(address));
    },
    error: (e, _) async => setState(ConnectionFormState.ready(saved: _saved, error: '$e')),
    name: 'submitScanned',
  );

  /// Back from the dashboard: show the form again.
  void reset() => handle(() async => setState(ConnectionFormState.ready(saved: _saved)), name: 'reset');
}
