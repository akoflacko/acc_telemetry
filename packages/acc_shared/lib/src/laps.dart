import 'dart:typed_data';

import 'package:acc_shared/src/car_trace.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'laps.freezed.dart';

/// How a lap was driven.
@freezed
abstract class LapFlags with _$LapFlags {
  const factory LapFlags({
    @Default(true) bool valid,
    @Default(true) bool complete,
    @Default(false) bool outLap,
    @Default(false) bool inLap,
    @Default(false) bool pit,
  }) = _LapFlags;

  const LapFlags._();

  /// Counts for bests and the theoretical best.
  bool get isClean => valid && complete && !outLap && !inLap && !pit;
}

/// Weather and track during a lap.
@freezed
abstract class LapConditions with _$LapConditions {
  const factory LapConditions({
    /// °C
    @Default(0) double airTemp,

    /// °C
    @Default(0) double roadTemp,
    @Default('') String grip,
    @Default('') String rain,
  }) = _LapConditions;
}

/// A recorded (or imported) lap.
@freezed
abstract class Lap with _$Lap {
  const factory Lap({
    required int id,
    required int sessionId,
    required String track,
    required String carModel,
    required int lapNumber,
    Duration? lapTime,
    @Default(<Duration>[]) List<Duration> sectors,
    @Default(LapFlags()) LapFlags flags,
    @Default(false) bool isBest,
    @Default(false) bool imported,
    @Default(LapConditions()) LapConditions conditions,
    String? setupName,
    String? note,
    required DateTime recordedAt,

    /// m
    @Default(0) double trackLength,
  }) = _Lap;
}

/// A driving session.
@freezed
abstract class Session with _$Session {
  const factory Session({
    required int id,
    required DateTime startedAt,
    required String track,
    required String carModel,
    required String sessionType,

    /// live, mock or import
    required String source,
  }) = _Session;
}

/// A track + car pair.
@freezed
abstract class TrackCar with _$TrackCar {
  const factory TrackCar({required String track, required String carModel}) = _TrackCar;

  const TrackCar._();

  @override
  String toString() => '$track · $carModel';
}

/// Recording events.
@freezed
sealed class LapEvent with _$LapEvent {
  const factory LapEvent.sessionStarted({required int sessionId, required String track, required String carModel}) =
      LapEventSessionStarted;
  const factory LapEvent.lapSaved({
    required int lapId,
    required int lapNumber,
    Duration? lapTime,
    required bool clean,
    required bool isBest,
  }) = LapEventLapSaved;
  const factory LapEvent.error(String message) = LapEventError;
}

/// Channels of a lap on the analysis grid (one value per grid point).
@freezed
abstract class Channels with _$Channels {
  const factory Channels({
    /// ms
    required Float32List time,

    /// km/h
    required Float32List speed,
    required Float32List gas,
    required Float32List brake,
    required Float32List steer,
    required Float32List gear,

    /// psi, FL FR RL RR
    required List<Float32List> pressure,

    /// °C, FL FR RL RR
    required List<Float32List> tyreTemp,
  }) = _Channels;
}

/// One lap in one segment. Positions are 0..1 along the lap.
@freezed
abstract class SegmentMetrics with _$SegmentMetrics {
  const factory SegmentMetrics({
    required Duration time,
    required double entrySpeed,
    required double exitSpeed,
    required double minSpeed,
    required double minSpeedPos,
    double? brakeStartPos,
    required double brakePeak,
    double? brakeReleasePos,
    double? fullThrottlePos,
  }) = _SegmentMetrics;
}

/// A corner or straight, lap against reference.
@freezed
abstract class SegmentResult with _$SegmentResult {
  const factory SegmentResult({
    required int index,
    required String name,
    required bool isCorner,
    required double start,

    /// Smaller than [start] across the finish line.
    required double end,

    /// Positive = time lost.
    required Duration delta,
    required SegmentMetrics lap,
    required SegmentMetrics reference,
  }) = _SegmentResult;

  const SegmentResult._();

  bool contains(double pos) => start <= end ? pos >= start && pos < end : pos >= start || pos < end;
}

/// One tyre over a lap.
@freezed
abstract class TyreStats with _$TyreStats {
  const factory TyreStats({
    required String wheel,
    required double pressureMin,
    required double pressureAvg,
    required double pressureMax,

    /// 0..1
    required double inWindow,
    required bool low,
    required bool high,
    required double tempAvg,
    required double tempMax,
  }) = _TyreStats;
}

/// A lap against a reference, everything the track screen shows.
@freezed
abstract class LapAnalysis with _$LapAnalysis {
  const factory LapAnalysis({
    required Lap lap,
    required Lap reference,
    required String trackName,
    required bool cornersProvisional,
    required Float32List pos,

    /// lap − reference, ms
    required Float32List delta,
    required Channels lapChannels,
    required Channels referenceChannels,
    required Float32List mapX,
    required Float32List mapZ,

    /// Both cars over the lap, for the close-up.
    required CarTrace lapTrace,
    required CarTrace referenceTrace,

    /// From the ACC installation; null when not available.
    TrackEdges? edges,
    required List<SegmentResult> segments,
    required List<TyreStats> tyres,
    required List<TyreStats> referenceTyres,
    required double pressureLow,
    required double pressureHigh,
    required double trackLength,
  }) = _LapAnalysis;

  const LapAnalysis._();

  Duration get totalDelta => Duration(microseconds: ((delta.isEmpty ? 0 : delta.last) * 1000).round());
}

/// Best part of a theoretical lap.
@freezed
abstract class TheoreticalPart with _$TheoreticalPart {
  const factory TheoreticalPart({required String name, required Duration time, required int lapId}) = _TheoreticalPart;
}

/// Sum of the best parts of different laps.
@freezed
abstract class Theoretical with _$Theoretical {
  const factory Theoretical({required Duration total, required List<TheoreticalPart> parts}) = _Theoretical;
}

/// Home screen data of a track + car.
@freezed
abstract class Overview with _$Overview {
  const factory Overview({
    required TrackCar pair,
    required String trackName,
    Lap? bestLap,
    required Float32List mapX,
    required Float32List mapZ,
    Theoretical? bySectors,
    Theoretical? bySegments,
    Session? lastSession,
    @Default(<Lap>[]) List<Lap> lastSessionLaps,
  }) = _Overview;

  const Overview._();

  /// Best lap − theoretical best (by segments, else sectors).
  Duration? get gapToTheoretical {
    final best = bestLap?.lapTime;
    final theory = (bySegments ?? bySectors)?.total;
    return best == null || theory == null ? null : best - theory;
  }
}

/// Best per day.
@freezed
abstract class DayProgress with _$DayProgress {
  const factory DayProgress({
    required DateTime day,
    required Duration bestLap,
    required int laps,
    required List<double> bestSegmentMs,
  }) = _DayProgress;
}

/// Progress of a track + car.
@freezed
abstract class Progress with _$Progress {
  const factory Progress({required List<String> segmentNames, required List<DayProgress> days}) = _Progress;
}
