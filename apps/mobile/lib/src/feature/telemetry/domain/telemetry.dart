import 'package:freezed_annotation/freezed_annotation.dart';

export 'package:acc_shared/acc_shared.dart';

part 'telemetry.freezed.dart';

/// State of the link to the bridge (the WebSocket connection).
@freezed
sealed class LinkState with _$LinkState {
  /// Not connected and not trying to.
  const factory LinkState.idle({String? reason}) = LinkIdle;

  /// Opening a connection.
  const factory LinkState.connecting({required int attempt}) = LinkConnecting;

  /// Connected.
  const factory LinkState.connected() = LinkConnected;

  /// Lost; the next attempt starts after [delay].
  const factory LinkState.reconnecting({required int attempt, required Duration delay, required String reason}) =
      LinkReconnecting;

  /// Paused while the app is in the background.
  const factory LinkState.suspended() = LinkSuspended;

  const LinkState._();

  bool get isConnected => this is LinkConnected;
}
