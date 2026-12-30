// dart format width=80
part of 'purchase.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class Purchase
    implements ZorphyEntityBase<String>, ZorphyBoundedWireEncodable {
  const Purchase.fromTrusted({
    required this.id,
    required this.productId,
    required this.state,
    required this.purchasedAt,
    this.expiresAt,
    required this.userId,
  });

  final String id;

  final String productId;

  final PurchaseState state;

  final int purchasedAt;

  final int? expiresAt;

  final String userId;

  static const PurchaseLenses lenses = PurchaseLenses();

  static const ZorphySingleKeyDescriptor<Purchase> descriptor =
      _PurchaseDescriptor._();

  static const String idPointer = '/id';

  static const String productIdPointer = '/productId';

  static const String statePointer = '/state';

  static const String purchasedAtPointer = '/purchasedAt';

  static const String expiresAtPointer = '/expiresAt';

  static const String userIdPointer = '/userId';

  PurchaseCopyWith get copyWith => _PurchaseCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Purchase &&
        this.id == other.id &&
        this.productId == other.productId &&
        this.state == other.state &&
        this.purchasedAt == other.purchasedAt &&
        this.expiresAt == other.expiresAt &&
        this.userId == other.userId;
  }

  @override
  int get hashCode =>
      Object.hashAll([id, productId, state, purchasedAt, expiresAt, userId]);

  @override
  String toString() =>
      'Purchase(id: ${id}, productId: ${productId}, state: ${state}, purchasedAt: ${purchasedAt}, expiresAt: ${expiresAt}, userId: ${userId})';

  String get principalKey => id;

  static ZorphyBoundaryResult<Purchase> fromWire(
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
      return BoundaryErr<Purchase>(
        targetType: 'Purchase',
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
          'productId',
          'state',
          'purchasedAt',
          'expiresAt',
          'userId',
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
    final Object? raw_productId = rawMap['productId'];
    final String? _productId = _boundaryAs<String>(
      raw_productId,
      productIdPointer,
      violations,
    );
    final Object? raw_state = rawMap['state'];
    final PurchaseState? _state = ZorphyPatchWire.enumByName<PurchaseState>(
      PurchaseState.values,
      raw_state,
      statePointer,
      violations,
    );
    final Object? raw_purchasedAt = rawMap['purchasedAt'];
    final int? _purchasedAt = _boundaryAs<int>(
      raw_purchasedAt,
      purchasedAtPointer,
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
    final Object? raw_userId = rawMap['userId'];
    final String? _userId = _boundaryAs<String>(
      raw_userId,
      userIdPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<Purchase>(
        targetType: 'Purchase',
        violations: violations,
      );
    }
    return BoundaryOk<Purchase>(
      Purchase.fromTrusted(
        id: _id!,
        productId: _productId!,
        state: _state!,
        purchasedAt: _purchasedAt!,
        expiresAt: _expiresAt,
        userId: _userId!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding Purchase',
      );
    }
    final map = <String, Object?>{};
    map['id'] = this.id;
    map['productId'] = this.productId;
    map['state'] = this.state.name;
    map['purchasedAt'] = this.purchasedAt;
    final _expiresAt = this.expiresAt;
    if (_expiresAt != null) {
      map['expiresAt'] = _expiresAt;
    }
    map['userId'] = this.userId;
    return map;
  }

  static ZorphyBoundaryResult<Purchase> fromJson(Map<String, dynamic> json) {
    return Purchase.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [Purchase].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<Purchase, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      idPointer => ZorphyLens<Purchase, Object?>(
        path: idPointer,
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String),
      ),
      productIdPointer => ZorphyLens<Purchase, Object?>(
        path: productIdPointer,
        get: (root) => root.productId,
        set: (root, value) => root.copyWith(productId: value as String),
      ),
      statePointer => ZorphyLens<Purchase, Object?>(
        path: statePointer,
        get: (root) => root.state,
        set: (root, value) => root.copyWith(state: value as PurchaseState),
      ),
      purchasedAtPointer => ZorphyLens<Purchase, Object?>(
        path: purchasedAtPointer,
        get: (root) => root.purchasedAt,
        set: (root, value) => root.copyWith(purchasedAt: value as int),
      ),
      expiresAtPointer => ZorphyLens<Purchase, Object?>(
        path: expiresAtPointer,
        get: (root) => root.expiresAt,
        set: (root, value) => root.copyWith(expiresAt: value as int?),
      ),
      userIdPointer => ZorphyLens<Purchase, Object?>(
        path: userIdPointer,
        get: (root) => root.userId,
        set: (root, value) => root.copyWith(userId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class PurchaseCopyWith {
  Purchase call({
    String? id,
    String? productId,
    PurchaseState? state,
    int? purchasedAt,
    Object? expiresAt = _sentinel,
    String? userId,
  });
}

final class _PurchaseCopyWith implements PurchaseCopyWith {
  const _PurchaseCopyWith(this._value);

  final Purchase _value;

  @override
  Purchase call({
    Object? id,
    Object? productId,
    Object? state,
    Object? purchasedAt,
    Object? expiresAt = _sentinel,
    Object? userId,
  }) {
    _value;
    return Purchase.fromTrusted(
      id: id == null ? _value.id : id as String,
      productId: productId == null ? _value.productId : productId as String,
      state: state == null ? _value.state : state as PurchaseState,
      purchasedAt: purchasedAt == null
          ? _value.purchasedAt
          : purchasedAt as int,
      expiresAt: _zorphyCopyWithIdentical(expiresAt, _sentinel)
          ? _value.expiresAt
          : expiresAt as int?,
      userId: userId == null ? _value.userId : userId as String,
    );
  }
}

final class PurchasePatch implements ZorphyPatch<Purchase> {
  PurchasePatch({
    PatchValue<String> id = const PatchValue.unchanged(),
    PatchValue<String> productId = const PatchValue.unchanged(),
    PatchValue<PurchaseState> state = const PatchValue.unchanged(),
    PatchValue<int> purchasedAt = const PatchValue.unchanged(),
    PatchValue<int?> expiresAt = const PatchValue.unchanged(),
    PatchValue<String> userId = const PatchValue.unchanged(),
  }) : id = id,
       productId = productId,
       state = state,
       purchasedAt = purchasedAt,
       expiresAt = expiresAt,
       userId = userId;

  final PatchValue<String> id;

  final PatchValue<String> productId;

  final PatchValue<PurchaseState> state;

  final PatchValue<int> purchasedAt;

  final PatchValue<int?> expiresAt;

  final PatchValue<String> userId;

  PurchasePatch withId(String value) {
    return PurchasePatch(
      id: PatchValue.set(value),
      productId: this.productId,
      state: this.state,
      purchasedAt: this.purchasedAt,
      expiresAt: this.expiresAt,
      userId: this.userId,
    );
  }

  PurchasePatch withProductId(String value) {
    return PurchasePatch(
      id: this.id,
      productId: PatchValue.set(value),
      state: this.state,
      purchasedAt: this.purchasedAt,
      expiresAt: this.expiresAt,
      userId: this.userId,
    );
  }

  PurchasePatch withState(PurchaseState value) {
    return PurchasePatch(
      id: this.id,
      productId: this.productId,
      state: PatchValue.set(value),
      purchasedAt: this.purchasedAt,
      expiresAt: this.expiresAt,
      userId: this.userId,
    );
  }

  PurchasePatch withPurchasedAt(int value) {
    return PurchasePatch(
      id: this.id,
      productId: this.productId,
      state: this.state,
      purchasedAt: PatchValue.set(value),
      expiresAt: this.expiresAt,
      userId: this.userId,
    );
  }

  PurchasePatch withExpiresAt(int? value) {
    return PurchasePatch(
      id: this.id,
      productId: this.productId,
      state: this.state,
      purchasedAt: this.purchasedAt,
      expiresAt: PatchValue.set(value),
      userId: this.userId,
    );
  }

  PurchasePatch withUserId(String value) {
    return PurchasePatch(
      id: this.id,
      productId: this.productId,
      state: this.state,
      purchasedAt: this.purchasedAt,
      expiresAt: this.expiresAt,
      userId: PatchValue.set(value),
    );
  }

  @override
  bool get isEmpty {
    return id.isUnchanged &&
        productId.isUnchanged &&
        state.isUnchanged &&
        purchasedAt.isUnchanged &&
        expiresAt.isUnchanged &&
        userId.isUnchanged;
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
        pointer.isEmpty ? Purchase.idPointer : '${Purchase.idPointer}$pointer',
      );
    }
    for (final pointer in this.productId.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Purchase.productIdPointer
            : '${Purchase.productIdPointer}$pointer',
      );
    }
    for (final pointer in this.state.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Purchase.statePointer
            : '${Purchase.statePointer}$pointer',
      );
    }
    for (final pointer in this.purchasedAt.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Purchase.purchasedAtPointer
            : '${Purchase.purchasedAtPointer}$pointer',
      );
    }
    for (final pointer in this.expiresAt.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Purchase.expiresAtPointer
            : '${Purchase.expiresAtPointer}$pointer',
      );
    }
    for (final pointer in this.userId.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Purchase.userIdPointer
            : '${Purchase.userIdPointer}$pointer',
      );
    }
    return paths;
  }

  @override
  Purchase apply(covariant Purchase target) {
    if (isEmpty) return target;
    return target.copyWith(
      id: this.id.isUnchanged ? target.id : this.id.valueOrNull,
      productId: this.productId.isUnchanged
          ? target.productId
          : this.productId.valueOrNull,
      state: this.state.isUnchanged ? target.state : this.state.valueOrNull,
      purchasedAt: this.purchasedAt.isUnchanged
          ? target.purchasedAt
          : this.purchasedAt.valueOrNull,
      expiresAt: this.expiresAt.isUnchanged
          ? target.expiresAt
          : this.expiresAt.valueOrNull,
      userId: this.userId.isUnchanged ? target.userId : this.userId.valueOrNull,
    );
  }

  @override
  PurchasePatch compose(ZorphyPatch<Purchase> next) {
    if (next.isEmpty) return this;
    if (next is! PurchasePatch) {
      throw ArgumentError.value(
        next,
        'next',
        'PurchasePatch cannot compose ${next.runtimeType}',
      );
    }
    if (isEmpty) return next;
    return PurchasePatch(
      id: next.id.isUnchanged ? this.id : next.id,
      productId: next.productId.isUnchanged ? this.productId : next.productId,
      state: next.state.isUnchanged ? this.state : next.state,
      purchasedAt: next.purchasedAt.isUnchanged
          ? this.purchasedAt
          : next.purchasedAt,
      expiresAt: next.expiresAt.isUnchanged ? this.expiresAt : next.expiresAt,
      userId: next.userId.isUnchanged ? this.userId : next.userId,
    );
  }

  @override
  PurchasePatch invert(Purchase before) {
    return PurchasePatch(
      id: this.id.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.id),
      productId: this.productId.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.productId),
      state: this.state.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.state),
      purchasedAt: this.purchasedAt.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.purchasedAt),
      expiresAt: this.expiresAt.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.expiresAt),
      userId: this.userId.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.userId),
    );
  }

  @override
  Map<String, Object?> toWire() {
    final wire = <String, Object?>{};
    if (this.id.isSet) wire['id'] = this.id.valueOrNull;
    if (this.productId.isSet) wire['productId'] = this.productId.valueOrNull;
    if (this.state.isSet)
      wire['state'] = this.state.valueOrNull == null
          ? null
          : EnumName(this.state.valueOrNull!).name;
    if (this.purchasedAt.isSet)
      wire['purchasedAt'] = this.purchasedAt.valueOrNull;
    if (this.expiresAt.isSet) wire['expiresAt'] = this.expiresAt.valueOrNull;
    if (this.userId.isSet) wire['userId'] = this.userId.valueOrNull;
    return wire;
  }

  Map<String, Object?> toEnvelope({Object? principalKey}) {
    return <String, Object?>{
      'entityType': 'Purchase',
      'patchKind': 'Purchase',
      'principalKey': principalKey,
      'ops': toWire(),
    };
  }

  static PurchasePatch diff(Purchase previous, Purchase next) {
    if (identical(previous, next)) return PurchasePatch();
    final patch_id = previous.id != next.id
        ? PatchValue<String>.set(next.id)
        : const PatchValue<String>.unchanged();
    final patch_productId = previous.productId != next.productId
        ? PatchValue<String>.set(next.productId)
        : const PatchValue<String>.unchanged();
    final patch_state = previous.state != next.state
        ? PatchValue<PurchaseState>.set(next.state)
        : const PatchValue<PurchaseState>.unchanged();
    final patch_purchasedAt = previous.purchasedAt != next.purchasedAt
        ? PatchValue<int>.set(next.purchasedAt)
        : const PatchValue<int>.unchanged();
    final patch_expiresAt = previous.expiresAt != next.expiresAt
        ? PatchValue<int?>.set(next.expiresAt)
        : const PatchValue<int?>.unchanged();
    final patch_userId = previous.userId != next.userId
        ? PatchValue<String>.set(next.userId)
        : const PatchValue<String>.unchanged();
    return PurchasePatch(
      id: patch_id,
      productId: patch_productId,
      state: patch_state,
      purchasedAt: patch_purchasedAt,
      expiresAt: patch_expiresAt,
      userId: patch_userId,
    );
  }

  static ZorphyBoundaryResult<PurchasePatch> fromWire(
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
    PatchValue<PurchaseState>? stateValue;
    if (ops != null && ops.containsKey('state')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['state'],
        '$prefix/state',
        violations,
      );
      stateValue = (() {
        final stateDecoded = ZorphyPatchWire.enumByName<PurchaseState>(
          PurchaseState.values,
          rawValue,
          '$prefix/state',
          violations,
        );
        return stateDecoded == null
            ? null
            : PatchValue<PurchaseState>.set(stateDecoded);
      })();
    }
    PatchValue<int>? purchasedAtValue;
    if (ops != null && ops.containsKey('purchasedAt')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['purchasedAt'],
        '$prefix/purchasedAt',
        violations,
      );
      purchasedAtValue = (() {
        final purchasedAtDecoded = ZorphyPatchWire.as<int>(
          rawValue,
          '$prefix/purchasedAt',
          violations,
        );
        return purchasedAtDecoded == null
            ? null
            : PatchValue<int>.set(purchasedAtDecoded);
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
    if (violations.isNotEmpty) {
      return BoundaryErr<PurchasePatch>(
        targetType: 'PurchasePatch',
        violations: violations,
      );
    }
    return BoundaryOk<PurchasePatch>(
      PurchasePatch(
        id: idValue ?? const PatchValue<String>.unchanged(),
        productId: productIdValue ?? const PatchValue<String>.unchanged(),
        state: stateValue ?? const PatchValue<PurchaseState>.unchanged(),
        purchasedAt: purchasedAtValue ?? const PatchValue<int>.unchanged(),
        expiresAt: expiresAtValue ?? const PatchValue<int?>.unchanged(),
        userId: userIdValue ?? const PatchValue<String>.unchanged(),
      ),
    );
  }
}

class PurchaseMockData {
  PurchaseMockData._();

  static Purchase single({int seed = 0, int depth = 0}) {
    return Purchase.fromTrusted(
      id: 'id-${seed}',
      productId: 'productid-${seed}',
      state: PurchaseState.values[seed % PurchaseState.values.length],
      purchasedAt: seed % 97 + 990,
      expiresAt: seed % 97 + 919,
      userId: 'userid-${seed}',
    );
  }

  static Purchase? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<Purchase> list({int count = 10}) {
    return List<Purchase>.generate(count, (index) => single(seed: index));
  }

  static PurchasePatch samplePatch() {
    var patch = PurchasePatch();
    patch = patch.withId('id-${0}');
    patch = patch.withProductId('productid-${0}');
    patch = patch.withState(
      PurchaseState.values[0 % PurchaseState.values.length],
    );
    patch = patch.withPurchasedAt(0 % 97 + 990);
    patch = patch.withExpiresAt(0 % 97 + 919);
    patch = patch.withUserId('userid-${0}');
    return patch;
  }
}

class PurchaseWireFixtures {
  PurchaseWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return PurchaseMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('id'));
    maps.add(Map<String, Object?>.of(base)..['id'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('productId'));
    maps.add(Map<String, Object?>.of(base)..['productId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('state'));
    maps.add(Map<String, Object?>.of(base)..remove('purchasedAt'));
    maps.add(Map<String, Object?>.of(base)..['purchasedAt'] = 'not-an-int');
    maps.add(Map<String, Object?>.of(base)..['expiresAt'] = 'not-an-int');
    maps.add(Map<String, Object?>.of(base)..remove('userId'));
    maps.add(Map<String, Object?>.of(base)..['userId'] = 12345);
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

/// Typed lenses over [Purchase] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `Purchase.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PurchaseLenses {
  const PurchaseLenses();

  ZorphyLens<Purchase, String> get id => const ZorphyLens<Purchase, String>(
    path: Purchase.idPointer,
    get: _getId,
    set: _setId,
  );

  static String _getId(Purchase root) => root.id;

  static Purchase _setId(Purchase root, String value) =>
      root.copyWith(id: value);

  ZorphyLens<Purchase, String> get productId =>
      const ZorphyLens<Purchase, String>(
        path: Purchase.productIdPointer,
        get: _getProductId,
        set: _setProductId,
      );

  static String _getProductId(Purchase root) => root.productId;

  static Purchase _setProductId(Purchase root, String value) =>
      root.copyWith(productId: value);

  ZorphyLens<Purchase, PurchaseState> get state =>
      const ZorphyLens<Purchase, PurchaseState>(
        path: Purchase.statePointer,
        get: _getState,
        set: _setState,
      );

  static PurchaseState _getState(Purchase root) => root.state;

  static Purchase _setState(Purchase root, PurchaseState value) =>
      root.copyWith(state: value);

  ZorphyLens<Purchase, int> get purchasedAt => const ZorphyLens<Purchase, int>(
    path: Purchase.purchasedAtPointer,
    get: _getPurchasedAt,
    set: _setPurchasedAt,
  );

  static int _getPurchasedAt(Purchase root) => root.purchasedAt;

  static Purchase _setPurchasedAt(Purchase root, int value) =>
      root.copyWith(purchasedAt: value);

  ZorphyLens<Purchase, int?> get expiresAt => const ZorphyLens<Purchase, int?>(
    path: Purchase.expiresAtPointer,
    get: _getExpiresAt,
    set: _setExpiresAt,
  );

  static int? _getExpiresAt(Purchase root) => root.expiresAt;

  static Purchase _setExpiresAt(Purchase root, int? value) =>
      root.copyWith(expiresAt: value);

  ZorphyLens<Purchase, String> get userId => const ZorphyLens<Purchase, String>(
    path: Purchase.userIdPointer,
    get: _getUserId,
    set: _setUserId,
  );

  static String _getUserId(Purchase root) => root.userId;

  static Purchase _setUserId(Purchase root, String value) =>
      root.copyWith(userId: value);
}

/// Typed field descriptors over [Purchase] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PurchaseFields.all`.
abstract final class PurchaseFields {
  static const ZorphyField<Purchase, String> id = ZorphyField<Purchase, String>(
    name: 'id',
    jsonKey: 'id',
    pointer: Purchase.idPointer,
    get: _getId,
    set: _setId,
  );

  static const ZorphyField<Purchase, String> productId =
      ZorphyField<Purchase, String>(
        name: 'productId',
        jsonKey: 'productId',
        pointer: Purchase.productIdPointer,
        get: _getProductId,
        set: _setProductId,
      );

  static const ZorphyField<Purchase, PurchaseState> state =
      ZorphyField<Purchase, PurchaseState>(
        name: 'state',
        jsonKey: 'state',
        pointer: Purchase.statePointer,
        get: _getState,
        set: _setState,
      );

  static const ZorphyField<Purchase, int> purchasedAt =
      ZorphyField<Purchase, int>(
        name: 'purchasedAt',
        jsonKey: 'purchasedAt',
        pointer: Purchase.purchasedAtPointer,
        get: _getPurchasedAt,
        set: _setPurchasedAt,
      );

  static const ZorphyField<Purchase, int?> expiresAt =
      ZorphyField<Purchase, int?>(
        name: 'expiresAt',
        jsonKey: 'expiresAt',
        pointer: Purchase.expiresAtPointer,
        get: _getExpiresAt,
        set: _setExpiresAt,
      );

  static const ZorphyField<Purchase, String> userId =
      ZorphyField<Purchase, String>(
        name: 'userId',
        jsonKey: 'userId',
        pointer: Purchase.userIdPointer,
        get: _getUserId,
        set: _setUserId,
      );

  static final List<ZorphyField<Purchase, Object?>> all = List.unmodifiable([
    id.asObject,
    productId.asObject,
    state.asObject,
    purchasedAt.asObject,
    expiresAt.asObject,
    userId.asObject,
  ]);

  static String _getId(Purchase root) => root.id;

  static Purchase _setId(Purchase root, String value) =>
      root.copyWith(id: value);

  static String _getProductId(Purchase root) => root.productId;

  static Purchase _setProductId(Purchase root, String value) =>
      root.copyWith(productId: value);

  static PurchaseState _getState(Purchase root) => root.state;

  static Purchase _setState(Purchase root, PurchaseState value) =>
      root.copyWith(state: value);

  static int _getPurchasedAt(Purchase root) => root.purchasedAt;

  static Purchase _setPurchasedAt(Purchase root, int value) =>
      root.copyWith(purchasedAt: value);

  static int? _getExpiresAt(Purchase root) => root.expiresAt;

  static Purchase _setExpiresAt(Purchase root, int? value) =>
      root.copyWith(expiresAt: value);

  static String _getUserId(Purchase root) => root.userId;

  static Purchase _setUserId(Purchase root, String value) =>
      root.copyWith(userId: value);
}

/// The reflection-free descriptor for [Purchase] (issue #251).
final class _PurchaseDescriptor
    implements
        ZorphySingleKeyDescriptor<Purchase>,
        ZorphyPatchWireDecodable<Purchase>,
        ZorphyKeyMapDigestible<Purchase>,
        ZorphySingleKeyDigestible<Purchase> {
  const _PurchaseDescriptor._();

  String get typeName {
    return 'Purchase';
  }

  int get schemaVersion {
    return 1;
  }

  Map<String, Object?> Function(Map<String, Object?> raw, int fromVersion)?
  get migrateWire {
    return null;
  }

  List<Field<Purchase, Object?>> get principalKeyFields {
    return [
      Field<Purchase, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
    ];
  }

  Field<Purchase, Object?> get principalKeyField {
    return principalKeyFields.single;
  }

  Map<String, Object?> encodeKey(Purchase entity) {
    return <String, Object?>{'id': entity.id};
  }

  ZorphyBoundaryResult<void> validateKey(Purchase entity) {
    final violations = <FieldViolation>[];
    if (violations.isEmpty) return const BoundaryOk<void>(null);
    return BoundaryErr<void>(
      targetType: 'Purchase',
      violations: List<FieldViolation>.unmodifiable(violations),
    );
  }

  String keyDigest(Purchase entity) {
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

  Object? keyComponent(Purchase entity, String field) {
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
          path: Purchase.idPointer,
          expected: 'String',
          actual: c0 == null ? 'null' : c0.runtimeType.toString(),
          code: c0 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr(
        targetType: 'Purchase',
        violations: List<FieldViolation>.unmodifiable(violations),
      );
    }
    return BoundaryOk(c0 as String);
  }

  List<Field<Purchase, Object?>> get fields {
    return [
      Field<Purchase, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
      Field<Purchase, Object?>(
        'productId',
        (entity) => entity.productId,
        (entity, value) => entity.copyWith(productId: value as String),
      ),
      Field<Purchase, Object?>(
        'state',
        (entity) => entity.state,
        (entity, value) => entity.copyWith(state: value as PurchaseState),
      ),
      Field<Purchase, Object?>(
        'purchasedAt',
        (entity) => entity.purchasedAt,
        (entity, value) => entity.copyWith(purchasedAt: value as int),
      ),
      Field<Purchase, Object?>(
        'expiresAt',
        (entity) => entity.expiresAt,
        (entity, value) => entity.copyWith(expiresAt: value as int?),
      ),
      Field<Purchase, Object?>(
        'userId',
        (entity) => entity.userId,
        (entity, value) => entity.copyWith(userId: value as String),
      ),
    ];
  }

  List<ZorphyIndex<Purchase>> get indexes {
    return const <ZorphyIndex<Purchase>>[];
  }

  ZorphyPatch<Purchase> diff(Purchase previous, Purchase next) {
    return PurchasePatch.diff(previous, next);
  }

  Purchase applyPatch(Purchase entity, ZorphyPatch<Purchase> patch) {
    return patch.apply(entity);
  }

  Map<String, Object?> toWire(Purchase entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<Purchase> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return Purchase.fromWire(raw, mode: mode);
  }

  ZorphyBoundaryResult<ZorphyPatch<Purchase>> patchFromWire(
    Map<String, Object?> raw,
  ) {
    return PurchasePatch.fromWire(raw)
        .fold<ZorphyBoundaryResult<ZorphyPatch<Purchase>>>(
          (value) => BoundaryOk<ZorphyPatch<Purchase>>(value),
          (error) => BoundaryErr<ZorphyPatch<Purchase>>(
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

  Object principalKeyOf(Purchase entity) {
    return entity.id;
  }

  Field<Purchase, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }

  Set<String> conflictingPaths(
    ZorphyPatch<Purchase> a,
    ZorphyPatch<Purchase> b,
  ) {
    final mine = a.toWire().keys.toSet();
    final theirs = b.toWire().keys.toSet();
    return <String>{for (final key in mine.intersection(theirs)) '/$key'};
  }

  ZorphyPatch<Purchase> composePatches(
    ZorphyPatch<Purchase> base,
    ZorphyPatch<Purchase> next,
  ) {
    return base.compose(next);
  }
}
