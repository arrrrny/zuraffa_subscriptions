import 'package:test/test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_subscriptions/zuraffa_subscriptions.dart';

/// Spec `001-entitlements` — purchase→entitlement mapping, restore,
/// state derivation (active/grace/expired), snapshots, store errors.
void main() {
  final context = ZfaContext.root();

  Product product(String id) => Product.fromTrusted(
    id: id,
    storeId: id,
    title: 'Pro $id',
    description: 'desc',
    priceMicros: 4990000,
    currency: 'USD',
    period: 'P1M',
  );

  InMemorySubscriptionStore storeWithCatalog() => InMemorySubscriptionStore(
    products: [product('pro.monthly'), product('boost.one')],
  );

  group('products', () {
    test('fetches the catalog; unknown ids are absent', () async {
      final subs = SubscriptionService(store: storeWithCatalog());

      final products = (await subs.products([
        'pro.monthly',
        'nope',
      ], context)).valueOrNull;
      expect(products!.map((p) => p.storeId), ['pro.monthly']);
    });
  });

  group('purchase → entitlement', () {
    test('a purchased transaction grants an active entitlement', () async {
      final store = storeWithCatalog();
      final subs = SubscriptionService(store: store);
      const userId = 'u-1';

      final purchase = (await subs.purchase(
        PurchaseRequest(productId: 'pro.monthly', appAccountUserId: userId),
        context,
      )).valueOrNull;

      expect(purchase!.state, PurchaseState.purchased);
      // The purchase is attributed to the request's app account
      // (spec 001-subscription-port FR-002).
      final entitlements = (await subs.entitlementsFor(
        userId,
        context: context,
      )).valueOrNull;
      expect(entitlements, hasLength(1));
      expect(entitlements!.first.state, EntitlementState.active);
      expect(entitlements.first.productId, 'pro.monthly');
    });

    test('finishPurchase acknowledges exactly once', () async {
      final store = storeWithCatalog();
      final subs = SubscriptionService(store: store);
      final purchase = (await subs.purchase(
        PurchaseRequest(productId: 'pro.monthly'),
        context,
      )).valueOrNull!;

      await subs.finishPurchase(purchase, context);
      await subs.finishPurchase(purchase, context);
      expect(store.finished, [
        purchase.transactionId,
      ], reason: 'finishing is idempotent');
    });

    test('an unavailable product is a typed error', () async {
      final subs = SubscriptionService(store: storeWithCatalog());

      final result = await subs.purchase(
        PurchaseRequest(productId: 'ghost.product'),
        context,
      );
      expect(
        result.errorOrNull,
        isA<NotFoundFailure>().having(
          (e) => e.code,
          'code',
          'product_unavailable',
        ),
      );
    });

    test('a user cancellation is a typed error with no entitlement', () async {
      final store = storeWithCatalog()
        ..setNextError(SubscriptionException.cancelled());
      final subs = SubscriptionService(store: store);

      final result = await subs.purchase(
        PurchaseRequest(productId: 'pro.monthly'),
        context,
      );
      expect(
        result.errorOrNull,
        isA<CancelledFailure>().having((e) => e.code, 'code', 'cancelled'),
      );
      expect(
        (await subs.entitlementsFor('anyone', context: context)).valueOrNull,
        isEmpty,
      );
    });
  });

  group('restore', () {
    test('restores prior purchases into entitlements for the user', () async {
      final store = storeWithCatalog()
        ..addOwned(
          const StorePurchase(
            transactionId: 'txn-old',
            productId: 'pro.monthly',
            state: PurchaseState.restored,
            purchasedAt: 1000,
            expiresAt: 9_000_000_000_000,
          ),
        );
      final subs = SubscriptionService(store: store, now: () => 1_000);

      final restored = (await subs.restoreFor(
        'u-restore',
        context,
      )).valueOrNull;

      expect(restored, hasLength(1));
      final entitlements = (await subs.entitlementsFor(
        'u-restore',
        context: context,
      )).valueOrNull;
      expect(entitlements!.first.productId, 'pro.monthly');
      expect(entitlements.first.state, EntitlementState.active);
    });
  });

  group('state derivation against the clock', () {
    test('before expiry: active', () async {
      final store = storeWithCatalog();
      final subs = SubscriptionService(store: store, now: () => 5_000);

      // Seed directly through a purchase with the scripted outcome.
      store.setNextPurchase(
        const StorePurchase(
          transactionId: 'txn-1',
          productId: 'pro.monthly',
          state: PurchaseState.purchased,
          purchasedAt: 0,
          expiresAt: 10_000,
        ),
      );
      await subs.purchase(PurchaseRequest(productId: 'pro.monthly'), context);

      final entitlements = (await subs.entitlementsFor(
        'txn-1',
        context: context,
      )).valueOrNull;
      expect(entitlements!.first.state, EntitlementState.active);
    });

    test('after expiry but within grace: gracePeriod', () async {
      final store = storeWithCatalog();
      final subs = SubscriptionService(store: store, now: () => 12_000);

      store.setNextPurchase(
        const StorePurchase(
          transactionId: 'txn-2',
          productId: 'pro.monthly',
          state: PurchaseState.purchased,
          purchasedAt: 0,
          expiresAt: 10_000,
        ),
      );
      await subs.purchase(PurchaseRequest(productId: 'pro.monthly'), context);

      // 2s past expiry < default 3-day grace.
      final entitlements = (await subs.entitlementsFor(
        'txn-2',
        context: context,
      )).valueOrNull;
      expect(entitlements!.first.state, EntitlementState.gracePeriod);
    });

    test('pending is preserved verbatim, never clock-derived', () async {
      final store = storeWithCatalog();
      final subs = SubscriptionService(store: store, now: () => 5_000);

      // A pending store outcome (Ask to Buy, SCA retry) can still carry
      // the subscription's future expiry; it must stay pending and not
      // gate until the store resolves it.
      store.setNextPurchase(
        const StorePurchase(
          transactionId: 'txn-pending-future',
          productId: 'pro.monthly',
          state: PurchaseState.pending,
          purchasedAt: 0,
          expiresAt: 10_000,
        ),
      );
      await subs.purchase(PurchaseRequest(productId: 'pro.monthly'), context);

      final entitlements = (await subs.entitlementsFor(
        'txn-pending-future',
        context: context,
      )).valueOrNull;
      expect(entitlements!.single.state, EntitlementState.pending);
      expect(
        (await subs.hasEntitlement(
          'txn-pending-future',
          'pro.monthly',
          context: context,
        )).valueOrNull,
        isFalse,
      );

      // The stale direction is equally unresolved: a past expiry stays
      // pending instead of becoming gracePeriod/expired.
      final stale = SubscriptionService(store: store, now: () => 10_000_000);
      store.setNextPurchase(
        const StorePurchase(
          transactionId: 'txn-pending-stale',
          productId: 'pro.monthly',
          state: PurchaseState.pending,
          purchasedAt: 0,
          expiresAt: 10_000,
        ),
      );
      await stale.purchase(PurchaseRequest(productId: 'pro.monthly'), context);
      final staleEntitlements = (await stale.entitlementsFor(
        'txn-pending-stale',
        context: context,
        gracePeriod: Duration.zero,
      )).valueOrNull;
      expect(staleEntitlements!.single.state, EntitlementState.pending);
    });

    test('past the grace window: expired', () async {
      final store = storeWithCatalog();
      final subs = SubscriptionService(store: store, now: () => 10_000_000);

      store.setNextPurchase(
        const StorePurchase(
          transactionId: 'txn-3',
          productId: 'pro.monthly',
          state: PurchaseState.purchased,
          purchasedAt: 0,
          expiresAt: 10_000,
        ),
      );
      await subs.purchase(PurchaseRequest(productId: 'pro.monthly'), context);

      // The default 3-day grace swallows a 10s-late check; a zero grace
      // derives expired immediately past expiry.
      final entitlements = (await subs.entitlementsFor(
        'txn-3',
        context: context,
        gracePeriod: Duration.zero,
      )).valueOrNull;
      expect(entitlements!.first.state, EntitlementState.expired);
    });
  });

  group('gate checks + snapshot', () {
    test('hasEntitlement follows state derivation', () async {
      final store = storeWithCatalog();
      // Far-future expiry keeps the entitlement active at test time.
      final subs = SubscriptionService(store: store, now: () => 1_000);

      store.setNextPurchase(
        const StorePurchase(
          transactionId: 'txn-gate',
          productId: 'pro.monthly',
          state: PurchaseState.purchased,
          purchasedAt: 0,
          expiresAt: 9_000_000_000_000,
        ),
      );
      await subs.purchase(
        PurchaseRequest(productId: 'pro.monthly', appAccountUserId: 'u-gate'),
        context,
      );

      expect(
        (await subs.hasEntitlement(
          'u-gate',
          'pro.monthly',
          context: context,
        )).valueOrNull,
        isTrue,
      );
      expect(
        (await subs.hasEntitlement(
          'u-gate',
          'boost.one',
          context: context,
        )).valueOrNull,
        isFalse,
      );
      expect(
        (await subs.hasEntitlement(
          'nobody',
          'pro.monthly',
          context: context,
        )).valueOrNull,
        isFalse,
      );
    });

    test(
      'snapshotFor carries the derived entitlements and the clock',
      () async {
        final store = storeWithCatalog();
        final subs = SubscriptionService(store: store, now: () => 1_000);

        store.setNextPurchase(
          const StorePurchase(
            transactionId: 'txn-snap',
            productId: 'pro.monthly',
            state: PurchaseState.purchased,
            purchasedAt: 0,
            expiresAt: 9_000_000_000_000,
          ),
        );
        await subs.purchase(PurchaseRequest(productId: 'pro.monthly'), context);

        final snapshot = (await subs.snapshotFor(
          'txn-snap',
          context: context,
        )).valueOrNull;
        expect(snapshot!.userId, 'txn-snap');
        expect(snapshot.generatedAt, 1_000);
        expect(snapshot.entitlements, hasLength(1));
        expect(snapshot.activeProductIds, {'pro.monthly'});
      },
    );
  });

  group('SubscriptionsModule', () {
    test('wires store + service with injection honored', () async {
      final custom = storeWithCatalog();
      final module = SubscriptionsModule(store: custom);

      final started = await module.start(context);
      expect(started.isOk, isTrue);

      final service = module.service;
      expect(identical(service, module.service), isTrue);
      expect(identical(service.store, custom), isTrue);
      expect(
        (await service.products(['pro.monthly'], context)).valueOrNull,
        hasLength(1),
        reason: 'the injected store backs the service',
      );

      await module.stop();
      await module.stop();
      expect(module.isStarted, isFalse);
      expect(
        () => module.service,
        throwsStateError,
        reason: 'ZFA019: stop() disposes the started service',
      );
    });
  });
}
