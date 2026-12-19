import 'dart:async';

import 'package:acc_dashboard/src/app/dependencies.dart';
import 'package:acc_dashboard/src/core/format.dart';
import 'package:acc_dashboard/src/core/palette.dart';
import 'package:acc_dashboard/src/core/selected.dart';
import 'package:acc_dashboard/src/feature/telemetry/controller/dashboard_controller.dart';
import 'package:acc_dashboard/src/feature/telemetry/domain/dashboard.dart';
import 'package:acc_dashboard/src/feature/telemetry/widget/gauges/delta_bar.dart';
import 'package:acc_dashboard/src/feature/telemetry/widget/gauges/flag.dart';
import 'package:acc_dashboard/src/feature/telemetry/widget/gauges/fuel_bar.dart';
import 'package:acc_dashboard/src/feature/telemetry/widget/gauges/gear_speed.dart';
import 'package:acc_dashboard/src/feature/telemetry/widget/gauges/link_indicator.dart';
import 'package:acc_dashboard/src/feature/telemetry/widget/gauges/rpm_bar.dart';
import 'package:acc_dashboard/src/feature/telemetry/widget/gauges/tyres.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

/// The landscape, always-on, full-screen dashboard.
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({this.controller, super.key});

  /// Injected in tests; by default built from [DependenciesScope].
  final DashboardController? controller;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late final DashboardController _controller =
      widget.controller ?? DashboardController(service: DependenciesScope.of(context).telemetryService);
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    unawaited(
      SystemChrome.setPreferredOrientations(const [DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight]),
    );
    unawaited(SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky));
    unawaited(WakelockPlus.enable().catchError((Object _) {}));
    // Background: pause the client; foreground: check the link at once.
    _lifecycle = AppLifecycleListener(onPause: _controller.suspend, onResume: _controller.resume);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _controller.disconnect();
    if (widget.controller == null) _controller.dispose();
    unawaited(WakelockPlus.disable().catchError((Object _) {}));
    unawaited(SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge));
    unawaited(SystemChrome.setPreferredOrientations(const []));
    super.dispose();
  }

  Widget _sel<T>(T Function(Dashboard d) selector, Widget Function(BuildContext, T) builder) => RepaintBoundary(
    child: Selected<Dashboard, T>(controller: _controller, selector: selector, builder: builder),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Palette.background,
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 6, 12, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 34,
              child: _TopBar(sel: _sel, onExit: () => Navigator.of(context).maybePop()),
            ),
            const SizedBox(height: 6),
            Expanded(
              flex: 12,
              child: _sel(
                (d) => (d.rpmRatio, d.shiftLight, d.physics.rpm),
                (_, v) => RpmBar(ratio: v.$1, shiftLight: v.$2, rpm: v.$3),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              flex: 88,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    flex: 30,
                    child: _sel(
                      (d) => (d.physics.tyrePressure, d.physics.tyreCoreTemp, d.physics.brakeTemp),
                      (_, v) => CustomPaint(
                        painter: TyresPainter(pressure: v.$1, coreTemp: v.$2, brakeTemp: v.$3),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 36,
                    child: _sel(
                      (d) => (d.physics.gear.label, d.physics.speedKmh.round(), d.shiftLight == ShiftLight.shift),
                      (_, v) => CustomPaint(
                        painter: GearSpeedPainter(gear: v.$1, speedKmh: v.$2, shift: v.$3),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(flex: 34, child: _Timing(sel: _sel)),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

typedef _Sel = Widget Function<T>(T Function(Dashboard d) selector, Widget Function(BuildContext, T) builder);

class _TopBar extends StatelessWidget {
  const _TopBar({required this.sel, required this.onExit});

  final _Sel sel;
  final VoidCallback onExit;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      sel(
        (d) => (d.link, d.bridge),
        (_, v) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox.square(
              dimension: 18,
              child: CustomPaint(painter: LinkIndicatorPainter(linkLevel(v.$1, v.$2?.state))),
            ),
            const SizedBox(width: 6),
            Text(linkLabel(v.$1, v.$2), style: const TextStyle(color: Palette.textDim, fontSize: 13)),
          ],
        ),
      ),
      const SizedBox(width: 16),
      sel(
        (d) => (d.graphics.position, d.graphics.completedLaps),
        (_, v) => _Label('P${v.$1 > 0 ? v.$1 : '-'}   LAP ${v.$2 + 1}'),
      ),
      const SizedBox(width: 16),
      Expanded(
        child: sel(
          (d) => d.graphics.flag,
          (_, flag) => SizedBox.expand(child: CustomPaint(painter: FlagPainter(flag))),
        ),
      ),
      const SizedBox(width: 16),
      sel((d) => (d.graphics.tcLevel, d.physics.tcActive), (_, v) => _Aid(name: 'TC', level: v.$1, active: v.$2)),
      const SizedBox(width: 10),
      sel((d) => (d.graphics.absLevel, d.physics.absActive), (_, v) => _Aid(name: 'ABS', level: v.$1, active: v.$2)),
      IconButton(
        onPressed: onExit,
        tooltip: 'Disconnect',
        icon: const Icon(Icons.close, color: Palette.textDim, size: 20),
        padding: EdgeInsets.zero,
      ),
    ],
  );
}

class _Label extends StatelessWidget {
  const _Label(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(color: Palette.text, fontSize: 18, fontWeight: FontWeight.w700),
  );
}

/// A driving aid level; highlighted while it intervenes.
class _Aid extends StatelessWidget {
  const _Aid({required this.name, required this.level, required this.active});

  final String name;
  final int level;
  final bool active;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(
      color: active ? Palette.amber : Palette.panel,
      borderRadius: BorderRadius.circular(4),
      border: Border.all(color: Palette.panelBorder),
    ),
    child: Text(
      '$name $level',
      style: TextStyle(color: active ? Colors.black : Palette.text, fontSize: 16, fontWeight: FontWeight.w700),
    ),
  );
}

class _Timing extends StatelessWidget {
  const _Timing({required this.sel});

  final _Sel sel;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Expanded(
        flex: 30,
        child: sel(
          (d) => (d.graphics.delta, d.graphics.bestLap != null),
          (_, v) => CustomPaint(
            painter: DeltaBarPainter(delta: v.$1, available: v.$2),
          ),
        ),
      ),
      const SizedBox(height: 8),
      Expanded(
        flex: 46,
        child: sel(
          (d) => (d.graphics.currentLap.inMilliseconds ~/ 100, d.graphics.lastLap, d.graphics.bestLap),
          (_, v) => _LapTimes(
            current: Duration(milliseconds: v.$1 * 100),
            last: v.$2,
            best: v.$3,
          ),
        ),
      ),
      const SizedBox(height: 8),
      Expanded(
        flex: 24,
        child: sel(
          (d) => (
            (d.physics.fuel * 10).round() / 10,
            d.session?.maxFuel ?? 0,
            d.fuelLapsLeft == null ? null : (d.fuelLapsLeft! * 10).round() / 10,
          ),
          (_, v) => CustomPaint(
            painter: FuelBarPainter(fuel: v.$1, maxFuel: v.$2, lapsLeft: v.$3),
          ),
        ),
      ),
    ],
  );
}

class _LapTimes extends StatelessWidget {
  const _LapTimes({required this.current, required this.last, required this.best});

  final Duration current;
  final Duration? last;
  final Duration? best;

  @override
  Widget build(BuildContext context) => FittedBox(
    alignment: Alignment.centerLeft,
    child: Table(
      defaultColumnWidth: const IntrinsicColumnWidth(),
      children: [
        _row('CUR', current, Palette.text),
        _row('LAST', last, Palette.text),
        _row('BEST', best, Palette.green),
      ],
    ),
  );

  TableRow _row(String label, Duration? time, Color color) => TableRow(
    children: [
      Padding(
        padding: const EdgeInsets.only(right: 12),
        child: Text(label, style: const TextStyle(color: Palette.textDim, fontSize: 16)),
      ),
      Text(
        // Tenths are enough while the lap runs; the row would flicker otherwise.
        label == 'CUR' ? formatLap(time).substring(0, formatLap(time).length - 2) : formatLap(time),
        style: TextStyle(
          color: color,
          fontSize: 26,
          fontWeight: FontWeight.w700,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    ],
  );
}
