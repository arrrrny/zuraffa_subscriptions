// Self-verifying headless test covering REQ-01..REQ-06 from EXAMPLE_PLAN.md
// (all 14 primary symbols + Zorphy companion checks) completely offline.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_subscriptions/zuraffa_subscriptions.dart';

final class _DelegatingStorePort extends SubscriptionStorePort {
  _DelegatingStorePort(this._inner);
  final SubscriptionStorePort _inner;
  int fetchCalls = 0;

  @override
  Future<Result<List<Product>, AppFailure>> fetchProducts(
    List<String> productIds,
    ZfaContext context,
  ) {
    fetchCalls += 1;
    return _inner.fetchProducts(productIds, context);
  }

  @override
  Future<Result<StorePurchase, AppFailure>> purchase(
    PurchaseRequest request,
    ZfaContext context,
  ) => _inner.purchase(request, context);

  @override
  Future<Result<List<StorePurchase>, AppFailure>> restore(ZfaContext context) =>
      _inner.restore(context);

  @override
  Future<Result<void, AppFailure>> finishPurchase(
    String transactionId,
    ZfaContext context,
  ) => _inner.finishPurchase(transactionId, context);
}

void main() {
  final ctx = ZfaContext.root();

  Product makeProProduct() => Product.fromTrusted(
    id: 'pro-monthly',
    storeId: 'pro.monthly',
    title: 'Pro Monthly',
    description: 'Everything, billed monthly.',
    priceMicros: 4990000,
    currency: 'USD',
    period: '1 month',
  );

  test(
    'REQ-01: catalog loading, Product archetype & store port seam',
    () async {
      final product = makeProProduct();
      final inner = InMemorySubscriptionStore(products: [product]);
      final port = _DelegatingStorePort(inner);

      final loaded = await port.fetchProducts([
        'pro.monthly',
        'missing.product',
      ], ctx);
      expect(loaded.isOk, isTrue);
      expect(port.fetchCalls, 1);
      final items = loaded.valueOrNull!;
      expect(items.length, 1);
      expect(items.single.storeId, 'pro.monthly');
      expect(items.single.priceMicros, 4990000);
      expect(items.single.currency, 'USD');
      expect(items.single.period, '1 month');

      // Empty query probe.
      final empty = await port.fetchProducts(const [], ctx);
      expect(empty.isOk, isTrue);
      expect(empty.valueOrNull, isEmpty);

      // Zorphy companion surface: wire round-trip, copyWith, Patch, MockData, Lenses.
      final decoded = Product.fromJson(product.toJson());
      expect(decoded.valueOrNull, equals(product));
      final copied = product.copyWith(title: 'Pro Monthly v2');
      expect(copied.title, 'Pro Monthly v2');
      final patched = ProductPatch().withTitle('Pro Patched').apply(product);
      expect(patched.title, 'Pro Patched');
      expect(ProductMockData.single().id, isNotEmpty);
      expect(const ProductLenses().id.get(product), 'pro-monthly');

      // ignore: avoid_print
      print(
        '[PASS] REQ-01: catalog loading, Product archetype & store port seam',
      );
    },
  );

  test(
    'REQ-02: purchase lifecycle, Purchase archetype & PurchaseState',
    () async {
      final store = InMemorySubscriptionStore(products: [makeProProduct()]);
      const request = PurchaseRequest(
        productId: 'pro.monthly',
        appAccountUserId: 'user-a',
      );
      final bought = await store.purchase(request, ctx);
      expect(bought.isOk, isTrue);
      final StorePurchase sp = bought.valueOrNull!;
      expect(sp.transactionId, isNotEmpty);

      // Exhaustive switch over every PurchaseState value.
      for (final state in PurchaseState.values) {
        final label = switch (state) {
          PurchaseState.purchased => 'purchased',
          PurchaseState.restored => 'restored',
          PurchaseState.cancelled => 'cancelled',
          PurchaseState.expired => 'expired',
          PurchaseState.pending => 'pending',
          PurchaseState.failed => 'failed',
          PurchaseState.revoked => 'revoked',
        };
        expect(label, isNotEmpty);
      }

      // Finish twice should be idempotent.
      final f1 = await store.finishPurchase(sp.transactionId, ctx);
      final f2 = await store.finishPurchase(sp.transactionId, ctx);
      expect(f1.isOk, isTrue);
      expect(f2.isOk, isTrue);

      // Purchase Zorphy archetype + companions + nullable clear check.
      final purchase = Purchase.fromTrusted(
        id: sp.transactionId,
        productId: request.productId,
        state: sp.state,
        purchasedAt: sp.purchasedAt,
        expiresAt: 1900000000000,
        userId: 'user-a',
      );
      expect(
        Purchase.fromJson(purchase.toJson()).valueOrNull,
        equals(purchase),
      );
      final cleared = purchase.copyWith(expiresAt: null);
      expect(cleared.expiresAt, isNull);
      final patched = PurchasePatch().withUserId('user-b').apply(purchase);
      expect(patched.userId, 'user-b');
      expect(PurchaseMockData.single().id, isNotEmpty);
      expect(const PurchaseLenses().productId.get(purchase), 'pro.monthly');

      // ignore: avoid_print
      print(
        '[PASS] REQ-02: purchase lifecycle, Purchase archetype & PurchaseState',
      );
    },
  );

  test('REQ-03: Entitlement derivation, EntitlementState & EntitlementSnapshotActive', () {
    for (final state in EntitlementState.values) {
      final label = switch (state) {
        EntitlementState.active => 'active',
        EntitlementState.expired => 'expired',
        EntitlementState.revoked => 'revoked',
        EntitlementState.gracePeriod => 'gracePeriod',
        EntitlementState.pending => 'pending',
        EntitlementState.billingRetry => 'billingRetry',
      };
      expect(label, isNotEmpty);
    }

    final activeEnt = Entitlement.fromTrusted(
      id: 'ent-active',
      userId: 'user-a',
      productId: 'pro.monthly',
      state: EntitlementState.active,
      grantedAt: 1000,
      expiresAt: 5000,
    );
    final graceEnt = activeEnt.copyWith(
      id: 'ent-grace',
      productId: 'pro.yearly',
      state: EntitlementState.gracePeriod,
    );
    final expiredEnt = activeEnt.copyWith(
      id: 'ent-exp',
      productId: 'addon.exp',
      state: EntitlementState.expired,
    );
    final revokedEnt = activeEnt.copyWith(
      id: 'ent-rev',
      productId: 'addon.rev',
      state: EntitlementState.revoked,
    );

    final snapshot = EntitlementSnapshot.fromTrusted(
      id: 'snap-1',
      userId: 'user-a',
      entitlements: [activeEnt, graceEnt, expiredEnt, revokedEnt],
      generatedAt: 2000,
    );
    expect(snapshot.activeProductIds, equals({'pro.monthly', 'pro.yearly'}));
    expect(
      EntitlementSnapshot.fromJson(snapshot.toJson()).valueOrNull,
      equals(snapshot),
    );
    expect(
      Entitlement.fromJson(activeEnt.toJson()).valueOrNull,
      equals(activeEnt),
    );
    final patchedEnt = EntitlementPatch()
        .withState(EntitlementState.revoked)
        .apply(activeEnt);
    expect(patchedEnt.state, EntitlementState.revoked);
    expect(EntitlementMockData.single().id, isNotEmpty);
    expect(EntitlementSnapshotMockData.single().id, isNotEmpty);
    expect(const EntitlementLenses().productId.get(activeEnt), 'pro.monthly');
    expect(const EntitlementSnapshotLenses().userId.get(snapshot), 'user-a');

    // ignore: avoid_print
    print(
      '[PASS] REQ-03: Entitlement derivation, EntitlementState & EntitlementSnapshotActive',
    );
  });

  test(
    'REQ-04: SubscriptionService end-to-end flow & user isolation',
    () async {
      var clock = 10000;
      final store = InMemorySubscriptionStore(products: [makeProProduct()]);
      final service = SubscriptionService(store: store, now: () => clock);

      // Empty restore probe.
      final emptyRestore = await service.restoreFor('ghost-user', ctx);
      expect(emptyRestore.isOk, isTrue);
      expect(emptyRestore.valueOrNull, isEmpty);

      final catalog = await service.products([
        'pro.monthly',
        'missing.id',
      ], ctx);
      expect(catalog.valueOrNull?.length, 1);

      final bought = await service.purchase(
        const PurchaseRequest(
          productId: 'pro.monthly',
          appAccountUserId: 'user-a',
        ),
        ctx,
      );
      expect(bought.isOk, isTrue);
      final sp = bought.valueOrNull!;
      final finished = await service.finishPurchase(sp, ctx);
      expect(finished.isOk, isTrue);

      expect(
        (await service.hasEntitlement(
          'user-a',
          'pro.monthly',
          context: ctx,
        )).valueOrNull,
        isTrue,
      );
      expect(
        (await service.hasEntitlement(
          'user-b',
          'pro.monthly',
          context: ctx,
        )).valueOrNull,
        isFalse,
      );
      final snapA = (await service.snapshotFor(
        'user-a',
        context: ctx,
      )).valueOrNull!;
      expect(snapA.activeProductIds, contains('pro.monthly'));

      // Boundary check past expiry.
      if (sp.expiresAt != null) {
        clock = sp.expiresAt! + const Duration(days: 30).inMilliseconds;
        expect(
          (await service.hasEntitlement(
            'user-a',
            'pro.monthly',
            context: ctx,
          )).valueOrNull,
          isFalse,
        );
      }

      // ignore: avoid_print
      print(
        '[PASS] REQ-04: SubscriptionService end-to-end flow & user isolation',
      );
    },
  );

  test(
    'REQ-05: SubscriptionsModule lifecycle & custom port injection',
    () async {
      final store = _DelegatingStorePort(
        InMemorySubscriptionStore(products: [makeProProduct()]),
      );
      final module = SubscriptionsModule(store: store, now: () => 12345);
      expect(module.id, 'zuraffa_subscriptions');
      expect(module.isStarted, isFalse);
      expect(() => module.service, throwsStateError);
      expect(identical(module.store, store), isTrue);

      final startRes = await module.start(ctx);
      expect(startRes.isOk, isTrue);
      expect(module.isStarted, isTrue);
      final fetched = await module.service.products(['pro.monthly'], ctx);
      expect(fetched.isOk, isTrue);
      expect(store.fetchCalls, 1);

      await module.stop();
      await module.stop(); // idempotent
      expect(module.isStarted, isFalse);

      // Restart cleanly.
      expect((await module.start(ctx)).isOk, isTrue);
      expect(module.isStarted, isTrue);
      await module.stop();

      // ignore: avoid_print
      print(
        '[PASS] REQ-05: SubscriptionsModule lifecycle & custom port injection',
      );
    },
  );

  test(
    'REQ-06: typed SubscriptionException mapping & setNextError clearing',
    () async {
      final store = InMemorySubscriptionStore(products: [makeProProduct()]);
      final ex = SubscriptionException.storeUnavailable('offline test');
      expect(ex.code, 'store_unavailable');
      expect(ex.toString(), contains('store_unavailable'));
      expect(ex.toAppFailure(), isA<NetworkFailure>());
      expect(
        SubscriptionException.cancelled().toAppFailure(),
        isA<CancelledFailure>(),
      );
      expect(
        SubscriptionException.productUnavailable('x').toAppFailure(),
        isA<NotFoundFailure>(),
      );
      expect(
        SubscriptionException.pending().toAppFailure(),
        isA<UnexpectedFailure>(),
      );

      store.setNextError(ex);
      const req = PurchaseRequest(
        productId: 'pro.monthly',
        appAccountUserId: 'user-a',
      );
      final failRes = await store.purchase(req, ctx);
      expect(failRes.isErr, isTrue);
      // Retry succeeds because setNextError clears after one purchase call.
      final okRes = await store.purchase(req, ctx);
      expect(okRes.isOk, isTrue);

      // ignore: avoid_print
      print(
        '[PASS] REQ-06: typed SubscriptionException mapping & setNextError clearing',
      );
      // ignore: avoid_print
      print('ALL CHECKS PASSED');
    },
  );
}
