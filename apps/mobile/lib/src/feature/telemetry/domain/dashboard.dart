import 'package:acc_dashboard/src/feature/telemetry/domain/telemetry.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard.freezed.dart';

/// Shift light state.
enum ShiftLight {
  /// Below the shift window.
  off,

  /// Approaching the limiter: the rev bar turns amber.
  approaching,

  /// Shift now: the indicator blinks.
  shift,
}

/// Everything the dashboard shows: the latest data of every kind plus
/// values derived across them by the telemetry service.
@freezed
abstract class Dashboard with _$Dashboard {
  const factory Dashboard({
    @Default(LinkState.idle()) LinkState link,
    BridgeInfo? bridge,
    SessionInfo? session,
    @Default(PhysicsSample()) PhysicsSample physics,
    @Default(GraphicsSample()) GraphicsSample graphics,

    /// fuel / fuelPerLap; null while the consumption is unknown.
    double? fuelLapsLeft,

    /// rpm / maxRpm, 0..1 (0 while maxRpm is unknown).
    @Default(0) double rpmRatio,
    @Default(ShiftLight.off) ShiftLight shiftLight,
  }) = _Dashboard;

  const Dashboard._();

  /// Data is flowing from a live session.
  bool get isLive => link.isConnected && bridge?.state == BridgeState.live;
}
