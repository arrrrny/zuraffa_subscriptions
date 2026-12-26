import 'dart:io';
import 'dart:isolate';

import 'package:test/test.dart';

/// Every hand-written source under the package's `lib/src/` is swept in
/// `mutation-scope.xml` or declared in `mutation-sweep-backlog.txt` — never
/// neither and never both.
///
/// This repository is a pub workspace: the package is
/// `packages/zuraffa_subscriptions`, so its sources live under
/// `packages/zuraffa_subscriptions/lib/src/` and the manifest paths are
/// repo-root-relative (the same convention as the existing `mutation-test.xml`).
///
/// Generated emitter output (`*.g.dart`, `*.zorphy.dart`, `*.g.theme.dart`) is
/// excluded by declaration — it is regenerated, never a mutation target.
const String _packageDir = 'packages/zuraffa_subscriptions';
const String _libSrcRel = '$_packageDir/lib/src';
const String _scopeRel = 'mutation-scope.xml';
const String _backlogRel = 'mutation-sweep-backlog.txt';
const List<String> _generatedSuffixes = [
  '.g.dart',
  '.zorphy.dart',
  '.g.theme.dart',
];

void main() {
  group('the package lib/src is swept or declared', () {
    late String repoRoot;

    setUpAll(() async {
      // Resolve the workspace member's barrel through the package config (under
      // `dart test` Platform.script is a temp kernel, not the source file), then
      // walk up to the workspace root — independent of the process working
      // directory (sibling suites may change it).
      final barrelUri = await Isolate.resolvePackageUri(
        Uri.parse('package:zuraffa_subscriptions/zuraffa_subscriptions.dart'),
      );
      if (barrelUri == null) {
        fail('could not resolve packages/zuraffa_subscriptions barrel');
      }
      var dir = Directory(barrelUri.toFilePath()).parent; // .../lib
      while (true) {
        final pubspec = File('${dir.path}/pubspec.yaml');
        if (pubspec.existsSync() &&
            pubspec.readAsStringSync().contains('workspace:')) {
          repoRoot = dir.path;
          return;
        }
        final parent = dir.parent;
        if (parent.path == dir.path) {
          fail('no workspace pubspec above ${dir.path}');
        }
        dir = parent;
      }
    });

    test('every hand-written lib/src source is in exactly one of scope or backlog', () {
      final sources =
          _handWrittenSources('$repoRoot/$_libSrcRel')
              .map(
                (p) => p.substring(repoRoot.length + 1),
              ) // repo-root-relative
              .toList()
            ..sort();
      expect(
        sources,
        isNotEmpty,
        reason: 'no hand-written sources under $_libSrcRel',
      );

      final scopeFile = File('$repoRoot/$_scopeRel');
      expect(
        scopeFile.existsSync(),
        isTrue,
        reason:
            '$_scopeRel is missing — add the clean sweep listing every '
            'hand-written source, or a measured row to $_backlogRel',
      );
      final scoped = _scopeEntries(scopeFile.readAsStringSync());
      final backlog = _backlogRows(File('$repoRoot/$_backlogRel'));

      final both = scoped.where(backlog.contains).toList()..sort();
      expect(
        both,
        isEmpty,
        reason:
            'a swept file is never also declared as backlog:\n${both.join('\n')}',
      );

      final uncovered =
          sources
              .where((p) => !scoped.contains(p) && !backlog.contains(p))
              .toList()
            ..sort();
      expect(
        uncovered,
        isEmpty,
        reason:
            'these sources are neither swept nor declared — add a clean '
            'sweep to $_scopeRel, or a measured row to $_backlogRel:\n'
            '${uncovered.join('\n')}',
      );
    });

    test('the manifest lists only real, hand-written sources under the package lib/src', () {
      final scoped = _scopeEntries(
        File('$repoRoot/$_scopeRel').readAsStringSync(),
      );
      expect(scoped, isNotEmpty, reason: '$_scopeRel lists no sources');
      for (final entry in scoped) {
        expect(
          entry.startsWith('$_libSrcRel/'),
          isTrue,
          reason: 'scope entry is outside the package lib/src: $entry',
        );
        expect(
          File('$repoRoot/$entry').existsSync(),
          isTrue,
          reason: 'scope entry does not exist: $entry',
        );
        for (final suffix in _generatedSuffixes) {
          expect(
            entry.endsWith(suffix),
            isFalse,
            reason:
                'generated file listed in scope (excluded by declaration): '
                '$entry',
          );
        }
      }
    });

    test('every backlog row names a real file and carries a reason', () {
      final backlogFile = File('$repoRoot/$_backlogRel');
      if (!backlogFile.existsSync()) return; // nothing declared as backlog
      for (final line in backlogFile.readAsLinesSync()) {
        final trimmed = line.trim();
        if (trimmed.isEmpty || trimmed.startsWith('#')) continue;
        final parts = trimmed.split('\t');
        expect(
          parts.length,
          greaterThanOrEqualTo(2),
          reason: 'backlog row lacks a reason: $trimmed',
        );
        expect(
          File('$repoRoot/${parts[0]}').existsSync(),
          isTrue,
          reason: 'backlog names a missing file: ${parts[0]}',
        );
        expect(
          parts[1].trim(),
          isNotEmpty,
          reason: 'backlog row has an empty reason: $trimmed',
        );
      }
    });
  });
}

/// Hand-written `.dart` under [libSrcAbs], repo-root-relative, excluding generated output.
List<String> _handWrittenSources(String libSrcAbs) {
  return Directory(libSrcAbs)
      .listSync(recursive: true)
      .whereType<File>()
      .map((f) => f.path.replaceAll(r'\', '/'))
      .where((p) => p.endsWith('.dart'))
      .where((p) => !_generatedSuffixes.any((s) => p.endsWith(s)))
      .toList()
    ..sort();
}

List<String> _scopeEntries(String xml) =>
    RegExp(r'<file>([^<]*)</file>')
        .allMatches(xml)
        .map((m) => m.group(1)!.trim())
        .toList()
      ..sort();

Iterable<String> _backlogRows(File file) {
  if (!file.existsSync()) return const [];
  return file
      .readAsLinesSync()
      .where((l) => l.trim().isNotEmpty && !l.startsWith('#'))
      .map((l) => l.split('\t').first.trim());
}
