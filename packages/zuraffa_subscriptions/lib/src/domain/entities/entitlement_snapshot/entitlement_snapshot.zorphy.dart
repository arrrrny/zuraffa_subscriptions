// dart format width=80
part of 'entitlement_snapshot.dart';

// ignore_for_file: type=lint
final class EntitlementSnapshot
    implements ZorphyEntityBase<String>, ZorphyBoundedWireEncodable {
  EntitlementSnapshot.fromTrusted({
    required this.id,
    required this.userId,
    required List<Entitlement> entitlements,
    required this.generatedAt,
  }) : entitlements = List<Entitlement>.unmodifiable(entitlements);

  final String id;

  final String userId;

  final List<Entitlement> entitlements;

  final int generatedAt;

  static const EntitlementSnapshotLenses lenses = EntitlementSnapshotLenses();

  static const ZorphySingleKeyDescriptor<EntitlementSnapshot> descriptor =
      _EntitlementSnapshotDescriptor._();

  static const String idPointer = '/id';

  static const String userIdPointer = '/userId';

  static const String entitlementsPointer = '/entitlements';

  static const String generatedAtPointer = '/generatedAt';

  EntitlementSnapshotCopyWith get copyWith =>
      _EntitlementSnapshotCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is EntitlementSnapshot &&
        this.id == other.id &&
        this.userId == other.userId &&
        ZorphyCollections.equals(this.entitlements, other.entitlements) &&
        this.generatedAt == other.generatedAt;
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    userId,
    ZorphyCollections.hash(entitlements),
    generatedAt,
  ]);

  @override
  String toString() =>
      'EntitlementSnapshot(id: ${id}, userId: ${userId}, entitlements: ${entitlements}, generatedAt: ${generatedAt})';

  String get principalKey => id;

  static ZorphyBoundaryResult<EntitlementSnapshot> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<EntitlementSnapshot>(
        targetType: 'EntitlementSnapshot',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'id',
          'userId',
          'entitlements',
          'generatedAt',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_id = rawMap['id'];
    final String? _id = _boundaryAs<String>(raw_id, idPointer, violations);
    final Object? raw_userId = rawMap['userId'];
    final String? _userId = _boundaryAs<String>(
      raw_userId,
      userIdPointer,
      violations,
    );
    final Object? raw_entitlements = rawMap['entitlements'];
    List<Entitlement>? _entitlements;
    final list_entitlements = _boundaryList(
      raw_entitlements,
      entitlementsPointer,
      violations,
    );
    if (list_entitlements != null) {
      final decoded_entitlements = <Entitlement>[];
      for (var i = 0; i < list_entitlements.length; i++) {
        final path_entitlements = entitlementsPointer + '[$i]';
        final element_entitlements = _boundaryObject(
          list_entitlements[i],
          path_entitlements,
          violations,
        );
        if (element_entitlements != null) {
          Entitlement.fromWire(
            element_entitlements,
            mode: mode,
            depth: depth + 1,
            maxDepth: maxDepth,
          ).fold(
            (value) => decoded_entitlements.add(value),
            (error) => violations.addAll(
              _boundaryPrefix(error.violations, path_entitlements),
            ),
          );
        }
      }
      _entitlements = decoded_entitlements;
    }
    final Object? raw_generatedAt = rawMap['generatedAt'];
    final int? _generatedAt = _boundaryAs<int>(
      raw_generatedAt,
      generatedAtPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<EntitlementSnapshot>(
        targetType: 'EntitlementSnapshot',
        violations: violations,
      );
    }
    return BoundaryOk<EntitlementSnapshot>(
      EntitlementSnapshot.fromTrusted(
        id: _id!,
        userId: _userId!,
        entitlements: _entitlements!,
        generatedAt: _generatedAt!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding EntitlementSnapshot',
      );
    }
    final map = <String, Object?>{};
    map['id'] = this.id;
    map['userId'] = this.userId;
    map['entitlements'] = this.entitlements
        .map((e) => e.toWire(depth: depth + 1, maxDepth: maxDepth))
        .toList();
    map['generatedAt'] = this.generatedAt;
    return map;
  }

  static ZorphyBoundaryResult<EntitlementSnapshot> fromJson(
    Map<String, dynamic> json,
  ) {
    return EntitlementSnapshot.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [EntitlementSnapshot].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<EntitlementSnapshot, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      idPointer => ZorphyLens<EntitlementSnapshot, Object?>(
        path: idPointer,
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String),
      ),
      userIdPointer => ZorphyLens<EntitlementSnapshot, Object?>(
        path: userIdPointer,
        get: (root) => root.userId,
        set: (root, value) => root.copyWith(userId: value as String),
      ),
      entitlementsPointer => ZorphyLens<EntitlementSnapshot, Object?>(
        path: entitlementsPointer,
        get: (root) => root.entitlements,
        set: (root, value) =>
            root.copyWith(entitlements: value as List<Entitlement>),
      ),
      generatedAtPointer => ZorphyLens<EntitlementSnapshot, Object?>(
        path: generatedAtPointer,
        get: (root) => root.generatedAt,
        set: (root, value) => root.copyWith(generatedAt: value as int),
      ),
      _ => null,
    };
  }
}

abstract interface class EntitlementSnapshotCopyWith {
  EntitlementSnapshot call({
    String? id,
    String? userId,
    List<Entitlement>? entitlements,
    int? generatedAt,
  });
}

final class _EntitlementSnapshotCopyWith
    implements EntitlementSnapshotCopyWith {
  const _EntitlementSnapshotCopyWith(this._value);

  final EntitlementSnapshot _value;

  @override
  EntitlementSnapshot call({
    Object? id,
    Object? userId,
    Object? entitlements,
    Object? generatedAt,
  }) {
    _value;
    return EntitlementSnapshot.fromTrusted(
      id: id == null ? _value.id : id as String,
      userId: userId == null ? _value.userId : userId as String,
      entitlements: entitlements == null
          ? _value.entitlements
          : entitlements as List<Entitlement>,
      generatedAt: generatedAt == null
          ? _value.generatedAt
          : generatedAt as int,
    );
  }
}

final class EntitlementSnapshotPatch
    implements ZorphyPatch<EntitlementSnapshot> {
  EntitlementSnapshotPatch({
    PatchValue<String> id = const PatchValue.unchanged(),
    PatchValue<String> userId = const PatchValue.unchanged(),
    PatchValue<List<Entitlement>> entitlements = const PatchValue.unchanged(),
    PatchValue<int> generatedAt = const PatchValue.unchanged(),
  }) : id = id,
       userId = userId,
       entitlements = entitlements,
       generatedAt = generatedAt;

  final PatchValue<String> id;

  final PatchValue<String> userId;

  final PatchValue<List<Entitlement>> entitlements;

  final PatchValue<int> generatedAt;

  EntitlementSnapshotPatch withId(String value) {
    return EntitlementSnapshotPatch(
      id: PatchValue.set(value),
      userId: this.userId,
      entitlements: this.entitlements,
      generatedAt: this.generatedAt,
    );
  }

  EntitlementSnapshotPatch withUserId(String value) {
    return EntitlementSnapshotPatch(
      id: this.id,
      userId: PatchValue.set(value),
      entitlements: this.entitlements,
      generatedAt: this.generatedAt,
    );
  }

  EntitlementSnapshotPatch withEntitlements(List<Entitlement> value) {
    return EntitlementSnapshotPatch(
      id: this.id,
      userId: this.userId,
      entitlements: PatchValue.set(value),
      generatedAt: this.generatedAt,
    );
  }

  EntitlementSnapshotPatch withGeneratedAt(int value) {
    return EntitlementSnapshotPatch(
      id: this.id,
      userId: this.userId,
      entitlements: this.entitlements,
      generatedAt: PatchValue.set(value),
    );
  }

  @override
  bool get isEmpty {
    return id.isUnchanged &&
        userId.isUnchanged &&
        entitlements.isUnchanged &&
        generatedAt.isUnchanged;
  }

  @override
  bool get isNotEmpty {
    return !isEmpty;
  }

  @override
  Set<String> get changedPaths {
    final paths = <String>{};
    for (final pointer in this.id.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? EntitlementSnapshot.idPointer
            : '${EntitlementSnapshot.idPointer}$pointer',
      );
    }
    for (final pointer in this.userId.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? EntitlementSnapshot.userIdPointer
            : '${EntitlementSnapshot.userIdPointer}$pointer',
      );
    }
    for (final pointer in this.entitlements.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? EntitlementSnapshot.entitlementsPointer
            : '${EntitlementSnapshot.entitlementsPointer}$pointer',
      );
    }
    for (final pointer in this.generatedAt.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? EntitlementSnapshot.generatedAtPointer
            : '${EntitlementSnapshot.generatedAtPointer}$pointer',
      );
    }
    return paths;
  }

  @override
  EntitlementSnapshot apply(covariant EntitlementSnapshot target) {
    if (isEmpty) return target;
    return target.copyWith(
      id: this.id.isUnchanged ? target.id : this.id.valueOrNull,
      userId: this.userId.isUnchanged ? target.userId : this.userId.valueOrNull,
      entitlements: this.entitlements.isUnchanged
          ? target.entitlements
          : this.entitlements.isDelta
          ? this.entitlements.deltaOrNull!.apply(target.entitlements)
          : this.entitlements.valueOrNull,
      generatedAt: this.generatedAt.isUnchanged
          ? target.generatedAt
          : this.generatedAt.valueOrNull,
    );
  }

  @override
  EntitlementSnapshotPatch compose(ZorphyPatch<EntitlementSnapshot> next) {
    if (next.isEmpty) return this;
    if (next is! EntitlementSnapshotPatch) {
      throw ArgumentError.value(
        next,
        'next',
        'EntitlementSnapshotPatch cannot compose ${next.runtimeType}',
      );
    }
    if (isEmpty) return next;
    return EntitlementSnapshotPatch(
      id: next.id.isUnchanged ? this.id : next.id,
      userId: next.userId.isUnchanged ? this.userId : next.userId,
      entitlements: next.entitlements.isUnchanged
          ? this.entitlements
          : next.entitlements.isSet
          ? next.entitlements
          : this.entitlements.isUnchanged
          ? next.entitlements
          : this.entitlements.isDelta
          ? PatchValue.delta(
              this.entitlements.deltaOrNull!.compose(
                next.entitlements.deltaOrNull!,
              ),
            )
          : PatchValue.set(
              next.entitlements.deltaOrNull!.apply(
                this.entitlements.valueOrNull!,
              ),
            ),
      generatedAt: next.generatedAt.isUnchanged
          ? this.generatedAt
          : next.generatedAt,
    );
  }

  @override
  EntitlementSnapshotPatch invert(EntitlementSnapshot before) {
    return EntitlementSnapshotPatch(
      id: this.id.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.id),
      userId: this.userId.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.userId),
      entitlements: this.entitlements.isUnchanged
          ? const PatchValue.unchanged()
          : this.entitlements.isDelta
          ? PatchValue.delta(
              this.entitlements.deltaOrNull!.invert(before.entitlements),
            )
          : PatchValue.set(before.entitlements),
      generatedAt: this.generatedAt.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.generatedAt),
    );
  }

  @override
  Map<String, Object?> toWire() {
    final wire = <String, Object?>{};
    if (this.id.isSet) wire['id'] = this.id.valueOrNull;
    if (this.userId.isSet) wire['userId'] = this.userId.valueOrNull;
    if (this.entitlements.isSet)
      wire['entitlements'] = this.entitlements.valueOrNull
          ?.map((element) => element.toWire())
          .toList();
    if (this.entitlements.isDelta)
      wire['entitlements'] =
          (this.entitlements.deltaOrNull! as ListPatchDelta<Entitlement>)
              .mapElements((element) => element.toWire())
              .toWire();
    if (this.generatedAt.isSet)
      wire['generatedAt'] = this.generatedAt.valueOrNull;
    return wire;
  }

  Map<String, Object?> toEnvelope({Object? principalKey}) {
    return <String, Object?>{
      'entityType': 'EntitlementSnapshot',
      'patchKind': 'EntitlementSnapshot',
      'principalKey': principalKey,
      'ops': toWire(),
    };
  }

  static EntitlementSnapshotPatch diff(
    EntitlementSnapshot previous,
    EntitlementSnapshot next,
  ) {
    if (identical(previous, next)) return EntitlementSnapshotPatch();
    final patch_id = previous.id != next.id
        ? PatchValue<String>.set(next.id)
        : const PatchValue<String>.unchanged();
    final patch_userId = previous.userId != next.userId
        ? PatchValue<String>.set(next.userId)
        : const PatchValue<String>.unchanged();
    final patch_entitlements =
        !zorphyCollectionEquals(previous.entitlements, next.entitlements)
        ? PatchValue<List<Entitlement>>.delta(
            ListPatchDelta.diffKeyed(
              previous.entitlements,
              next.entitlements,
              keyOf: (element) => element.principalKey,
            ),
          )
        : const PatchValue<List<Entitlement>>.unchanged();
    final patch_generatedAt = previous.generatedAt != next.generatedAt
        ? PatchValue<int>.set(next.generatedAt)
        : const PatchValue<int>.unchanged();
    return EntitlementSnapshotPatch(
      id: patch_id,
      userId: patch_userId,
      entitlements: patch_entitlements,
      generatedAt: patch_generatedAt,
    );
  }

  static ZorphyBoundaryResult<EntitlementSnapshotPatch> fromWire(
    Map<String, Object?> raw,
  ) {
    final violations = <FieldViolation>[];
    final ops = ZorphyPatchWire.opsOf(raw, '', violations);
    final prefix = ZorphyPatchWire.opsPathOf(raw);
    PatchValue<String>? idValue;
    if (ops != null && ops.containsKey('id')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['id'],
        '$prefix/id',
        violations,
      );
      idValue = (() {
        final idDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/id',
          violations,
        );
        return idDecoded == null ? null : PatchValue<String>.set(idDecoded);
      })();
    }
    PatchValue<String>? userIdValue;
    if (ops != null && ops.containsKey('userId')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['userId'],
        '$prefix/userId',
        violations,
      );
      userIdValue = (() {
        final userIdDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/userId',
          violations,
        );
        return userIdDecoded == null
            ? null
            : PatchValue<String>.set(userIdDecoded);
      })();
    }
    PatchValue<List<Entitlement>>? entitlementsValue;
    if (ops != null && ops.containsKey('entitlements')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['entitlements'],
        '$prefix/entitlements',
        violations,
      );
      entitlementsValue = (() {
        if (rawValue is List) {
          final decoded = ZorphyPatchWire.listValue<Entitlement>(
            rawValue,
            '$prefix/entitlements',
            violations,
            (element, elementPath, violations) => (() {
              final map = ZorphyPatchWire.asObject(
                element,
                elementPath,
                violations,
              );
              return map == null
                  ? null
                  : Entitlement.fromWire(map).fold<Entitlement?>(
                      (decoded) => decoded,
                      (error) {
                        violations.addAll(
                          ZorphyPatchWire.prefix(error.violations, elementPath),
                        );
                        return null;
                      },
                    );
            })(),
          );
          return decoded == null
              ? null
              : PatchValue<List<Entitlement>>.set(decoded);
        }
        if (rawValue is Map) {
          final decoded = ZorphyPatchWire.listDelta<Entitlement>(
            rawValue,
            '$prefix/entitlements',
            violations,
            (element, elementPath, violations) => (() {
              final map = ZorphyPatchWire.asObject(
                element,
                elementPath,
                violations,
              );
              return map == null
                  ? null
                  : Entitlement.fromWire(map).fold<Entitlement?>(
                      (decoded) => decoded,
                      (error) {
                        violations.addAll(
                          ZorphyPatchWire.prefix(error.violations, elementPath),
                        );
                        return null;
                      },
                    );
            })(),
          );
          return decoded == null
              ? null
              : PatchValue<List<Entitlement>>.delta(decoded);
        }
        violations.add(
          FieldViolation(
            path: '$prefix/entitlements',
            expected: 'List<Object?> or a list delta',
            actual: ZorphyPatchWire.describe(rawValue),
          ),
        );
        return null;
      })();
    }
    PatchValue<int>? generatedAtValue;
    if (ops != null && ops.containsKey('generatedAt')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['generatedAt'],
        '$prefix/generatedAt',
        violations,
      );
      generatedAtValue = (() {
        final generatedAtDecoded = ZorphyPatchWire.as<int>(
          rawValue,
          '$prefix/generatedAt',
          violations,
        );
        return generatedAtDecoded == null
            ? null
            : PatchValue<int>.set(generatedAtDecoded);
      })();
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<EntitlementSnapshotPatch>(
        targetType: 'EntitlementSnapshotPatch',
        violations: violations,
      );
    }
    return BoundaryOk<EntitlementSnapshotPatch>(
      EntitlementSnapshotPatch(
        id: idValue ?? const PatchValue<String>.unchanged(),
        userId: userIdValue ?? const PatchValue<String>.unchanged(),
        entitlements:
            entitlementsValue ??
            const PatchValue<List<Entitlement>>.unchanged(),
        generatedAt: generatedAtValue ?? const PatchValue<int>.unchanged(),
      ),
    );
  }
}

class EntitlementSnapshotMockData {
  EntitlementSnapshotMockData._();

  static EntitlementSnapshot single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'EntitlementSnapshotMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return EntitlementSnapshot.fromTrusted(
      id: 'id-${seed}',
      userId: 'userid-${seed}',
      entitlements: [
        ?EntitlementMockData.maybeSingle(seed: seed, depth: depth + 1),
      ],
      generatedAt: seed % 97 + 834,
    );
  }

  static EntitlementSnapshot? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<EntitlementSnapshot> list({int count = 10}) {
    return List<EntitlementSnapshot>.generate(
      count,
      (index) => single(seed: index),
    );
  }

  static EntitlementSnapshotPatch samplePatch() {
    var patch = EntitlementSnapshotPatch();
    patch = patch.withId('id-${0}');
    patch = patch.withUserId('userid-${0}');
    patch = patch.withGeneratedAt(0 % 97 + 834);
    return patch;
  }
}

class EntitlementSnapshotWireFixtures {
  EntitlementSnapshotWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return EntitlementSnapshotMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('id'));
    maps.add(Map<String, Object?>.of(base)..['id'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('userId'));
    maps.add(Map<String, Object?>.of(base)..['userId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('entitlements'));
    maps.add(Map<String, Object?>.of(base)..['entitlements'] = 'not-a-list');
    maps.add(Map<String, Object?>.of(base)..remove('generatedAt'));
    maps.add(Map<String, Object?>.of(base)..['generatedAt'] = 'not-an-int');
    return maps;
  }
}

String _boundaryDescribe(Object? value) {
  if (value == null) {
    return 'null';
  }
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

List<FieldViolation> _boundaryPrefix(
  List<FieldViolation> violations,
  String path,
) {
  return violations
      .map(
        (violation) => FieldViolation(
          path: path + violation.path,
          expected: violation.expected,
          actual: violation.actual,
          code: violation.code,
        ),
      )
      .toList();
}

T? _boundaryAs<T>(Object? value, String path, List<FieldViolation> violations) {
  if (value is T) {
    return value;
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: '$T',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

Map<String, Object?>? _boundaryObject(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is Map<String, Object?>) {
    return value;
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'Map<String, Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

List<Object?>? _boundaryList(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is List<Object?>) {
    return value;
  }
  if (value is List) {
    return List<Object?>.of(value);
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'List<Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [EntitlementSnapshot] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `EntitlementSnapshot.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class EntitlementSnapshotLenses {
  const EntitlementSnapshotLenses();

  ZorphyLens<EntitlementSnapshot, String> get id =>
      const ZorphyLens<EntitlementSnapshot, String>(
        path: EntitlementSnapshot.idPointer,
        get: _getId,
        set: _setId,
      );

  static String _getId(EntitlementSnapshot root) => root.id;

  static EntitlementSnapshot _setId(EntitlementSnapshot root, String value) =>
      root.copyWith(id: value);

  ZorphyLens<EntitlementSnapshot, String> get userId =>
      const ZorphyLens<EntitlementSnapshot, String>(
        path: EntitlementSnapshot.userIdPointer,
        get: _getUserId,
        set: _setUserId,
      );

  static String _getUserId(EntitlementSnapshot root) => root.userId;

  static EntitlementSnapshot _setUserId(
    EntitlementSnapshot root,
    String value,
  ) => root.copyWith(userId: value);

  ZorphyLens<EntitlementSnapshot, List<Entitlement>> get entitlements =>
      const ZorphyLens<EntitlementSnapshot, List<Entitlement>>(
        path: EntitlementSnapshot.entitlementsPointer,
        get: _getEntitlements,
        set: _setEntitlements,
      );

  static List<Entitlement> _getEntitlements(EntitlementSnapshot root) =>
      root.entitlements;

  static EntitlementSnapshot _setEntitlements(
    EntitlementSnapshot root,
    List<Entitlement> value,
  ) => root.copyWith(entitlements: value);

  ZorphyLens<EntitlementSnapshot, int> get generatedAt =>
      const ZorphyLens<EntitlementSnapshot, int>(
        path: EntitlementSnapshot.generatedAtPointer,
        get: _getGeneratedAt,
        set: _setGeneratedAt,
      );

  static int _getGeneratedAt(EntitlementSnapshot root) => root.generatedAt;

  static EntitlementSnapshot _setGeneratedAt(
    EntitlementSnapshot root,
    int value,
  ) => root.copyWith(generatedAt: value);
}

/// Typed field descriptors over [EntitlementSnapshot] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `EntitlementSnapshotFields.all`.
abstract final class EntitlementSnapshotFields {
  static const ZorphyField<EntitlementSnapshot, String> id =
      ZorphyField<EntitlementSnapshot, String>(
        name: 'id',
        jsonKey: 'id',
        pointer: EntitlementSnapshot.idPointer,
        get: _getId,
        set: _setId,
      );

  static const ZorphyField<EntitlementSnapshot, String> userId =
      ZorphyField<EntitlementSnapshot, String>(
        name: 'userId',
        jsonKey: 'userId',
        pointer: EntitlementSnapshot.userIdPointer,
        get: _getUserId,
        set: _setUserId,
      );

  static const ZorphyField<EntitlementSnapshot, List<Entitlement>>
  entitlements = ZorphyField<EntitlementSnapshot, List<Entitlement>>(
    name: 'entitlements',
    jsonKey: 'entitlements',
    pointer: EntitlementSnapshot.entitlementsPointer,
    get: _getEntitlements,
    set: _setEntitlements,
  );

  static const ZorphyField<EntitlementSnapshot, int> generatedAt =
      ZorphyField<EntitlementSnapshot, int>(
        name: 'generatedAt',
        jsonKey: 'generatedAt',
        pointer: EntitlementSnapshot.generatedAtPointer,
        get: _getGeneratedAt,
        set: _setGeneratedAt,
      );

  static final List<ZorphyField<EntitlementSnapshot, Object?>> all =
      List.unmodifiable([
        id.asObject,
        userId.asObject,
        entitlements.asObject,
        generatedAt.asObject,
      ]);

  static String _getId(EntitlementSnapshot root) => root.id;

  static EntitlementSnapshot _setId(EntitlementSnapshot root, String value) =>
      root.copyWith(id: value);

  static String _getUserId(EntitlementSnapshot root) => root.userId;

  static EntitlementSnapshot _setUserId(
    EntitlementSnapshot root,
    String value,
  ) => root.copyWith(userId: value);

  static List<Entitlement> _getEntitlements(EntitlementSnapshot root) =>
      root.entitlements;

  static EntitlementSnapshot _setEntitlements(
    EntitlementSnapshot root,
    List<Entitlement> value,
  ) => root.copyWith(entitlements: value);

  static int _getGeneratedAt(EntitlementSnapshot root) => root.generatedAt;

  static EntitlementSnapshot _setGeneratedAt(
    EntitlementSnapshot root,
    int value,
  ) => root.copyWith(generatedAt: value);
}

/// The reflection-free descriptor for [EntitlementSnapshot] (issue #251).
final class _EntitlementSnapshotDescriptor
    implements
        ZorphySingleKeyDescriptor<EntitlementSnapshot>,
        ZorphyPatchWireDecodable<EntitlementSnapshot>,
        ZorphyKeyMapDigestible<EntitlementSnapshot>,
        ZorphySingleKeyDigestible<EntitlementSnapshot> {
  const _EntitlementSnapshotDescriptor._();

  String get typeName {
    return 'EntitlementSnapshot';
  }

  int get schemaVersion {
    return 1;
  }

  Map<String, Object?> Function(Map<String, Object?> raw, int fromVersion)?
  get migrateWire {
    return null;
  }

  List<Field<EntitlementSnapshot, Object?>> get principalKeyFields {
    return [
      Field<EntitlementSnapshot, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
    ];
  }

  Field<EntitlementSnapshot, Object?> get principalKeyField {
    return principalKeyFields.single;
  }

  Map<String, Object?> encodeKey(EntitlementSnapshot entity) {
    return <String, Object?>{'id': entity.id};
  }

  ZorphyBoundaryResult<void> validateKey(EntitlementSnapshot entity) {
    final violations = <FieldViolation>[];
    if (violations.isEmpty) return const BoundaryOk<void>(null);
    return BoundaryErr<void>(
      targetType: 'EntitlementSnapshot',
      violations: List<FieldViolation>.unmodifiable(violations),
    );
  }

  String keyDigest(EntitlementSnapshot entity) {
    return _keySegment('id', entity.id);
  }

  static String _keySegment(String field, Object? value) {
    final text = value == null ? '' : value.toString();
    final tag = value == null ? '~' : '=';
    return '${field.length}:$field^@$tag${text.length}:$text|';
  }

  String keyDigestOf(Object key) {
    if (key is! String) {
      throw ArgumentError.value(key, 'id', 'expected String');
    }
    return _keySegment('id', key);
  }

  Object? keyComponent(EntitlementSnapshot entity, String field) {
    switch (field) {
      case 'id':
        return entity.id;
    }
    return null;
  }

  ZorphyBoundaryResult<String> decodeKey(Map<String, Object?> key) {
    final violations = <FieldViolation>[];
    final c0 = key['id'];
    if (c0 is! String) {
      violations.add(
        FieldViolation(
          path: EntitlementSnapshot.idPointer,
          expected: 'String',
          actual: c0 == null ? 'null' : c0.runtimeType.toString(),
          code: c0 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr(
        targetType: 'EntitlementSnapshot',
        violations: List<FieldViolation>.unmodifiable(violations),
      );
    }
    return BoundaryOk(c0 as String);
  }

  List<Field<EntitlementSnapshot, Object?>> get fields {
    return [
      Field<EntitlementSnapshot, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
      Field<EntitlementSnapshot, Object?>(
        'userId',
        (entity) => entity.userId,
        (entity, value) => entity.copyWith(userId: value as String),
      ),
      Field<EntitlementSnapshot, Object?>(
        'entitlements',
        (entity) => entity.entitlements,
        (entity, value) =>
            entity.copyWith(entitlements: value as List<Entitlement>),
      ),
      Field<EntitlementSnapshot, Object?>(
        'generatedAt',
        (entity) => entity.generatedAt,
        (entity, value) => entity.copyWith(generatedAt: value as int),
      ),
    ];
  }

  List<ZorphyIndex<EntitlementSnapshot>> get indexes {
    return const <ZorphyIndex<EntitlementSnapshot>>[];
  }

  ZorphyPatch<EntitlementSnapshot> diff(
    EntitlementSnapshot previous,
    EntitlementSnapshot next,
  ) {
    return EntitlementSnapshotPatch.diff(previous, next);
  }

  EntitlementSnapshot applyPatch(
    EntitlementSnapshot entity,
    ZorphyPatch<EntitlementSnapshot> patch,
  ) {
    return patch.apply(entity);
  }

  Map<String, Object?> toWire(EntitlementSnapshot entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<EntitlementSnapshot> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return EntitlementSnapshot.fromWire(raw, mode: mode);
  }

  ZorphyBoundaryResult<ZorphyPatch<EntitlementSnapshot>> patchFromWire(
    Map<String, Object?> raw,
  ) {
    return EntitlementSnapshotPatch.fromWire(raw)
        .fold<ZorphyBoundaryResult<ZorphyPatch<EntitlementSnapshot>>>(
          (value) => BoundaryOk<ZorphyPatch<EntitlementSnapshot>>(value),
          (error) => BoundaryErr<ZorphyPatch<EntitlementSnapshot>>(
            targetType: error.targetType,
            violations: error.violations,
          ),
        );
  }

  ZorphyBoundaryResult<String> keyDigestFromMap(Map<String, Object?> key) {
    final decoded = decodeKey(key);
    return decoded.fold<ZorphyBoundaryResult<String>>(
      (value) => BoundaryOk<String>(_keySegment('id', value)),
      (error) => BoundaryErr<String>(
        targetType: error.targetType,
        violations: error.violations,
      ),
    );
  }

  Object principalKeyOf(EntitlementSnapshot entity) {
    return entity.id;
  }

  Field<EntitlementSnapshot, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }

  Set<String> conflictingPaths(
    ZorphyPatch<EntitlementSnapshot> a,
    ZorphyPatch<EntitlementSnapshot> b,
  ) {
    final mine = a.toWire().keys.toSet();
    final theirs = b.toWire().keys.toSet();
    return <String>{for (final key in mine.intersection(theirs)) '/$key'};
  }

  ZorphyPatch<EntitlementSnapshot> composePatches(
    ZorphyPatch<EntitlementSnapshot> base,
    ZorphyPatch<EntitlementSnapshot> next,
  ) {
    return base.compose(next);
  }
}
