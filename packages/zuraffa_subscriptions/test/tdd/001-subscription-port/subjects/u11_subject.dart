// GENERATED STUB — `zfa tdd gen U11` (spec 044-test-tdd-generation
// + issue #1259 contract derivation).
//
// behavior_id: U11
// source_criterion: FR-011, InMemorySubscriptionStore.purchase
// description: The `InMemorySubscriptionStore` default MUST honor: catalog
// gating, once-only scripting, restore view and idempotent finish.
// ignore_for_file: non_constant_identifier_names
library;

import 'package:test/test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_subscriptions/zuraffa_subscriptions.dart';

Product _product(String id) => Product.fromTrusted(
  id: id,
  storeId: id,
  title: 'Pro $id',
  description: 'desc',
  priceMicros: 4990000,
  currency: 'USD',
  period: 'P1M',
);

/// Subject for behavior U11 — declared contract:
/// `InMemorySubscriptionStore.purchase -> Result<StorePurchase, AppFailure>`.
Future<Object?> subject_u11(PurchaseRequest request) async {
  final context = ZfaContext.root();
  final store = InMemorySubscriptionStore(products: [_product('pro.monthly')]);

  // Catalog gating: an id outside the catalog answers a typed failure.
  final unavailable = await store.purchase(request, context);
  expect(unavailable.errorOrNull?.code, 'product_unavailable');

  // Exactly-once scripting: the scripted error is consumed by ONE call,
  // then the default outcome stands.
  store.setNextError(SubscriptionException.cancelled());
  final scripted = await store.purchase(
    const PurchaseRequest(productId: 'pro.monthly'),
    context,
  );
  expect(scripted.errorOrNull?.code, 'cancelled');
  final defaultOutcome = (await store.purchase(
    const PurchaseRequest(productId: 'pro.monthly'),
    context,
  )).valueOrNull!;
  expect(
    defaultOutcome.transactionId,
    'txn-default',
    reason: 'scripting is consumed exactly once',
  );

  // Restore returns an unmodifiable view of the accumulated purchases.
  store
    ..addOwned(
      const StorePurchase(
        transactionId: 'txn-11a',
        productId: 'pro.monthly',
        state: PurchaseState.restored,
        purchasedAt: 0,
      ),
    )
    ..addOwned(
      const StorePurchase(
        transactionId: 'txn-11b',
        productId: 'pro.monthly',
        state: PurchaseState.purchased,
        purchasedAt: 0,
      ),
    );
  final restored = (await store.restore(context)).valueOrNull!;
  // The default outcome purchase above accumulated too (owned =
  // restored/purchased), so the view carries all three.
  expect(restored, hasLength(3));
  expect(
    () => restored.add(
      const StorePurchase(
        transactionId: 'x',
        productId: 'pro.monthly',
        state: PurchaseState.purchased,
        purchasedAt: 0,
      ),
    ),
    throwsUnsupportedError,
    reason: 'the restored view is unmodifiable',
  );

  // The finish log is idempotent at the port level.
  await store.finishPurchase('txn-11a', context);
  await store.finishPurchase('txn-11a', context);
  expect(store.finished, ['txn-11a']);
  return defaultOutcome;
}
