// dart format width=80
part of 'product.dart';

// ignore_for_file: type=lint
final class Product
    implements ZorphyEntityBase<String>, ZorphyBoundedWireEncodable {
  const Product.fromTrusted({
    required this.id,
    required this.storeId,
    required this.title,
    required this.description,
    required this.priceMicros,
    required this.currency,
    required this.period,
  });

  final String id;

  final String storeId;

  final String title;

  final String description;

  final int priceMicros;

  final String currency;

  final String period;

  static const ProductLenses lenses = ProductLenses();

  static const ZorphySingleKeyDescriptor<Product> descriptor =
      _ProductDescriptor._();

  static const String idPointer = '/id';

  static const String storeIdPointer = '/storeId';

  static const String titlePointer = '/title';

  static const String descriptionPointer = '/description';

  static const String priceMicrosPointer = '/priceMicros';

  static const String currencyPointer = '/currency';

  static const String periodPointer = '/period';

  ProductCopyWith get copyWith => _ProductCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Product &&
        this.id == other.id &&
        this.storeId == other.storeId &&
        this.title == other.title &&
        this.description == other.description &&
        this.priceMicros == other.priceMicros &&
        this.currency == other.currency &&
        this.period == other.period;
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    storeId,
    title,
    description,
    priceMicros,
    currency,
    period,
  ]);

  @override
  String toString() =>
      'Product(id: ${id}, storeId: ${storeId}, title: ${title}, description: ${description}, priceMicros: ${priceMicros}, currency: ${currency}, period: ${period})';

  String get principalKey => id;

  static ZorphyBoundaryResult<Product> fromWire(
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
      return BoundaryErr<Product>(
        targetType: 'Product',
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
          'storeId',
          'title',
          'description',
          'priceMicros',
          'currency',
          'period',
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
    final Object? raw_storeId = rawMap['storeId'];
    final String? _storeId = _boundaryAs<String>(
      raw_storeId,
      storeIdPointer,
      violations,
    );
    final Object? raw_title = rawMap['title'];
    final String? _title = _boundaryAs<String>(
      raw_title,
      titlePointer,
      violations,
    );
    final Object? raw_description = rawMap['description'];
    final String? _description = _boundaryAs<String>(
      raw_description,
      descriptionPointer,
      violations,
    );
    final Object? raw_priceMicros = rawMap['priceMicros'];
    final int? _priceMicros = _boundaryAs<int>(
      raw_priceMicros,
      priceMicrosPointer,
      violations,
    );
    final Object? raw_currency = rawMap['currency'];
    final String? _currency = _boundaryAs<String>(
      raw_currency,
      currencyPointer,
      violations,
    );
    final Object? raw_period = rawMap['period'];
    final String? _period = _boundaryAs<String>(
      raw_period,
      periodPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<Product>(
        targetType: 'Product',
        violations: violations,
      );
    }
    return BoundaryOk<Product>(
      Product.fromTrusted(
        id: _id!,
        storeId: _storeId!,
        title: _title!,
        description: _description!,
        priceMicros: _priceMicros!,
        currency: _currency!,
        period: _period!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding Product',
      );
    }
    final map = <String, Object?>{};
    map['id'] = this.id;
    map['storeId'] = this.storeId;
    map['title'] = this.title;
    map['description'] = this.description;
    map['priceMicros'] = this.priceMicros;
    map['currency'] = this.currency;
    map['period'] = this.period;
    return map;
  }

  static ZorphyBoundaryResult<Product> fromJson(Map<String, dynamic> json) {
    return Product.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [Product].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<Product, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      idPointer => ZorphyLens<Product, Object?>(
        path: idPointer,
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String),
      ),
      storeIdPointer => ZorphyLens<Product, Object?>(
        path: storeIdPointer,
        get: (root) => root.storeId,
        set: (root, value) => root.copyWith(storeId: value as String),
      ),
      titlePointer => ZorphyLens<Product, Object?>(
        path: titlePointer,
        get: (root) => root.title,
        set: (root, value) => root.copyWith(title: value as String),
      ),
      descriptionPointer => ZorphyLens<Product, Object?>(
        path: descriptionPointer,
        get: (root) => root.description,
        set: (root, value) => root.copyWith(description: value as String),
      ),
      priceMicrosPointer => ZorphyLens<Product, Object?>(
        path: priceMicrosPointer,
        get: (root) => root.priceMicros,
        set: (root, value) => root.copyWith(priceMicros: value as int),
      ),
      currencyPointer => ZorphyLens<Product, Object?>(
        path: currencyPointer,
        get: (root) => root.currency,
        set: (root, value) => root.copyWith(currency: value as String),
      ),
      periodPointer => ZorphyLens<Product, Object?>(
        path: periodPointer,
        get: (root) => root.period,
        set: (root, value) => root.copyWith(period: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class ProductCopyWith {
  Product call({
    String? id,
    String? storeId,
    String? title,
    String? description,
    int? priceMicros,
    String? currency,
    String? period,
  });
}

final class _ProductCopyWith implements ProductCopyWith {
  const _ProductCopyWith(this._value);

  final Product _value;

  @override
  Product call({
    Object? id,
    Object? storeId,
    Object? title,
    Object? description,
    Object? priceMicros,
    Object? currency,
    Object? period,
  }) {
    _value;
    return Product.fromTrusted(
      id: id == null ? _value.id : id as String,
      storeId: storeId == null ? _value.storeId : storeId as String,
      title: title == null ? _value.title : title as String,
      description: description == null
          ? _value.description
          : description as String,
      priceMicros: priceMicros == null
          ? _value.priceMicros
          : priceMicros as int,
      currency: currency == null ? _value.currency : currency as String,
      period: period == null ? _value.period : period as String,
    );
  }
}

final class ProductPatch implements ZorphyPatch<Product> {
  ProductPatch({
    PatchValue<String> id = const PatchValue.unchanged(),
    PatchValue<String> storeId = const PatchValue.unchanged(),
    PatchValue<String> title = const PatchValue.unchanged(),
    PatchValue<String> description = const PatchValue.unchanged(),
    PatchValue<int> priceMicros = const PatchValue.unchanged(),
    PatchValue<String> currency = const PatchValue.unchanged(),
    PatchValue<String> period = const PatchValue.unchanged(),
  }) : id = id,
       storeId = storeId,
       title = title,
       description = description,
       priceMicros = priceMicros,
       currency = currency,
       period = period;

  final PatchValue<String> id;

  final PatchValue<String> storeId;

  final PatchValue<String> title;

  final PatchValue<String> description;

  final PatchValue<int> priceMicros;

  final PatchValue<String> currency;

  final PatchValue<String> period;

  ProductPatch withId(String value) {
    return ProductPatch(
      id: PatchValue.set(value),
      storeId: this.storeId,
      title: this.title,
      description: this.description,
      priceMicros: this.priceMicros,
      currency: this.currency,
      period: this.period,
    );
  }

  ProductPatch withStoreId(String value) {
    return ProductPatch(
      id: this.id,
      storeId: PatchValue.set(value),
      title: this.title,
      description: this.description,
      priceMicros: this.priceMicros,
      currency: this.currency,
      period: this.period,
    );
  }

  ProductPatch withTitle(String value) {
    return ProductPatch(
      id: this.id,
      storeId: this.storeId,
      title: PatchValue.set(value),
      description: this.description,
      priceMicros: this.priceMicros,
      currency: this.currency,
      period: this.period,
    );
  }

  ProductPatch withDescription(String value) {
    return ProductPatch(
      id: this.id,
      storeId: this.storeId,
      title: this.title,
      description: PatchValue.set(value),
      priceMicros: this.priceMicros,
      currency: this.currency,
      period: this.period,
    );
  }

  ProductPatch withPriceMicros(int value) {
    return ProductPatch(
      id: this.id,
      storeId: this.storeId,
      title: this.title,
      description: this.description,
      priceMicros: PatchValue.set(value),
      currency: this.currency,
      period: this.period,
    );
  }

  ProductPatch withCurrency(String value) {
    return ProductPatch(
      id: this.id,
      storeId: this.storeId,
      title: this.title,
      description: this.description,
      priceMicros: this.priceMicros,
      currency: PatchValue.set(value),
      period: this.period,
    );
  }

  ProductPatch withPeriod(String value) {
    return ProductPatch(
      id: this.id,
      storeId: this.storeId,
      title: this.title,
      description: this.description,
      priceMicros: this.priceMicros,
      currency: this.currency,
      period: PatchValue.set(value),
    );
  }

  @override
  bool get isEmpty {
    return id.isUnchanged &&
        storeId.isUnchanged &&
        title.isUnchanged &&
        description.isUnchanged &&
        priceMicros.isUnchanged &&
        currency.isUnchanged &&
        period.isUnchanged;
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
        pointer.isEmpty ? Product.idPointer : '${Product.idPointer}$pointer',
      );
    }
    for (final pointer in this.storeId.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Product.storeIdPointer
            : '${Product.storeIdPointer}$pointer',
      );
    }
    for (final pointer in this.title.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Product.titlePointer
            : '${Product.titlePointer}$pointer',
      );
    }
    for (final pointer in this.description.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Product.descriptionPointer
            : '${Product.descriptionPointer}$pointer',
      );
    }
    for (final pointer in this.priceMicros.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Product.priceMicrosPointer
            : '${Product.priceMicrosPointer}$pointer',
      );
    }
    for (final pointer in this.currency.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Product.currencyPointer
            : '${Product.currencyPointer}$pointer',
      );
    }
    for (final pointer in this.period.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Product.periodPointer
            : '${Product.periodPointer}$pointer',
      );
    }
    return paths;
  }

  @override
  Product apply(covariant Product target) {
    if (isEmpty) return target;
    return target.copyWith(
      id: this.id.isUnchanged ? target.id : this.id.valueOrNull,
      storeId: this.storeId.isUnchanged
          ? target.storeId
          : this.storeId.valueOrNull,
      title: this.title.isUnchanged ? target.title : this.title.valueOrNull,
      description: this.description.isUnchanged
          ? target.description
          : this.description.valueOrNull,
      priceMicros: this.priceMicros.isUnchanged
          ? target.priceMicros
          : this.priceMicros.valueOrNull,
      currency: this.currency.isUnchanged
          ? target.currency
          : this.currency.valueOrNull,
      period: this.period.isUnchanged ? target.period : this.period.valueOrNull,
    );
  }

  @override
  ProductPatch compose(ZorphyPatch<Product> next) {
    if (next.isEmpty) return this;
    if (next is! ProductPatch) {
      throw ArgumentError.value(
        next,
        'next',
        'ProductPatch cannot compose ${next.runtimeType}',
      );
    }
    if (isEmpty) return next;
    return ProductPatch(
      id: next.id.isUnchanged ? this.id : next.id,
      storeId: next.storeId.isUnchanged ? this.storeId : next.storeId,
      title: next.title.isUnchanged ? this.title : next.title,
      description: next.description.isUnchanged
          ? this.description
          : next.description,
      priceMicros: next.priceMicros.isUnchanged
          ? this.priceMicros
          : next.priceMicros,
      currency: next.currency.isUnchanged ? this.currency : next.currency,
      period: next.period.isUnchanged ? this.period : next.period,
    );
  }

  @override
  ProductPatch invert(Product before) {
    return ProductPatch(
      id: this.id.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.id),
      storeId: this.storeId.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.storeId),
      title: this.title.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.title),
      description: this.description.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.description),
      priceMicros: this.priceMicros.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.priceMicros),
      currency: this.currency.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.currency),
      period: this.period.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.period),
    );
  }

  @override
  Map<String, Object?> toWire() {
    final wire = <String, Object?>{};
    if (this.id.isSet) wire['id'] = this.id.valueOrNull;
    if (this.storeId.isSet) wire['storeId'] = this.storeId.valueOrNull;
    if (this.title.isSet) wire['title'] = this.title.valueOrNull;
    if (this.description.isSet)
      wire['description'] = this.description.valueOrNull;
    if (this.priceMicros.isSet)
      wire['priceMicros'] = this.priceMicros.valueOrNull;
    if (this.currency.isSet) wire['currency'] = this.currency.valueOrNull;
    if (this.period.isSet) wire['period'] = this.period.valueOrNull;
    return wire;
  }

  Map<String, Object?> toEnvelope({Object? principalKey}) {
    return <String, Object?>{
      'entityType': 'Product',
      'patchKind': 'Product',
      'principalKey': principalKey,
      'ops': toWire(),
    };
  }

  static ProductPatch diff(Product previous, Product next) {
    if (identical(previous, next)) return ProductPatch();
    final patch_id = previous.id != next.id
        ? PatchValue<String>.set(next.id)
        : const PatchValue<String>.unchanged();
    final patch_storeId = previous.storeId != next.storeId
        ? PatchValue<String>.set(next.storeId)
        : const PatchValue<String>.unchanged();
    final patch_title = previous.title != next.title
        ? PatchValue<String>.set(next.title)
        : const PatchValue<String>.unchanged();
    final patch_description = previous.description != next.description
        ? PatchValue<String>.set(next.description)
        : const PatchValue<String>.unchanged();
    final patch_priceMicros = previous.priceMicros != next.priceMicros
        ? PatchValue<int>.set(next.priceMicros)
        : const PatchValue<int>.unchanged();
    final patch_currency = previous.currency != next.currency
        ? PatchValue<String>.set(next.currency)
        : const PatchValue<String>.unchanged();
    final patch_period = previous.period != next.period
        ? PatchValue<String>.set(next.period)
        : const PatchValue<String>.unchanged();
    return ProductPatch(
      id: patch_id,
      storeId: patch_storeId,
      title: patch_title,
      description: patch_description,
      priceMicros: patch_priceMicros,
      currency: patch_currency,
      period: patch_period,
    );
  }

  static ZorphyBoundaryResult<ProductPatch> fromWire(Map<String, Object?> raw) {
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
    PatchValue<String>? storeIdValue;
    if (ops != null && ops.containsKey('storeId')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['storeId'],
        '$prefix/storeId',
        violations,
      );
      storeIdValue = (() {
        final storeIdDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/storeId',
          violations,
        );
        return storeIdDecoded == null
            ? null
            : PatchValue<String>.set(storeIdDecoded);
      })();
    }
    PatchValue<String>? titleValue;
    if (ops != null && ops.containsKey('title')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['title'],
        '$prefix/title',
        violations,
      );
      titleValue = (() {
        final titleDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/title',
          violations,
        );
        return titleDecoded == null
            ? null
            : PatchValue<String>.set(titleDecoded);
      })();
    }
    PatchValue<String>? descriptionValue;
    if (ops != null && ops.containsKey('description')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['description'],
        '$prefix/description',
        violations,
      );
      descriptionValue = (() {
        final descriptionDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/description',
          violations,
        );
        return descriptionDecoded == null
            ? null
            : PatchValue<String>.set(descriptionDecoded);
      })();
    }
    PatchValue<int>? priceMicrosValue;
    if (ops != null && ops.containsKey('priceMicros')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['priceMicros'],
        '$prefix/priceMicros',
        violations,
      );
      priceMicrosValue = (() {
        final priceMicrosDecoded = ZorphyPatchWire.as<int>(
          rawValue,
          '$prefix/priceMicros',
          violations,
        );
        return priceMicrosDecoded == null
            ? null
            : PatchValue<int>.set(priceMicrosDecoded);
      })();
    }
    PatchValue<String>? currencyValue;
    if (ops != null && ops.containsKey('currency')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['currency'],
        '$prefix/currency',
        violations,
      );
      currencyValue = (() {
        final currencyDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/currency',
          violations,
        );
        return currencyDecoded == null
            ? null
            : PatchValue<String>.set(currencyDecoded);
      })();
    }
    PatchValue<String>? periodValue;
    if (ops != null && ops.containsKey('period')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['period'],
        '$prefix/period',
        violations,
      );
      periodValue = (() {
        final periodDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/period',
          violations,
        );
        return periodDecoded == null
            ? null
            : PatchValue<String>.set(periodDecoded);
      })();
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<ProductPatch>(
        targetType: 'ProductPatch',
        violations: violations,
      );
    }
    return BoundaryOk<ProductPatch>(
      ProductPatch(
        id: idValue ?? const PatchValue<String>.unchanged(),
        storeId: storeIdValue ?? const PatchValue<String>.unchanged(),
        title: titleValue ?? const PatchValue<String>.unchanged(),
        description: descriptionValue ?? const PatchValue<String>.unchanged(),
        priceMicros: priceMicrosValue ?? const PatchValue<int>.unchanged(),
        currency: currencyValue ?? const PatchValue<String>.unchanged(),
        period: periodValue ?? const PatchValue<String>.unchanged(),
      ),
    );
  }
}

class ProductMockData {
  ProductMockData._();

  static Product single({int seed = 0, int depth = 0}) {
    return Product.fromTrusted(
      id: 'id-${seed}',
      storeId: 'storeid-${seed}',
      title: 'title-${seed}',
      description: 'description-${seed}',
      priceMicros: seed % 97 + 32,
      currency: 'currency-${seed}',
      period: 'period-${seed}',
    );
  }

  static Product? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<Product> list({int count = 10}) {
    return List<Product>.generate(count, (index) => single(seed: index));
  }

  static ProductPatch samplePatch() {
    var patch = ProductPatch();
    patch = patch.withId('id-${0}');
    patch = patch.withStoreId('storeid-${0}');
    patch = patch.withTitle('title-${0}');
    patch = patch.withDescription('description-${0}');
    patch = patch.withPriceMicros(0 % 97 + 32);
    patch = patch.withCurrency('currency-${0}');
    patch = patch.withPeriod('period-${0}');
    return patch;
  }
}

class ProductWireFixtures {
  ProductWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return ProductMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('id'));
    maps.add(Map<String, Object?>.of(base)..['id'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('storeId'));
    maps.add(Map<String, Object?>.of(base)..['storeId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('title'));
    maps.add(Map<String, Object?>.of(base)..['title'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('description'));
    maps.add(Map<String, Object?>.of(base)..['description'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('priceMicros'));
    maps.add(Map<String, Object?>.of(base)..['priceMicros'] = 'not-an-int');
    maps.add(Map<String, Object?>.of(base)..remove('currency'));
    maps.add(Map<String, Object?>.of(base)..['currency'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('period'));
    maps.add(Map<String, Object?>.of(base)..['period'] = 12345);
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

/// Typed lenses over [Product] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `Product.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ProductLenses {
  const ProductLenses();

  ZorphyLens<Product, String> get id => const ZorphyLens<Product, String>(
    path: Product.idPointer,
    get: _getId,
    set: _setId,
  );

  static String _getId(Product root) => root.id;

  static Product _setId(Product root, String value) => root.copyWith(id: value);

  ZorphyLens<Product, String> get storeId => const ZorphyLens<Product, String>(
    path: Product.storeIdPointer,
    get: _getStoreId,
    set: _setStoreId,
  );

  static String _getStoreId(Product root) => root.storeId;

  static Product _setStoreId(Product root, String value) =>
      root.copyWith(storeId: value);

  ZorphyLens<Product, String> get title => const ZorphyLens<Product, String>(
    path: Product.titlePointer,
    get: _getTitle,
    set: _setTitle,
  );

  static String _getTitle(Product root) => root.title;

  static Product _setTitle(Product root, String value) =>
      root.copyWith(title: value);

  ZorphyLens<Product, String> get description =>
      const ZorphyLens<Product, String>(
        path: Product.descriptionPointer,
        get: _getDescription,
        set: _setDescription,
      );

  static String _getDescription(Product root) => root.description;

  static Product _setDescription(Product root, String value) =>
      root.copyWith(description: value);

  ZorphyLens<Product, int> get priceMicros => const ZorphyLens<Product, int>(
    path: Product.priceMicrosPointer,
    get: _getPriceMicros,
    set: _setPriceMicros,
  );

  static int _getPriceMicros(Product root) => root.priceMicros;

  static Product _setPriceMicros(Product root, int value) =>
      root.copyWith(priceMicros: value);

  ZorphyLens<Product, String> get currency => const ZorphyLens<Product, String>(
    path: Product.currencyPointer,
    get: _getCurrency,
    set: _setCurrency,
  );

  static String _getCurrency(Product root) => root.currency;

  static Product _setCurrency(Product root, String value) =>
      root.copyWith(currency: value);

  ZorphyLens<Product, String> get period => const ZorphyLens<Product, String>(
    path: Product.periodPointer,
    get: _getPeriod,
    set: _setPeriod,
  );

  static String _getPeriod(Product root) => root.period;

  static Product _setPeriod(Product root, String value) =>
      root.copyWith(period: value);
}

/// Typed field descriptors over [Product] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ProductFields.all`.
abstract final class ProductFields {
  static const ZorphyField<Product, String> id = ZorphyField<Product, String>(
    name: 'id',
    jsonKey: 'id',
    pointer: Product.idPointer,
    get: _getId,
    set: _setId,
  );

  static const ZorphyField<Product, String> storeId =
      ZorphyField<Product, String>(
        name: 'storeId',
        jsonKey: 'storeId',
        pointer: Product.storeIdPointer,
        get: _getStoreId,
        set: _setStoreId,
      );

  static const ZorphyField<Product, String> title =
      ZorphyField<Product, String>(
        name: 'title',
        jsonKey: 'title',
        pointer: Product.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static const ZorphyField<Product, String> description =
      ZorphyField<Product, String>(
        name: 'description',
        jsonKey: 'description',
        pointer: Product.descriptionPointer,
        get: _getDescription,
        set: _setDescription,
      );

  static const ZorphyField<Product, int> priceMicros =
      ZorphyField<Product, int>(
        name: 'priceMicros',
        jsonKey: 'priceMicros',
        pointer: Product.priceMicrosPointer,
        get: _getPriceMicros,
        set: _setPriceMicros,
      );

  static const ZorphyField<Product, String> currency =
      ZorphyField<Product, String>(
        name: 'currency',
        jsonKey: 'currency',
        pointer: Product.currencyPointer,
        get: _getCurrency,
        set: _setCurrency,
      );

  static const ZorphyField<Product, String> period =
      ZorphyField<Product, String>(
        name: 'period',
        jsonKey: 'period',
        pointer: Product.periodPointer,
        get: _getPeriod,
        set: _setPeriod,
      );

  static final List<ZorphyField<Product, Object?>> all = List.unmodifiable([
    id.asObject,
    storeId.asObject,
    title.asObject,
    description.asObject,
    priceMicros.asObject,
    currency.asObject,
    period.asObject,
  ]);

  static String _getId(Product root) => root.id;

  static Product _setId(Product root, String value) => root.copyWith(id: value);

  static String _getStoreId(Product root) => root.storeId;

  static Product _setStoreId(Product root, String value) =>
      root.copyWith(storeId: value);

  static String _getTitle(Product root) => root.title;

  static Product _setTitle(Product root, String value) =>
      root.copyWith(title: value);

  static String _getDescription(Product root) => root.description;

  static Product _setDescription(Product root, String value) =>
      root.copyWith(description: value);

  static int _getPriceMicros(Product root) => root.priceMicros;

  static Product _setPriceMicros(Product root, int value) =>
      root.copyWith(priceMicros: value);

  static String _getCurrency(Product root) => root.currency;

  static Product _setCurrency(Product root, String value) =>
      root.copyWith(currency: value);

  static String _getPeriod(Product root) => root.period;

  static Product _setPeriod(Product root, String value) =>
      root.copyWith(period: value);
}

/// The reflection-free descriptor for [Product] (issue #251).
final class _ProductDescriptor
    implements
        ZorphySingleKeyDescriptor<Product>,
        ZorphyPatchWireDecodable<Product>,
        ZorphyKeyMapDigestible<Product>,
        ZorphySingleKeyDigestible<Product> {
  const _ProductDescriptor._();

  String get typeName {
    return 'Product';
  }

  int get schemaVersion {
    return 1;
  }

  Map<String, Object?> Function(Map<String, Object?> raw, int fromVersion)?
  get migrateWire {
    return null;
  }

  List<Field<Product, Object?>> get principalKeyFields {
    return [
      Field<Product, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
    ];
  }

  Field<Product, Object?> get principalKeyField {
    return principalKeyFields.single;
  }

  Map<String, Object?> encodeKey(Product entity) {
    return <String, Object?>{'id': entity.id};
  }

  ZorphyBoundaryResult<void> validateKey(Product entity) {
    final violations = <FieldViolation>[];
    if (violations.isEmpty) return const BoundaryOk<void>(null);
    return BoundaryErr<void>(
      targetType: 'Product',
      violations: List<FieldViolation>.unmodifiable(violations),
    );
  }

  String keyDigest(Product entity) {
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

  Object? keyComponent(Product entity, String field) {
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
          path: Product.idPointer,
          expected: 'String',
          actual: c0 == null ? 'null' : c0.runtimeType.toString(),
          code: c0 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr(
        targetType: 'Product',
        violations: List<FieldViolation>.unmodifiable(violations),
      );
    }
    return BoundaryOk(c0 as String);
  }

  List<Field<Product, Object?>> get fields {
    return [
      Field<Product, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
      Field<Product, Object?>(
        'storeId',
        (entity) => entity.storeId,
        (entity, value) => entity.copyWith(storeId: value as String),
      ),
      Field<Product, Object?>(
        'title',
        (entity) => entity.title,
        (entity, value) => entity.copyWith(title: value as String),
      ),
      Field<Product, Object?>(
        'description',
        (entity) => entity.description,
        (entity, value) => entity.copyWith(description: value as String),
      ),
      Field<Product, Object?>(
        'priceMicros',
        (entity) => entity.priceMicros,
        (entity, value) => entity.copyWith(priceMicros: value as int),
      ),
      Field<Product, Object?>(
        'currency',
        (entity) => entity.currency,
        (entity, value) => entity.copyWith(currency: value as String),
      ),
      Field<Product, Object?>(
        'period',
        (entity) => entity.period,
        (entity, value) => entity.copyWith(period: value as String),
      ),
    ];
  }

  List<ZorphyIndex<Product>> get indexes {
    return const <ZorphyIndex<Product>>[];
  }

  ZorphyPatch<Product> diff(Product previous, Product next) {
    return ProductPatch.diff(previous, next);
  }

  Product applyPatch(Product entity, ZorphyPatch<Product> patch) {
    return patch.apply(entity);
  }

  Map<String, Object?> toWire(Product entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<Product> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return Product.fromWire(raw, mode: mode);
  }

  ZorphyBoundaryResult<ZorphyPatch<Product>> patchFromWire(
    Map<String, Object?> raw,
  ) {
    return ProductPatch.fromWire(raw)
        .fold<ZorphyBoundaryResult<ZorphyPatch<Product>>>(
          (value) => BoundaryOk<ZorphyPatch<Product>>(value),
          (error) => BoundaryErr<ZorphyPatch<Product>>(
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

  Object principalKeyOf(Product entity) {
    return entity.id;
  }

  Field<Product, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }

  Set<String> conflictingPaths(ZorphyPatch<Product> a, ZorphyPatch<Product> b) {
    final mine = a.toWire().keys.toSet();
    final theirs = b.toWire().keys.toSet();
    return <String>{for (final key in mine.intersection(theirs)) '/$key'};
  }

  ZorphyPatch<Product> composePatches(
    ZorphyPatch<Product> base,
    ZorphyPatch<Product> next,
  ) {
    return base.compose(next);
  }
}
