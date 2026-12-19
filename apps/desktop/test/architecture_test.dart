// Layering rules of the desktop client:
// * flutter_rust_bridge types (lib/src/rust) are used only by DataSources and
//   the mapper of the data layer;
// * repositories do not import each other;
// * widgets and controllers see domain types only;
// * no DI library.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

Iterable<File> dartFiles(String dir) => Directory(dir)
    .listSync(recursive: true)
    .whereType<File>()
    .map((f) => File(f.path.replaceAll(r'\', '/'))) // Windows separators
    .where((f) => f.path.endsWith('.dart') && !f.path.contains('/src/rust/') && !f.path.endsWith('.freezed.dart'));

List<String> importsOf(File f) => f.readAsLinesSync().where((l) => l.startsWith('import ')).toList();

void main() {
  test('FRB types stay in DataSources and the mapper', () {
    final offenders = [
      for (final f in dartFiles('lib'))
        if (importsOf(f).any((i) => i.contains('/src/rust/')) &&
            !(f.path.contains('/data/') &&
                (f.path.endsWith('_datasource.dart') ||
                    f.path.endsWith('_mapper.dart') ||
                    f.path.endsWith('_repository.dart'))))
          f.path,
    ];
    expect(offenders, isEmpty);
  });

  test('repositories do not import other repositories', () {
    final repositories = dartFiles('lib').where((f) => f.path.endsWith('_repository.dart')).toList();
    expect(repositories, isNotEmpty);
    for (final f in repositories) {
      expect(importsOf(f).where((i) => i.contains('_repository.dart')), isEmpty, reason: f.path);
    }
  });

  test('widgets and controllers see domain types only', () {
    for (final f in dartFiles('lib')) {
      if (!f.path.contains('/widget/') && !f.path.contains('/controller/')) continue;
      expect(importsOf(f).where((i) => i.contains('/data/') || i.contains('/src/rust/')), isEmpty, reason: f.path);
    }
  });

  test('no DI or service locator packages', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    for (final banned in ['get_it', 'injectable', 'provider', 'riverpod', 'flutter_riverpod', 'kiwi']) {
      expect(RegExp('^\\s+$banned:', multiLine: true).hasMatch(pubspec), isFalse, reason: banned);
    }
  });
}
