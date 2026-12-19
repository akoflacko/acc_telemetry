import 'package:acc_dashboard/src/core/palette.dart';
import 'package:acc_dashboard/src/feature/telemetry/domain/telemetry.dart';
import 'package:flutter/material.dart';

/// Connection quality at a glance: built on the WebSocket client's `states`
/// (via [LinkState]) and the bridge status.
enum LinkLevel {
  /// Not connected and not trying.
  down,

  /// Connecting or reconnecting.
  trying,

  /// Connected to the bridge, but the game is not live.
  bridgeOnly,

  /// Telemetry is streaming.
  live,
}

LinkLevel linkLevel(LinkState link, BridgeState? bridge) => switch (link) {
  LinkConnected() when bridge == BridgeState.live => LinkLevel.live,
  LinkConnected() => LinkLevel.bridgeOnly,
  LinkConnecting() || LinkReconnecting() => LinkLevel.trying,
  LinkIdle() || LinkSuspended() => LinkLevel.down,
};

String linkLabel(LinkState link, BridgeInfo? bridge) => switch (link) {
  LinkConnected() => switch (bridge?.state) {
    BridgeState.live => bridge!.mock ? 'LIVE · MOCK' : 'LIVE',
    BridgeState.notLive => 'ACC: ${bridge!.accStatus.name.toUpperCase()}',
    BridgeState.waitingForGame => 'WAITING FOR ACC',
    _ => 'CONNECTED',
  },
  LinkConnecting(:final attempt) => attempt > 0 ? 'CONNECTING #${attempt + 1}' : 'CONNECTING',
  LinkReconnecting(:final delay) => 'RECONNECT IN ${(delay.inMilliseconds / 1000).toStringAsFixed(1)}s',
  LinkSuspended() => 'PAUSED',
  LinkIdle() => 'DISCONNECTED',
};

class LinkIndicatorPainter extends CustomPainter {
  const LinkIndicatorPainter(this.level);

  final LinkLevel level;

  static Color colorOf(LinkLevel level) => switch (level) {
    LinkLevel.down => Palette.red,
    LinkLevel.trying => Palette.amber,
    LinkLevel.bridgeOnly => Palette.cyan,
    LinkLevel.live => Palette.green,
  };

  @override
  void paint(Canvas canvas, Size size) {
    final r = size.shortestSide / 2;
    final c = size.center(Offset.zero);
    final color = colorOf(level);
    canvas
      ..drawCircle(c, r, Paint()..color = color.withValues(alpha: 0.25))
      ..drawCircle(c, r * 0.55, Paint()..color = color);
  }

  @override
  bool shouldRepaint(LinkIndicatorPainter old) => old.level != level;
}
