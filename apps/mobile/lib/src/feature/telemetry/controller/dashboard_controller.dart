import 'dart:async';

import 'package:acc_dashboard/src/feature/telemetry/domain/dashboard.dart';
import 'package:acc_dashboard/src/feature/telemetry/service/telemetry_service.dart';
import 'package:control/control.dart';

/// Live dashboard state. Widgets listen to slices of it through
/// [StateController.select], so a physics update repaints only the gauges
/// whose values changed.
///
/// Droppable: a second tap on "disconnect" while one is running is ignored.
final class DashboardController extends StateController<Dashboard> with DroppableControllerHandler {
  DashboardController({required TelemetryService service}) : _service = service, super(initialState: service.current) {
    _subscription = service.updates.listen(setState);
  }

  final TelemetryService _service;
  late final StreamSubscription<Dashboard> _subscription;

  void disconnect() => handle(_service.disconnect, name: 'disconnect');

  /// App lifecycle: pause the connection in the background.
  void suspend() => _service.suspend();

  void resume() => _service.resume();

  @override
  void dispose() {
    _subscription.cancel().ignore();
    super.dispose();
  }
}
