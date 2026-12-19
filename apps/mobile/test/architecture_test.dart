// Guards the layering rules of the client:
// * the ws package and protoc output never leave the telemetry DataSource
//   (and its mapper, which the repository uses to produce domain models);
// * repositories do not import each other;
// * no DI library.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

Iterable<File> dartFiles(String dir) => Directory(dir)
    .listSync(recursive: true)
    .whereType<File>()
    .map((f) => File(f.path.replaceAll(r'\', '/'))) // Windows separators
    .where((f) => f.path.endsWith('.dart') && !f.path.contains('/generated/') && !f.path.endsWith('.freezed.dart'));

List<String> importsOf(File f) => f.readAsLinesSync().where((l) => l.startsWith('import ')).toList();

void main() {
  const dataSource = 'lib/src/feature/telemetry/data/telemetry_datasource.dart';
  const mapper = 'lib/src/feature/telemetry/data/telemetry_mapper.dart';

  test('ws is used only by the telemetry DataSource', () {
    final offenders = [
      for (final f in dartFiles('lib'))
        if (f.path != dataSource && importsOf(f).any((i) => i.contains('package:ws/'))) f.path,
    ];
    expect(offenders, isEmpty);
  });

  test('generated protobuf code is used only by the DataSource and its mapper', () {
    final offenders = [
      for (final f in dartFiles('lib'))
        if (f.path != dataSource && f.path != mapper && importsOf(f).any((i) => i.contains('/generated/'))) f.path,
    ];
    expect(offenders, isEmpty);
  });

  test('repositories do not import other repositories', () {
    final repositories = dartFiles('lib').where((f) => f.path.endsWith('_repository.dart')).toList();
    expect(repositories, hasLength(2));
    for (final f in repositories) {
      final others = importsOf(f).where((i) => i.contains('_repository.dart'));
      expect(others, isEmpty, reason: f.path);
    }
  });

  test('widgets and controllers see only domain types', () {
    for (final f in dartFiles('lib')) {
      if (!f.path.contains('/widget/') && !f.path.contains('/controller/')) continue;
      expect(importsOf(f).where((i) => i.contains('/data/')), isEmpty, reason: f.path);
    }
  });

  test('no DI or service locator packages', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    for (final banned in ['get_it', 'injectable', 'provider', 'riverpod', 'flutter_riverpod', 'kiwi']) {
      expect(RegExp('^\\s+$banned:', multiLine: true).hasMatch(pubspec), isFalse, reason: banned);
    }
    expect(RegExp(r'^\s+ws: 2\.0\.0-dev\.2$', multiLine: true).hasMatch(pubspec), isTrue, reason: 'ws pinned exactly');
  });
}
