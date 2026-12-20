import 'dart:math' as math;
import 'dart:typed_data';

import 'package:acc_desktop/src/core/palette.dart';
import 'package:acc_shared/acc_shared.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

const lapColor = Color(0xFFFF7A45);
const referenceColor = Color(0xFF4F9DFF);

/// Below this speed the direction of travel, and so the slide, is noise, km/h.
const _minSlideSpeed = 25.0;

/// "занос 4° · корма влево" from a pose, or why there is none.
String slideLabel(CarPose pose, double speed) {
  if (!pose.headingMeasured) return 'угол машины в этом круге не записан';
  if (speed < _minSlideSpeed) return '';
  final degrees = pose.slide * 180 / math.pi;
  if (degrees.abs() < 1) return 'без заноса';
  return 'занос ${degrees.abs().toStringAsFixed(1)}° · корма ${degrees > 0 ? 'влево' : 'вправо'}';
}

/// The map with captions and zoom buttons.
class _Framed extends StatefulWidget {
  const _Framed({
    required this.cars,
    required this.edges,
    required this.lines,
    required this.captions,
    this.loading = false,
  });

  /// The edges are not known yet.
  final bool loading;

  final List<CloseUpCar> cars;
  final TrackEdges? edges;
  final List<CloseUpLine> lines;
  final List<Widget> captions;

  @override
  State<_Framed> createState() => _FramedState();
}

class _FramedState extends State<_Framed> {
  static const _min = 20.0, _max = 320.0;
  double _metres = 60;

  void _zoom(double k) => setState(() => _metres = (_metres * k).clamp(_min, _max));

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(10),
    child: Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          child: CloseUpMap(cars: widget.cars, edges: widget.edges, lines: widget.lines, metres: _metres),
        ),
        Positioned(
          left: 12,
          top: 10,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: widget.captions),
        ),
        Positioned(
          right: 4,
          top: 4,
          child: Column(
            children: [
              IconButton(
                key: const ValueKey('zoom-in'),
                tooltip: 'Ближе',
                onPressed: _metres > _min ? () => _zoom(0.7) : null,
                icon: const Icon(Icons.add),
              ),
              IconButton(
                key: const ValueKey('zoom-out'),
                tooltip: 'Дальше',
                onPressed: _metres < _max ? () => _zoom(1 / 0.7) : null,
                icon: const Icon(Icons.remove),
              ),
            ],
          ),
        ),
        if (widget.edges == null)
          Positioned(
            left: 12,
            bottom: 8,
            child: Text(
              widget.loading
                  ? 'Края трассы появятся, когда машина поедет'
                  : 'Краёв трассы нет: папка ACC не найдена или это другая трасса',
              style: const TextStyle(color: Palette.textDim, fontSize: 12),
            ),
          ),
      ],
    ),
  );
}

Widget _caption(String text, [Color color = Palette.text]) => Text(
  text,
  style: TextStyle(color: color, fontSize: 13, fontFeatures: const [FontFeature.tabularFigures()]),
);

/// Replay of a lap: the car on the real track with the reference car where it
/// was at the same lap time. Shares [cursor] (0..1) with the charts.
class LapReplay extends StatefulWidget {
  const LapReplay({required this.analysis, required this.cursor, this.start, super.key});

  final LapAnalysis analysis;
  final ValueNotifier<double?> cursor;

  /// Where to show the car before anything is pointed at: the selected corner.
  final double? start;

  @override
  State<LapReplay> createState() => _LapReplayState();
}

class _LapReplayState extends State<LapReplay> with SingleTickerProviderStateMixin {
  late final Ticker _ticker = createTicker(_tick);

  /// The cursor disappears when the mouse leaves the charts; the car stays.
  late double _pos = widget.start ?? 0;
  Duration _last = Duration.zero;
  double _speed = 1;

  CarTrace get _lap => widget.analysis.lapTrace;

  @override
  void initState() {
    super.initState();
    widget.cursor.addListener(_follow);
  }

  @override
  void didUpdateWidget(LapReplay old) {
    super.didUpdateWidget(old);
    if (widget.start != null && widget.start != old.start) _pos = widget.start!;
  }

  @override
  void dispose() {
    widget.cursor.removeListener(_follow);
    _ticker.dispose();
    super.dispose();
  }

  void _follow() {
    final c = widget.cursor.value;
    if (c != null) setState(() => _pos = c);
  }

  void _tick(Duration elapsed) {
    final dt = (elapsed - _last).inMicroseconds / 1000;
    _last = elapsed;
    final next = _lap.posAt(_lap.timeAt(_pos) + dt * _speed);
    if (next == null) return _pause();
    widget.cursor.value = next;
  }

  void _play() {
    if (_pos >= 0.9995) _pos = 0;
    _last = Duration.zero;
    _ticker.start();
    setState(() {});
  }

  void _pause() {
    _ticker.stop();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.analysis;
    final car = _lap.poseAt(_pos);
    if (car == null) return const SizedBox.shrink();
    final time = _lap.timeAt(_pos);
    final ghostPos = a.referenceTrace.posAt(time);
    final ghost = ghostPos == null ? null : a.referenceTrace.poseAt(ghostPos);
    double speedAt(Channels c, double pos) => c.speed[(pos * (c.speed.length - 1)).round()];
    final speed = speedAt(a.lapChannels, _pos);
    final samePlace = a.lap.id == a.reference.id;
    return Column(
      children: [
        Expanded(
          child: _Framed(
            cars: [
              CloseUpCar(pose: car, color: lapColor),
              if (ghost != null && !samePlace) CloseUpCar(pose: ghost, color: referenceColor),
            ],
            edges: a.edges,
            lines: [
              if (!samePlace) CloseUpLine(x: a.referenceTrace.x, z: a.referenceTrace.z, color: referenceColor),
              CloseUpLine(x: _lap.x, z: _lap.z, color: lapColor),
            ],
            captions: [
              _caption('${speed.round()} км/ч', lapColor),
              if (!samePlace && ghostPos != null)
                _caption('эталон ${speedAt(a.referenceChannels, ghostPos).round()} км/ч', referenceColor),
              _caption(slideLabel(car, speed), Palette.textDim),
            ],
          ),
        ),
        Row(
          children: [
            IconButton(
              key: const ValueKey('replay-play'),
              tooltip: _ticker.isActive ? 'Пауза' : 'Смотреть круг',
              onPressed: _ticker.isActive ? _pause : _play,
              icon: Icon(_ticker.isActive ? Icons.pause : Icons.play_arrow),
            ),
            Expanded(
              child: Slider(
                key: const ValueKey('replay-slider'),
                value: _pos,
                onChanged: (v) => widget.cursor.value = v,
              ),
            ),
            _caption(formatLapTime(Duration(microseconds: math.max(1, (time * 1000).round())))),
            const SizedBox(width: 12),
            DropdownButton<double>(
              key: const ValueKey('replay-speed'),
              value: _speed,
              underline: const SizedBox.shrink(),
              items: const [
                DropdownMenuItem(value: 0.1, child: Text('×0.1')),
                DropdownMenuItem(value: 0.25, child: Text('×0.25')),
                DropdownMenuItem(value: 0.5, child: Text('×0.5')),
                DropdownMenuItem(value: 1, child: Text('×1')),
                DropdownMenuItem(value: 4, child: Text('×4')),
              ],
              onChanged: (v) => setState(() => _speed = v ?? 1),
            ),
          ],
        ),
      ],
    );
  }
}

/// The live car on the track, with the best lap's car at the same lap time.
class LiveCarView extends StatefulWidget {
  const LiveCarView({
    required this.x,
    required this.z,
    required this.heading,
    required this.shape,
    required this.speed,
    required this.lapClock,
    required this.track,
    super.key,
  });

  /// World position, m.
  final double x;
  final double z;

  /// Direction of the nose, rad; null until the game reports the wheels.
  final double? heading;
  final CarShape shape;

  /// km/h
  final double speed;
  final Duration lapClock;
  final LiveTrack? track;

  @override
  State<LiveCarView> createState() => _LiveCarViewState();
}

class _LiveCarViewState extends State<LiveCarView> {
  /// The line driven so far: a point per metre, about the last kilometre.
  final _x = <double>[];
  final _z = <double>[];
  double? _travel;

  /// Position and heading at the last trail point, for the slide.
  (double, double, double)? _pose;
  double _slide = 0;

  static const _trail = 1000;

  @override
  void initState() {
    super.initState();
    _add();
  }

  @override
  void didUpdateWidget(LiveCarView old) {
    super.didUpdateWidget(old);
    _add();
  }

  void _add() {
    if (_x.isNotEmpty) {
      final dx = widget.x - _x.last, dz = widget.z - _z.last;
      final d = math.sqrt(dx * dx + dz * dz);
      if (d < 1) return;
      if (d > 50) {
        // Back to the pits or a new session.
        _x.clear();
        _z.clear();
        _travel = null;
        _pose = null;
        _slide = 0;
      } else {
        _travel = math.atan2(dz, dx);
      }
    }
    if (widget.heading case final heading?) {
      final now = (widget.x, widget.z, heading);
      if (_pose case final before?) {
        _slide = rearSlide(from: before, to: now, rearAxle: widget.shape.rearAxle);
      }
      _pose = now;
    }
    _x.add(widget.x);
    _z.add(widget.z);
    if (_x.length > _trail) {
      _x.removeAt(0);
      _z.removeAt(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final heading = widget.heading ?? _travel ?? 0;
    // Standing still (or reversing slowly) there is no travel: look along the nose.
    final travel = widget.speed < _minSlideSpeed ? heading : _travel ?? heading;
    final car = CarPose(
      x: widget.x,
      z: widget.z,
      heading: heading,
      travel: travel,
      slide: _slide,
      headingMeasured: widget.heading != null,
      shape: widget.shape,
    );
    final best = widget.track?.best;
    final ghostPos = best?.posAt(widget.lapClock.inMicroseconds / 1000);
    final ghost = ghostPos == null ? null : best?.poseAt(ghostPos);
    return _Framed(
      cars: [
        CloseUpCar(pose: car, color: lapColor),
        if (ghost != null) CloseUpCar(pose: ghost, color: referenceColor),
      ],
      edges: widget.track?.edges,
      loading: widget.track == null,
      lines: [
        if (best != null) CloseUpLine(x: best.x, z: best.z, color: referenceColor),
        CloseUpLine(
          x: Float32List.fromList([..._x, widget.x]),
          z: Float32List.fromList([..._z, widget.z]),
          color: lapColor,
        ),
      ],
      captions: [
        _caption('${widget.speed.round()} км/ч', lapColor),
        if (ghost != null) _caption('лучший круг', referenceColor),
        if (widget.heading != null) _caption(slideLabel(car, widget.speed), Palette.textDim),
      ],
    );
  }
}
