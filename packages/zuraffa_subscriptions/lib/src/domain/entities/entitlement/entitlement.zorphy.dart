// dart format width=80
part of 'entitlement.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class Entitlement
    implements ZorphyEntityBase<String>, ZorphyBoundedWireEncodable {
  const Entitlement.fromTrusted({
    required this.id,
    required this.userId,
    required this.productId,
    required this.state,
    required this.grantedAt,
    this.expiresAt,
  });

  final String id;

  final String userId;

  final String productId;

  final EntitlementState state;

  final int grantedAt;

  final int? expiresAt;

  static const EntitlementLenses lenses = EntitlementLenses();

  static const ZorphySingleKeyDescriptor<Entitlement> descriptor =
      _EntitlementDescriptor._();

  static const String idPointer = '/id';

  static const String userIdPointer = '/userId';

  static const String productIdPointer = '/productId';

  static const String statePointer = '/state';

  static const String grantedAtPointer = '/grantedAt';

  static const String expiresAtPointer = '/expiresAt';

  EntitlementCopyWith get copyWith => _EntitlementCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Entitlement &&
        this.id == other.id &&
        this.userId == other.userId &&
        this.productId == other.productId &&
        this.state == other.state &&
        this.grantedAt == other.grantedAt &&
        this.expiresAt == other.expiresAt;
  }

  @override
  int get hashCode =>
      Object.hashAll([id, userId, productId, state, grantedAt, expiresAt]);

  @override
  String toString() =>
      'Entitlement(id: ${id}, userId: ${userId}, productId: ${productId}, state: ${state}, grantedAt: ${grantedAt}, expiresAt: ${expiresAt})';

  String get principalKey => id;

  static ZorphyBoundaryResult<Entitlement> fromWire(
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
      return BoundaryErr<Entitlement>(
        targetType: 'Entitlement',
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
          'productId',
          'state',
          'grantedAt',
          'expiresAt',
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
    final Object? raw_productId = rawMap['productId'];
    final String? _productId = _boundaryAs<String>(
      raw_productId,
      productIdPointer,
      violations,
    );
    final Object? raw_state = rawMap['state'];
    final EntitlementState? _state =
        ZorphyPatchWire.enumByName<EntitlementState>(
          EntitlementState.values,
          raw_state,
          statePointer,
          violations,
        );
    final Object? raw_grantedAt = rawMap['grantedAt'];
    final int? _grantedAt = _boundaryAs<int>(
      raw_grantedAt,
      grantedAtPointer,
      violations,
    );
    final Object? raw_expiresAt = rawMap['expiresAt'];
    int? _expiresAt;
    if (raw_expiresAt != null) {
      _expiresAt = _boundaryAs<int>(
        raw_expiresAt,
        expiresAtPointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<Entitlement>(
        targetType: 'Entitlement',
        violations: violations,
      );
    }
    return BoundaryOk<Entitlement>(
      Entitlement.fromTrusted(
        id: _id!,
        userId: _userId!,
        productId: _productId!,
        state: _state!,
        grantedAt: _grantedAt!,
        expiresAt: _expiresAt,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding Entitlement',
      );
    }
    final map = <String, Object?>{};
    map['id'] = this.id;
    map['userId'] = this.userId;
    map['productId'] = this.productId;
    map['state'] = this.state.name;
    map['grantedAt'] = this.grantedAt;
    final _expiresAt = this.expiresAt;
    if (_expiresAt != null) {
      map['expiresAt'] = _expiresAt;
    }
    return map;
  }

  static ZorphyBoundaryResult<Entitlement> fromJson(Map<String, dynamic> json) {
    return Entitlement.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [Entitlement].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<Entitlement, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      idPointer => ZorphyLens<Entitlement, Object?>(
        path: idPointer,
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String),
      ),
      userIdPointer => ZorphyLens<Entitlement, Object?>(
        path: userIdPointer,
        get: (root) => root.userId,
        set: (root, value) => root.copyWith(userId: value as String),
      ),
      productIdPointer => ZorphyLens<Entitlement, Object?>(
        path: productIdPointer,
        get: (root) => root.productId,
        set: (root, value) => root.copyWith(productId: value as String),
      ),
      statePointer => ZorphyLens<Entitlement, Object?>(
        path: statePointer,
        get: (root) => root.state,
        set: (root, value) => root.copyWith(state: value as EntitlementState),
      ),
      grantedAtPointer => ZorphyLens<Entitlement, Object?>(
        path: grantedAtPointer,
        get: (root) => root.grantedAt,
        set: (root, value) => root.copyWith(grantedAt: value as int),
      ),
      expiresAtPointer => ZorphyLens<Entitlement, Object?>(
        path: expiresAtPointer,
        get: (root) => root.expiresAt,
        set: (root, value) => root.copyWith(expiresAt: value as int?),
      ),
      _ => null,
    };
  }
}

abstract interface class EntitlementCopyWith {
  Entitlement call({
    String? id,
    String? userId,
    String? productId,
    EntitlementState? state,
    int? grantedAt,
    Object? expiresAt = _sentinel,
  });
}

final class _EntitlementCopyWith implements EntitlementCopyWith {
  const _EntitlementCopyWith(this._value);

  final Entitlement _value;

  @override
  Entitlement call({
    Object? id,
    Object? userId,
    Object? productId,
    Object? state,
    Object? grantedAt,
    Object? expiresAt = _sentinel,
  }) {
    _value;
    return Entitlement.fromTrusted(
      id: id == null ? _value.id : id as String,
      userId: userId == null ? _value.userId : userId as String,
      productId: productId == null ? _value.productId : productId as String,
      state: state == null ? _value.state : state as EntitlementState,
      grantedAt: grantedAt == null ? _value.grantedAt : grantedAt as int,
      expiresAt: _zorphyCopyWithIdentical(expiresAt, _sentinel)
          ? _value.expiresAt
          : expiresAt as int?,
    );
  }
}

final class EntitlementPatch implements ZorphyPatch<Entitlement> {
  EntitlementPatch({
    PatchValue<String> id = const PatchValue.unchanged(),
    PatchValue<String> userId = const PatchValue.unchanged(),
    PatchValue<String> productId = const PatchValue.unchanged(),
    PatchValue<EntitlementState> state = const PatchValue.unchanged(),
    PatchValue<int> grantedAt = const PatchValue.unchanged(),
    PatchValue<int?> expiresAt = const PatchValue.unchanged(),
  }) : id = id,
       userId = userId,
       productId = productId,
       state = state,
       grantedAt = grantedAt,
       expiresAt = expiresAt;

  final PatchValue<String> id;

  final PatchValue<String> userId;

  final PatchValue<String> productId;

  final PatchValue<EntitlementState> state;

  final PatchValue<int> grantedAt;

  final PatchValue<int?> expiresAt;

  EntitlementPatch withId(String value) {
    return EntitlementPatch(
      id: PatchValue.set(value),
      userId: this.userId,
      productId: this.productId,
      state: this.state,
      grantedAt: this.grantedAt,
      expiresAt: this.expiresAt,
    );
  }

  EntitlementPatch withUserId(String value) {
    return EntitlementPatch(
      id: this.id,
      userId: PatchValue.set(value),
      productId: this.productId,
      state: this.state,
      grantedAt: this.grantedAt,
      expiresAt: this.expiresAt,
    );
  }

  EntitlementPatch withProductId(String value) {
    return EntitlementPatch(
      id: this.id,
      userId: this.userId,
      productId: PatchValue.set(value),
      state: this.state,
      grantedAt: this.grantedAt,
      expiresAt: this.expiresAt,
    );
  }

  EntitlementPatch withState(EntitlementState value) {
    return EntitlementPatch(
      id: this.id,
      userId: this.userId,
      productId: this.productId,
      state: PatchValue.set(value),
      grantedAt: this.grantedAt,
      expiresAt: this.expiresAt,
    );
  }

  EntitlementPatch withGrantedAt(int value) {
    return EntitlementPatch(
      id: this.id,
      userId: this.userId,
      productId: this.productId,
      state: this.state,
      grantedAt: PatchValue.set(value),
      expiresAt: this.expiresAt,
    );
  }

  EntitlementPatch withExpiresAt(int? value) {
    return EntitlementPatch(
      id: this.id,
      userId: this.userId,
      productId: this.productId,
      state: this.state,
      grantedAt: this.grantedAt,
      expiresAt: PatchValue.set(value),
    );
  }

  @override
  bool get isEmpty {
    return id.isUnchanged &&
        userId.isUnchanged &&
        productId.isUnchanged &&
        state.isUnchanged &&
        grantedAt.isUnchanged &&
        expiresAt.isUnchanged;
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
            ? Entitlement.idPointer
            : '${Entitlement.idPointer}$pointer',
      );
    }
    for (final pointer in this.userId.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Entitlement.userIdPointer
            : '${Entitlement.userIdPointer}$pointer',
      );
    }
    for (final pointer in this.productId.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Entitlement.productIdPointer
            : '${Entitlement.productIdPointer}$pointer',
      );
    }
    for (final pointer in this.state.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Entitlement.statePointer
            : '${Entitlement.statePointer}$pointer',
      );
    }
    for (final pointer in this.grantedAt.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Entitlement.grantedAtPointer
            : '${Entitlement.grantedAtPointer}$pointer',
      );
    }
    for (final pointer in this.expiresAt.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Entitlement.expiresAtPointer
            : '${Entitlement.expiresAtPointer}$pointer',
      );
    }
    return paths;
  }

  @override
  Entitlement apply(covariant Entitlement target) {
    if (isEmpty) return target;
    return target.copyWith(
      id: this.id.isUnchanged ? target.id : this.id.valueOrNull,
      userId: this.userId.isUnchanged ? target.userId : this.userId.valueOrNull,
      productId: this.productId.isUnchanged
          ? target.productId
          : this.productId.valueOrNull,
      state: this.state.isUnchanged ? target.state : this.state.valueOrNull,
      grantedAt: this.grantedAt.isUnchanged
          ? target.grantedAt
          : this.grantedAt.valueOrNull,
      expiresAt: this.expiresAt.isUnchanged
          ? target.expiresAt
          : this.expiresAt.valueOrNull,
    );
  }

  @override
  EntitlementPatch compose(ZorphyPatch<Entitlement> next) {
    if (next.isEmpty) return this;
    if (next is! EntitlementPatch) {
      throw ArgumentError.value(
        next,
        'next',
        'EntitlementPatch cannot compose ${next.runtimeType}',
      );
    }
    if (isEmpty) return next;
    return EntitlementPatch(
      id: next.id.isUnchanged ? this.id : next.id,
      userId: next.userId.isUnchanged ? this.userId : next.userId,
      productId: next.productId.isUnchanged ? this.productId : next.productId,
      state: next.state.isUnchanged ? this.state : next.state,
      grantedAt: next.grantedAt.isUnchanged ? this.grantedAt : next.grantedAt,
      expiresAt: next.expiresAt.isUnchanged ? this.expiresAt : next.expiresAt,
    );
  }

  @override
  EntitlementPatch invert(Entitlement before) {
    return EntitlementPatch(
      id: this.id.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.id),
      userId: this.userId.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.userId),
      productId: this.productId.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.productId),
      state: this.state.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.state),
      grantedAt: this.grantedAt.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.grantedAt),
      expiresAt: this.expiresAt.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.expiresAt),
    );
  }

  @override
  Map<String, Object?> toWire() {
    final wire = <String, Object?>{};
    if (this.id.isSet) wire['id'] = this.id.valueOrNull;
    if (this.userId.isSet) wire['userId'] = this.userId.valueOrNull;
    if (this.productId.isSet) wire['productId'] = this.productId.valueOrNull;
    if (this.state.isSet)
      wire['state'] = this.state.valueOrNull == null
          ? null
          : EnumName(this.state.valueOrNull!).name;
    if (this.grantedAt.isSet) wire['grantedAt'] = this.grantedAt.valueOrNull;
    if (this.expiresAt.isSet) wire['expiresAt'] = this.expiresAt.valueOrNull;
    return wire;
  }

  Map<String, Object?> toEnvelope({Object? principalKey}) {
    return <String, Object?>{
      'entityType': 'Entitlement',
      'patchKind': 'Entitlement',
      'principalKey': principalKey,
      'ops': toWire(),
    };
  }

  static EntitlementPatch diff(Entitlement previous, Entitlement next) {
    if (identical(previous, next)) return EntitlementPatch();
    final patch_id = previous.id != next.id
        ? PatchValue<String>.set(next.id)
        : const PatchValue<String>.unchanged();
    final patch_userId = previous.userId != next.userId
        ? PatchValue<String>.set(next.userId)
        : const PatchValue<String>.unchanged();
    final patch_productId = previous.productId != next.productId
        ? PatchValue<String>.set(next.productId)
        : const PatchValue<String>.unchanged();
    final patch_state = previous.state != next.state
        ? PatchValue<EntitlementState>.set(next.state)
        : const PatchValue<EntitlementState>.unchanged();
    final patch_grantedAt = previous.grantedAt != next.grantedAt
        ? PatchValue<int>.set(next.grantedAt)
        : const PatchValue<int>.unchanged();
    final patch_expiresAt = previous.expiresAt != next.expiresAt
        ? PatchValue<int?>.set(next.expiresAt)
        : const PatchValue<int?>.unchanged();
    return EntitlementPatch(
      id: patch_id,
      userId: patch_userId,
      productId: patch_productId,
      state: patch_state,
      grantedAt: patch_grantedAt,
      expiresAt: patch_expiresAt,
    );
  }

  static ZorphyBoundaryResult<EntitlementPatch> fromWire(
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
    PatchValue<String>? productIdValue;
    if (ops != null && ops.containsKey('productId')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['productId'],
        '$prefix/productId',
        violations,
      );
      productIdValue = (() {
        final productIdDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/productId',
          violations,
        );
        return productIdDecoded == null
            ? null
            : PatchValue<String>.set(productIdDecoded);
      })();
    }
    PatchValue<EntitlementState>? stateValue;
    if (ops != null && ops.containsKey('state')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['state'],
        '$prefix/state',
        violations,
      );
      stateValue = (() {
        final stateDecoded = ZorphyPatchWire.enumByName<EntitlementState>(
          EntitlementState.values,
          rawValue,
          '$prefix/state',
          violations,
        );
        return stateDecoded == null
            ? null
            : PatchValue<EntitlementState>.set(stateDecoded);
      })();
    }
    PatchValue<int>? grantedAtValue;
    if (ops != null && ops.containsKey('grantedAt')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['grantedAt'],
        '$prefix/grantedAt',
        violations,
      );
      grantedAtValue = (() {
        final grantedAtDecoded = ZorphyPatchWire.as<int>(
          rawValue,
          '$prefix/grantedAt',
          violations,
        );
        return grantedAtDecoded == null
            ? null
            : PatchValue<int>.set(grantedAtDecoded);
      })();
    }
    PatchValue<int?>? expiresAtValue;
    if (ops != null && ops.containsKey('expiresAt')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['expiresAt'],
        '$prefix/expiresAt',
        violations,
      );
      expiresAtValue = (() {
        if (rawValue == null) return PatchValue<int?>.set(null);
        final expiresAtDecoded = ZorphyPatchWire.as<int>(
          rawValue,
          '$prefix/expiresAt',
          violations,
        );
        return expiresAtDecoded == null
            ? null
            : PatchValue<int?>.set(expiresAtDecoded);
      })();
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<EntitlementPatch>(
        targetType: 'EntitlementPatch',
        violations: violations,
      );
    }
    return BoundaryOk<EntitlementPatch>(
      EntitlementPatch(
        id: idValue ?? const PatchValue<String>.unchanged(),
        userId: userIdValue ?? const PatchValue<String>.unchanged(),
        productId: productIdValue ?? const PatchValue<String>.unchanged(),
        state: stateValue ?? const PatchValue<EntitlementState>.unchanged(),
        grantedAt: grantedAtValue ?? const PatchValue<int>.unchanged(),
        expiresAt: expiresAtValue ?? const PatchValue<int?>.unchanged(),
      ),
    );
  }
}

class EntitlementMockData {
  EntitlementMockData._();

  static Entitlement single({int seed = 0, int depth = 0}) {
    return Entitlement.fromTrusted(
      id: 'id-${seed}',
      userId: 'userid-${seed}',
      productId: 'productid-${seed}',
      state: EntitlementState.values[seed % EntitlementState.values.length],
      grantedAt: seed % 97 + 302,
      expiresAt: seed % 97 + 919,
    );
  }

  static Entitlement? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<Entitlement> list({int count = 10}) {
    return List<Entitlement>.generate(count, (index) => single(seed: index));
  }

  static EntitlementPatch samplePatch() {
    var patch = EntitlementPatch();
    patch = patch.withId('id-${0}');
    patch = patch.withUserId('userid-${0}');
    patch = patch.withProductId('productid-${0}');
    patch = patch.withState(
      EntitlementState.values[0 % EntitlementState.values.length],
    );
    patch = patch.withGrantedAt(0 % 97 + 302);
    patch = patch.withExpiresAt(0 % 97 + 919);
    return patch;
  }
}

class EntitlementWireFixtures {
  EntitlementWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return EntitlementMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('id'));
    maps.add(Map<String, Object?>.of(base)..['id'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('userId'));
    maps.add(Map<String, Object?>.of(base)..['userId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('productId'));
    maps.add(Map<String, Object?>.of(base)..['productId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('state'));
    maps.add(Map<String, Object?>.of(base)..remove('grantedAt'));
    maps.add(Map<String, Object?>.of(base)..['grantedAt'] = 'not-an-int');
    maps.add(Map<String, Object?>.of(base)..['expiresAt'] = 'not-an-int');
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

/// Typed lenses over [Entitlement] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `Entitlement.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class EntitlementLenses {
  const EntitlementLenses();

  ZorphyLens<Entitlement, String> get id =>
      const ZorphyLens<Entitlement, String>(
        path: Entitlement.idPointer,
        get: _getId,
        set: _setId,
      );

  static String _getId(Entitlement root) => root.id;

  static Entitlement _setId(Entitlement root, String value) =>
      root.copyWith(id: value);

  ZorphyLens<Entitlement, String> get userId =>
      const ZorphyLens<Entitlement, String>(
        path: Entitlement.userIdPointer,
        get: _getUserId,
        set: _setUserId,
      );

  static String _getUserId(Entitlement root) => root.userId;

  static Entitlement _setUserId(Entitlement root, String value) =>
      root.copyWith(userId: value);

  ZorphyLens<Entitlement, String> get productId =>
      const ZorphyLens<Entitlement, String>(
        path: Entitlement.productIdPointer,
        get: _getProductId,
        set: _setProductId,
      );

  static String _getProductId(Entitlement root) => root.productId;

  static Entitlement _setProductId(Entitlement root, String value) =>
      root.copyWith(productId: value);

  ZorphyLens<Entitlement, EntitlementState> get state =>
      const ZorphyLens<Entitlement, EntitlementState>(
        path: Entitlement.statePointer,
        get: _getState,
        set: _setState,
      );

  static EntitlementState _getState(Entitlement root) => root.state;

  static Entitlement _setState(Entitlement root, EntitlementState value) =>
      root.copyWith(state: value);

  ZorphyLens<Entitlement, int> get grantedAt =>
      const ZorphyLens<Entitlement, int>(
        path: Entitlement.grantedAtPointer,
        get: _getGrantedAt,
        set: _setGrantedAt,
      );

  static int _getGrantedAt(Entitlement root) => root.grantedAt;

  static Entitlement _setGrantedAt(Entitlement root, int value) =>
      root.copyWith(grantedAt: value);

  ZorphyLens<Entitlement, int?> get expiresAt =>
      const ZorphyLens<Entitlement, int?>(
        path: Entitlement.expiresAtPointer,
        get: _getExpiresAt,
        set: _setExpiresAt,
      );

  static int? _getExpiresAt(Entitlement root) => root.expiresAt;

  static Entitlement _setExpiresAt(Entitlement root, int? value) =>
      root.copyWith(expiresAt: value);
}

/// Typed field descriptors over [Entitlement] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `EntitlementFields.all`.
abstract final class EntitlementFields {
  static const ZorphyField<Entitlement, String> id =
      ZorphyField<Entitlement, String>(
        name: 'id',
        jsonKey: 'id',
        pointer: Entitlement.idPointer,
        get: _getId,
        set: _setId,
      );

  static const ZorphyField<Entitlement, String> userId =
      ZorphyField<Entitlement, String>(
        name: 'userId',
        jsonKey: 'userId',
        pointer: Entitlement.userIdPointer,
        get: _getUserId,
        set: _setUserId,
      );

  static const ZorphyField<Entitlement, String> productId =
      ZorphyField<Entitlement, String>(
        name: 'productId',
        jsonKey: 'productId',
        pointer: Entitlement.productIdPointer,
        get: _getProductId,
        set: _setProductId,
      );

  static const ZorphyField<Entitlement, EntitlementState> state =
      ZorphyField<Entitlement, EntitlementState>(
        name: 'state',
        jsonKey: 'state',
        pointer: Entitlement.statePointer,
        get: _getState,
        set: _setState,
      );

  static const ZorphyField<Entitlement, int> grantedAt =
      ZorphyField<Entitlement, int>(
        name: 'grantedAt',
        jsonKey: 'grantedAt',
        pointer: Entitlement.grantedAtPointer,
        get: _getGrantedAt,
        set: _setGrantedAt,
      );

  static const ZorphyField<Entitlement, int?> expiresAt =
      ZorphyField<Entitlement, int?>(
        name: 'expiresAt',
        jsonKey: 'expiresAt',
        pointer: Entitlement.expiresAtPointer,
        get: _getExpiresAt,
        set: _setExpiresAt,
      );

  static final List<ZorphyField<Entitlement, Object?>> all = List.unmodifiable([
    id.asObject,
    userId.asObject,
    productId.asObject,
    state.asObject,
    grantedAt.asObject,
    expiresAt.asObject,
  ]);

  static String _getId(Entitlement root) => root.id;

  static Entitlement _setId(Entitlement root, String value) =>
      root.copyWith(id: value);

  static String _getUserId(Entitlement root) => root.userId;

  static Entitlement _setUserId(Entitlement root, String value) =>
      root.copyWith(userId: value);

  static String _getProductId(Entitlement root) => root.productId;

  static Entitlement _setProductId(Entitlement root, String value) =>
      root.copyWith(productId: value);

  static EntitlementState _getState(Entitlement root) => root.state;

  static Entitlement _setState(Entitlement root, EntitlementState value) =>
      root.copyWith(state: value);

  static int _getGrantedAt(Entitlement root) => root.grantedAt;

  static Entitlement _setGrantedAt(Entitlement root, int value) =>
      root.copyWith(grantedAt: value);

  static int? _getExpiresAt(Entitlement root) => root.expiresAt;

  static Entitlement _setExpiresAt(Entitlement root, int? value) =>
      root.copyWith(expiresAt: value);
}

/// The reflection-free descriptor for [Entitlement] (issue #251).
final class _EntitlementDescriptor
    implements
        ZorphySingleKeyDescriptor<Entitlement>,
        ZorphyPatchWireDecodable<Entitlement>,
        ZorphyKeyMapDigestible<Entitlement>,
        ZorphySingleKeyDigestible<Entitlement> {
  const _EntitlementDescriptor._();

  String get typeName {
    return 'Entitlement';
  }

  int get schemaVersion {
    return 1;
  }

  Map<String, Object?> Function(Map<String, Object?> raw, int fromVersion)?
  get migrateWire {
    return null;
  }

  List<Field<Entitlement, Object?>> get principalKeyFields {
    return [
      Field<Entitlement, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
    ];
  }

  Field<Entitlement, Object?> get principalKeyField {
    return principalKeyFields.single;
  }

  Map<String, Object?> encodeKey(Entitlement entity) {
    return <String, Object?>{'id': entity.id};
  }

  ZorphyBoundaryResult<void> validateKey(Entitlement entity) {
    final violations = <FieldViolation>[];
    if (violations.isEmpty) return const BoundaryOk<void>(null);
    return BoundaryErr<void>(
      targetType: 'Entitlement',
      violations: List<FieldViolation>.unmodifiable(violations),
    );
  }

  String keyDigest(Entitlement entity) {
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

  Object? keyComponent(Entitlement entity, String field) {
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
          path: Entitlement.idPointer,
          expected: 'String',
          actual: c0 == null ? 'null' : c0.runtimeType.toString(),
          code: c0 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr(
        targetType: 'Entitlement',
        violations: List<FieldViolation>.unmodifiable(violations),
      );
    }
    return BoundaryOk(c0 as String);
  }

  List<Field<Entitlement, Object?>> get fields {
    return [
      Field<Entitlement, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
      Field<Entitlement, Object?>(
        'userId',
        (entity) => entity.userId,
        (entity, value) => entity.copyWith(userId: value as String),
      ),
      Field<Entitlement, Object?>(
        'productId',
        (entity) => entity.productId,
        (entity, value) => entity.copyWith(productId: value as String),
      ),
      Field<Entitlement, Object?>(
        'state',
        (entity) => entity.state,
        (entity, value) => entity.copyWith(state: value as EntitlementState),
      ),
      Field<Entitlement, Object?>(
        'grantedAt',
        (entity) => entity.grantedAt,
        (entity, value) => entity.copyWith(grantedAt: value as int),
      ),
      Field<Entitlement, Object?>(
        'expiresAt',
        (entity) => entity.expiresAt,
        (entity, value) => entity.copyWith(expiresAt: value as int?),
      ),
    ];
  }

  List<ZorphyIndex<Entitlement>> get indexes {
    return const <ZorphyIndex<Entitlement>>[];
  }

  ZorphyPatch<Entitlement> diff(Entitlement previous, Entitlement next) {
    return EntitlementPatch.diff(previous, next);
  }

  Entitlement applyPatch(Entitlement entity, ZorphyPatch<Entitlement> patch) {
    return patch.apply(entity);
  }

  Map<String, Object?> toWire(Entitlement entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<Entitlement> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return Entitlement.fromWire(raw, mode: mode);
  }

  ZorphyBoundaryResult<ZorphyPatch<Entitlement>> patchFromWire(
    Map<String, Object?> raw,
  ) {
    return EntitlementPatch.fromWire(raw)
        .fold<ZorphyBoundaryResult<ZorphyPatch<Entitlement>>>(
          (value) => BoundaryOk<ZorphyPatch<Entitlement>>(value),
          (error) => BoundaryErr<ZorphyPatch<Entitlement>>(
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

  Object principalKeyOf(Entitlement entity) {
    return entity.id;
  }

  Field<Entitlement, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }

  Set<String> conflictingPaths(
    ZorphyPatch<Entitlement> a,
    ZorphyPatch<Entitlement> b,
  ) {
    final mine = a.toWire().keys.toSet();
    final theirs = b.toWire().keys.toSet();
    return <String>{for (final key in mine.intersection(theirs)) '/$key'};
  }

  ZorphyPatch<Entitlement> composePatches(
    ZorphyPatch<Entitlement> base,
    ZorphyPatch<Entitlement> next,
  ) {
    return base.compose(next);
  }
}
