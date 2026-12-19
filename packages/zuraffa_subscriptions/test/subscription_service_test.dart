// The SubscriptionService boundary contract (ZFA006): every graded member
// takes ZfaContext as its FINAL parameter and answers a typed Result, and the
// grace window stays a per-call option.
import 'package:test/test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_subscriptions/zuraffa_subscriptions.dart';

void main() {
  final context = ZfaContext.root();
  const purchasedAt = 1000;
  const expiresAt = purchasedAt + 30 * 24 * 60 * 60 * 1000;

  SubscriptionService serviceAt(int stamp) => SubscriptionService(
    store: InMemorySubscriptionStore(
      products: [
        Product.fromTrusted(
          id: 'pro.monthly',
          storeId: 'pro.monthly',
          title: 'Pro',
          description: 'desc',
          priceMicros: 4990000,
          currency: 'USD',
          period: 'P1M',
        ),
      ],
      initialOutcome: const StorePurchase(
        transactionId: 'txn-1',
        productId: 'pro.monthly',
        state: PurchaseState.purchased,
        purchasedAt: purchasedAt,
        expiresAt: expiresAt,
      ),
    ),
    now: () => stamp,
  );

  Future<SubscriptionService> purchasedServiceAt(int stamp) async {
    final service = serviceAt(stamp);
    final purchase = await service.purchase(
      const PurchaseRequest(productId: 'pro.monthly', appAccountUserId: 'u-1'),
      context,
    );
    expect(purchase.isOk, isTrue);
    return service;
  }

  test(
    'entitlementsFor takes the context last and applies the grace window',
    () async {
      final service = await purchasedServiceAt(expiresAt + 1);
      final inGrace = await service.entitlementsFor('u-1', context: context);
      expect(inGrace.valueOrNull!.single.state, EntitlementState.gracePeriod);

      final noGrace = await service.entitlementsFor(
        'u-1',
        gracePeriod: Duration.zero,
        context: context,
      );
      expect(noGrace.valueOrNull!.single.state, EntitlementState.expired);
    },
  );

  test('hasEntitlement takes the context last', () async {
    final service = await purchasedServiceAt(purchasedAt);
    final held = await service.hasEntitlement(
      'u-1',
      'pro.monthly',
      context: context,
    );
    expect(held.valueOrNull, isTrue);
  });

  test('snapshotFor takes the context last', () async {
    final service = await purchasedServiceAt(purchasedAt);
    final snapshot = await service.snapshotFor('u-1', context: context);
    expect(snapshot.valueOrNull!.activeProductIds, contains('pro.monthly'));
  });
}
