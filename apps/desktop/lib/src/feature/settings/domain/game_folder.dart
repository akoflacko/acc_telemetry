import 'package:freezed_annotation/freezed_annotation.dart';

part 'game_folder.freezed.dart';

/// The ACC installation the track edges are read from.
@freezed
abstract class GameFolder with _$GameFolder {
  const factory GameFolder({
    /// null: ACC was not found.
    String? path,

    /// Chosen by the user rather than found through Steam.
    @Default(false) bool custom,

    /// Tracks with edge data.
    @Default(0) int tracks,
  }) = _GameFolder;
}
