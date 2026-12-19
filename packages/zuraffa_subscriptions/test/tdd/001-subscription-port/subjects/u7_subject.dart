// GENERATED STUB — `zfa tdd gen U7` (spec 044-test-tdd-generation
// + issue #1259 contract derivation).
//
// behavior_id: U7
// source_criterion: FR-007, SubscriptionException.code
// description: store errors surface as typed AppFailure codes and grant
// nothing.
// ignore_for_file: non_constant_identifier_names
library;

import 'package:test/test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_subscriptions/zuraffa_subscriptions.dart';

import '../../../support/result_x.dart';

Product _product(String id) => Product.fromTrusted(
  id: id,
  storeId: id,
  title: 'Pro $id',
  description: 'desc',
  priceMicros: 4990000,
  currency: 'USD',
  period: 'P1M',
);

/// Subject for behavior U7 — declared contract:
/// `AppFailure.code() -> String`.
Future<String?> subject_u7() async {
  final context = ZfaContext.root();
  var clock = 1000;
  final store = InMemorySubscriptionStore(
    products: [_product('pro.monthly'), _product('boost.one')],
  );
  final subs = SubscriptionService(store: store, now: () => clock);
  Future<String> codeOf(Future<Result<Object?, AppFailure>> attempt) async {
    final result = await attempt;
    final failure = result.errorOrNull;
    if (failure == null) {
      fail('expected the store failure to surface as a typed error');
    }
    return failure.code ?? failure.kind;
  }

  // Unknown catalog id → product_unavailable, and nothing granted.
  final unavailable = await codeOf(
    subs.purchase(const PurchaseRequest(productId: 'ghost.product'), context),
  );
  expect(unavailable, 'product_unavailable');
  expect(
    (await subs.entitlementsFor('ghost.product', context: context)).unwrapped,
    isEmpty,
  );

  // Scripted typed errors keep their stable codes.
  store.setNextError(SubscriptionException.cancelled());
  expect(
    await codeOf(
      subs.purchase(const PurchaseRequest(productId: 'pro.monthly'), context),
    ),
    'cancelled',
  );
  store.setNextError(SubscriptionException.storeUnavailable('network down'));
  expect(
    await codeOf(
      subs.purchase(const PurchaseRequest(productId: 'pro.monthly'), context),
    ),
    'store_unavailable',
  );
  store.setNextError(SubscriptionException.pending());
  expect(
    await codeOf(
      subs.purchase(const PurchaseRequest(productId: 'pro.monthly'), context),
    ),
    'pending',
  );

  // The typed errors granted nothing.
  expect(
    (await subs.entitlementsFor('txn-default', context: context)).unwrapped,
    isEmpty,
  );

  // A RETURNED pending outcome parks as a pending entitlement: it never
  // gates and its null expiry is never clock-activated.
  store.setNextPurchase(
    const StorePurchase(
      transactionId: 'txn-7-pending',
      productId: 'pro.monthly',
      state: PurchaseState.pending,
      purchasedAt: 0,
    ),
  );
  await subs.purchase(
    const PurchaseRequest(productId: 'pro.monthly', appAccountUserId: 'u-7'),
    context,
  );
  clock = 9000000000000;
  final pending = (await subs.entitlementsFor(
    'u-7',
    context: context,
  )).unwrapped;
  expect(pending.single.state, EntitlementState.pending);
  expect(
    (await subs.hasEntitlement(
      'u-7',
      'pro.monthly',
      context: context,
    )).unwrapped,
    isFalse,
  );
  return pending.single.state.name;
}
