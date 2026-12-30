// The workspace blueprint pin (ZFA019 as a committed floor).
//
// `zfa plugin verify` grades the federated blueprint against the toolchain of
// the day; this test re-states the parts of it that a plain `dart test` can
// hold forever, so a regression in family lockstep, the committed-override
// ban, the launch CI or the released API surface fails the suite instead of
// only a proof run nobody gates on.
import 'dart:io';

import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

/// Every directory whose pubspec is not part of the workspace blueprint.
const _skippedDirs = {'.git', '.dart_tool', 'build'};

Map<Object?, Object?> _pubspec(String path) =>
    loadYaml(File(path).readAsStringSync()) as YamlMap;

Iterable<String> _pubspecs(Directory root) sync* {
  for (final entity in root.listSync(recursive: true)) {
    if (entity is! File || !entity.path.endsWith('pubspec.yaml')) continue;
    final segments = entity.path
        .substring(root.path.length)
        .split(Platform.pathSeparator)
        .where((segment) => segment.isNotEmpty);
    if (segments.any(_skippedDirs.contains)) continue;
    yield entity.path;
  }
}

void main() {
  final root = Directory.current;

  test('every workspace member shares one version (family lockstep)', () {
    final workspace = _pubspec('pubspec.yaml');
    final members = [
      for (final entry in (workspace['workspace'] as YamlList?) ?? const [])
        entry.toString(),
      for (final dir in Directory('packages').listSync())
        if (dir is Directory && File('${dir.path}/pubspec.yaml').existsSync())
          dir.path,
    ]..sort();

    expect(members, isNotEmpty, reason: 'the workspace declares its members');
    final versions = <String, Object?>{
      for (final member in members)
        member: _pubspec('$member/pubspec.yaml')['version'],
    };
    expect(
      versions.values.toSet(),
      hasLength(1),
      reason: 'federated members release in lockstep, found $versions',
    );
    expect(versions.values.single, isNotNull);
  });

  test('no package commits a dependency_overrides block', () {
    final offenders = <String>[
      for (final path in _pubspecs(root))
        if (_pubspec(path)['dependency_overrides'] case final YamlMap overrides
            when overrides.isNotEmpty)
          path,
    ];
    expect(
      offenders,
      isEmpty,
      reason:
          'a committed override propagates to every consumer of a published '
          'pure-Dart package; resolve with a constraint or a machine-local '
          'pubspec_overrides.yaml instead',
    );
  });

  test('the launch CI is the hardened federated caller', () {
    final ci = File('.github/workflows/ci.yaml');
    expect(ci.existsSync(), isTrue, reason: 'the launch CI is committed');
    final text = ci.readAsStringSync();

    expect(
      text,
      matches(
        RegExp(
          r'arrrrny/zuraffa_ci/\.github/workflows/'
          r'reusable-federated-plugin\.yml@[0-9a-f]{40}',
        ),
      ),
      reason: 'the federated gate is a SHA-pinned reusable-workflow call',
    );
    final mutation = File('.github/workflows/mutation.yml').readAsStringSync();
    expect(
      mutation,
      matches(
        RegExp(
          r'arrrrny/zuraffa_mutation_gate/\.github/workflows/'
          r'reusable-mutation\.yml@[0-9a-f]{40}',
        ),
      ),
      reason: 'the mutation gate is a SHA-pinned reusable-workflow call',
    );
    expect(mutation, contains('mode: sharded'));
    expect(mutation, contains('scope: mutation-scope.xml'));
    expect(text, contains('zfa proof check'));
    expect(text, contains('zfa tdd verify --branch'));
    expect(text, contains('permissions:\n  contents: read'));
    expect(
      File('scripts/local_ci.sh').existsSync(),
      isTrue,
      reason: 'the local gate adapter is the merge gate on a private repo',
    );
  });

  test('the released API surface keeps ZfaContext last', () {
    final api = File('packages/zuraffa_subscriptions/api.txt');
    expect(api.existsSync(), isTrue, reason: 'the api golden is committed');
    final lines = api.readAsLinesSync();
    final source = File(
      'packages/zuraffa_subscriptions/lib/src/subscription_service.dart',
    ).readAsStringSync();
    for (final member in ['entitlementsFor', 'hasEntitlement', 'snapshotFor']) {
      final line = lines.firstWhere(
        (line) => line.contains('$member (method:'),
        orElse: () => '',
      );
      expect(line, isNotEmpty, reason: '$member is in the golden');
      expect(
        line,
        contains('required ZfaContext context'),
        reason: 'ZFA006: $member takes ZfaContext in its named list',
      );
      // The api summary renders required named parameters before optional
      // ones, so it cannot prove SOURCE order (gracePeriod is declared
      // first). Pin the source signature's named tail instead.
      final signature = RegExp(
        '>>\\s*$member\\([\\s\\S]*?\\{([\\s\\S]*?)\\}\\s*\\)',
      ).firstMatch(source);
      expect(
        signature,
        isNotNull,
        reason: '$member has a named-parameter list in the source',
      );
      final named = signature!.group(1)!.trimRight();
      expect(
        named.endsWith('required ZfaContext context,'),
        isTrue,
        reason:
            'ZFA006: $member declares ZfaContext as its final parameter; '
            'named tail was: $named',
      );
    }
  });

  test('the tdd speckit extension is installed', () {
    expect(
      Directory('.specify/extensions/tdd').existsSync(),
      isTrue,
      reason: 'the test-first extension is the implement gate',
    );
  });
}
