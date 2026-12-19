import 'package:acc_desktop/src/rust/api/engine.dart' as rust;
import 'package:acc_desktop/src/rust/frb_generated.dart';
import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart';

/// Loads the Rust core and opens its database.
abstract final class CoreDataSource {
  /// [libraryPath] overrides where the native library is loaded from (tests).
  static Future<void> initialize({required String databasePath, String? libraryPath}) async {
    await RustLib.init(externalLibrary: libraryPath == null ? null : ExternalLibrary.open(libraryPath));
    await rust.openDatabase(path: databasePath);
  }
}
