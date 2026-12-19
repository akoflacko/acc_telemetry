import 'dart:typed_data';

import 'package:acc_desktop/src/rust/api/analysis.dart' as rust;
import 'package:acc_desktop/src/rust/api/game.dart' as rust;
import 'package:acc_desktop/src/rust/api/laps.dart' as rust;
import 'package:acc_shared/acc_shared.dart';

/// FRB DTOs -> domain. Used only by the repositories of this feature.
abstract final class LapsMapper {
  static Duration _ms(num ms) => Duration(microseconds: (ms * 1000).round());

  static DateTime _date(String iso) => DateTime.tryParse(iso)?.toLocal() ?? DateTime.fromMillisecondsSinceEpoch(0);

  static Lap lap(rust.LapDto l) => Lap(
    id: l.id,
    sessionId: l.sessionId,
    track: l.track,
    carModel: l.carModel,
    lapNumber: l.lapNumber,
    lapTime: l.lapTimeMs == null ? null : Duration(milliseconds: l.lapTimeMs!),
    sectors: [for (final s in l.sectorMs) Duration(milliseconds: s)],
    flags: LapFlags(valid: l.valid, complete: l.complete, outLap: l.outLap, inLap: l.inLap, pit: l.pit),
    isBest: l.isBest,
    imported: l.imported,
    conditions: LapConditions(airTemp: l.airTemp, roadTemp: l.roadTemp, grip: l.grip, rain: l.rain),
    setupName: l.setupName,
    note: l.note,
    recordedAt: _date(l.recordedAt),
    trackLength: l.trackLengthM,
  );

  static Session session(rust.SessionDto s) => Session(
    id: s.id,
    startedAt: _date(s.startedAt),
    track: s.track,
    carModel: s.carModel,
    sessionType: s.sessionType,
    source: s.source,
  );

  static TrackCar pair(rust.TrackCarDto p) => TrackCar(track: p.track, carModel: p.carModel);

  static LapEvent event(rust.LapEventDto e) => switch (e) {
    rust.LapEventDto_SessionStarted(:final sessionId, :final track, :final carModel) => LapEvent.sessionStarted(
      sessionId: sessionId,
      track: track,
      carModel: carModel,
    ),
    rust.LapEventDto_LapSaved(:final lapId, :final lapNumber, :final lapTimeMs, :final clean, :final isBest) =>
      LapEvent.lapSaved(
        lapId: lapId,
        lapNumber: lapNumber,
        lapTime: lapTimeMs == null ? null : Duration(milliseconds: lapTimeMs),
        clean: clean,
        isBest: isBest,
      ),
    rust.LapEventDto_Error(:final message) => LapEvent.error(message),
  };

  static List<Float32List> _wheels(Float32List flat) {
    final n = flat.length ~/ 4;
    return [for (var w = 0; w < 4; w++) Float32List.sublistView(flat, w * n, (w + 1) * n)];
  }

  static Channels channels(rust.ChannelsDto c) => Channels(
    time: c.timeMs,
    speed: c.speedKmh,
    gas: c.gas,
    brake: c.brake,
    steer: c.steer,
    gear: c.gear,
    pressure: _wheels(c.pressure),
    tyreTemp: _wheels(c.tyreTemp),
  );

  static SegmentMetrics metrics(rust.MetricsDto m) => SegmentMetrics(
    time: _ms(m.timeMs),
    entrySpeed: m.entrySpeedKmh,
    exitSpeed: m.exitSpeedKmh,
    minSpeed: m.minSpeedKmh,
    minSpeedPos: m.minSpeedPos,
    brakeStartPos: m.brakeStartPos,
    brakePeak: m.brakePeak,
    brakeReleasePos: m.brakeReleasePos,
    fullThrottlePos: m.fullThrottlePos,
  );

  static TyreStats tyre(rust.TyreDto t) => TyreStats(
    wheel: t.wheel,
    pressureMin: t.pressureMin,
    pressureAvg: t.pressureAvg,
    pressureMax: t.pressureMax,
    inWindow: t.inWindow,
    low: t.low,
    high: t.high,
    tempAvg: t.tempAvgC,
    tempMax: t.tempMaxC,
  );

  static CarTrace trace(rust.TraceDto t) => CarTrace(
    time: t.timeMs,
    x: t.x,
    z: t.z,
    heading: t.heading,
    headingMeasured: t.headingMeasured,
    shape: CarShape(frontAxle: t.shape.frontAxleM, rearAxle: t.shape.rearAxleM, trackWidth: t.shape.trackWidthM),
  );

  static TrackEdges? edges(rust.TrackEdgesDto? e) =>
      e == null ? null : TrackEdges(leftX: e.leftX, leftZ: e.leftZ, rightX: e.rightX, rightZ: e.rightZ);

  static LiveTrack liveTrack(rust.LiveTrackDto t) =>
      LiveTrack(edges: edges(t.edges), best: t.best == null ? null : trace(t.best!));

  static LapAnalysis analysis(rust.LapAnalysisDto a) => LapAnalysis(
    lap: lap(a.lap),
    reference: lap(a.reference),
    trackName: a.trackName,
    cornersProvisional: a.cornersProvisional,
    pos: a.pos,
    delta: a.deltaMs,
    lapChannels: channels(a.lapChannels),
    referenceChannels: channels(a.referenceChannels),
    mapX: a.mapX,
    mapZ: a.mapZ,
    lapTrace: trace(a.lapTrace),
    referenceTrace: trace(a.referenceTrace),
    edges: edges(a.edges),
    segments: [
      for (final s in a.segments)
        SegmentResult(
          index: s.index,
          name: s.name,
          isCorner: s.isCorner,
          start: s.start,
          end: s.end,
          delta: _ms(s.deltaMs),
          lap: metrics(s.lap),
          reference: metrics(s.reference),
        ),
    ],
    tyres: [for (final t in a.tyres) tyre(t)],
    referenceTyres: [for (final t in a.referenceTyres) tyre(t)],
    pressureLow: a.pressureLow,
    pressureHigh: a.pressureHigh,
    trackLength: a.trackLengthM,
  );

  static Theoretical? theoretical(rust.TheoreticalDto? t) => t == null
      ? null
      : Theoretical(
          total: _ms(t.totalMs),
          parts: [
            for (var i = 0; i < t.partNames.length; i++)
              TheoreticalPart(name: t.partNames[i], time: _ms(t.partMs[i]), lapId: t.partLapIds[i].toInt()),
          ],
        );

  static Overview overview(rust.OverviewDto o) => Overview(
    pair: TrackCar(track: o.track, carModel: o.carModel),
    trackName: o.trackName,
    bestLap: o.bestLap == null ? null : lap(o.bestLap!),
    mapX: o.mapX,
    mapZ: o.mapZ,
    bySectors: theoretical(o.bySectors),
    bySegments: theoretical(o.bySegments),
    lastSession: o.lastSession == null ? null : session(o.lastSession!),
    lastSessionLaps: [for (final l in o.lastSessionLaps) lap(l)],
  );

  static Progress progress(rust.ProgressDto p) => Progress(
    segmentNames: p.segmentNames,
    days: [
      for (final d in p.days)
        DayProgress(
          day: DateTime.tryParse(d.day) ?? DateTime(2000),
          bestLap: Duration(milliseconds: d.bestLapMs),
          laps: d.laps,
          bestSegmentMs: [for (final v in d.bestSegmentMs) v.toDouble()],
        ),
    ],
  );
}
