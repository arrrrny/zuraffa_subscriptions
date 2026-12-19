import 'package:zuraffa_core/zuraffa_core.dart';

import 'data/store/in_memory_subscription_store.dart';
import 'domain/entities/entitlement/entitlement.dart';
import 'domain/entities/entitlement_snapshot/entitlement_snapshot.dart';
import 'domain/entities/enums/entitlement_state.dart';
import 'domain/entities/enums/purchase_state.dart';
import 'domain/entities/product/product.dart';
import 'domain/store/subscription_store.dart';

export 'domain/store/subscription_store.dart';

/// The app-facing subscription service: purchase → map → entitlement,
/// restore, refresh (state re-derivation incl. grace/expiry), and
/// snapshot (spec 001).
///
/// Every method takes the ambient [ZfaContext] as its trailing argument and
/// answers a typed [Result]: the store port's failures propagate unchanged,
/// and a caller never sees a raw exception cross this boundary.
///
/// ```dart
/// final subs = SubscriptionService();
/// final purchase = await subs.purchase(PurchaseRequest(
///   productId: 'pro.monthly', appAccountUserId: authUserId), context);
/// await subs.finishPurchase(purchase.valueOrNull!, context);
/// final snapshot = await subs.snapshotFor(userId, context: context);
/// final active = snapshot.valueOrNull?.activeProductIds.contains('pro.monthly');
/// ```
class SubscriptionService {
  /// The store adapter (or the in-memory default in tests).
  final SubscriptionStorePort store;

  /// Clock for expiry math (epoch ms); injectable for tests.
  final int Function() now;

  /// Domain entitlements granted, keyed by entitlement id.
  final Map<String, Entitlement> _entitlements = {};

  SubscriptionService({SubscriptionStorePort? store, int Function()? now})
    : store = store ?? InMemorySubscriptionStore(),
      now = now ?? (() => DateTime.now().millisecondsSinceEpoch);

  // ── products ────────────────────────────────────────────────────────

  /// Loads the store catalog for [productIds] (unknown ids absent).
  Future<Result<List<Product>, AppFailure>> products(
    List<String> productIds,
    ZfaContext context,
  ) => store.fetchProducts(productIds, context);

  // ── purchase ────────────────────────────────────────────────────────

  /// Launches the purchase flow; a successful purchase maps into a
  /// domain entitlement (granted immediately) and is returned so the
  /// caller can [finishPurchase] once server-validated.
  Future<Result<StorePurchase, AppFailure>> purchase(
    PurchaseRequest request,
    ZfaContext context,
  ) async {
    final result = await store.purchase(request, context);
    return result.flatMap((storePurchase) {
      // The store outcome is authoritative except when an adapter returns a
      // placeholder product id — the request's productId is the contract.
      final effective = storePurchase.productId.isEmpty
          ? StorePurchase(
              transactionId: storePurchase.transactionId,
              productId: request.productId,
              state: storePurchase.state,
              purchasedAt: storePurchase.purchasedAt,
              expiresAt: storePurchase.expiresAt,
              pendingFinish: storePurchase.pendingFinish,
              receipt: storePurchase.receipt,
            )
          : storePurchase;
      final entitlement = _mapToEntitlement(
        effective,
        // The request's app account owns the entitlement; anonymous
        // purchases fall back to the transaction id (spec 001 FR-002).
        userId: request.appAccountUserId,
      );
      _entitlements[entitlement.id] = entitlement;
      return Ok(effective);
    });
  }

  /// Finishes (acknowledges) the store transaction; idempotent.
  Future<Result<void, AppFailure>> finishPurchase(
    StorePurchase purchase,
    ZfaContext context,
  ) => store.finishPurchase(purchase.transactionId, context);

  // ── restore ─────────────────────────────────────────────────────────

  /// Restores prior purchases and (re)grants their entitlements; returns
  /// the restored purchases.
  Future<Result<List<StorePurchase>, AppFailure>> restoreFor(
    String userId,
    ZfaContext context,
  ) async {
    final result = await store.restore(context);
    return result.map((restored) {
      for (final storePurchase in restored) {
        final entitlement = _mapToEntitlement(storePurchase, userId: userId);
        _entitlements[entitlement.id] = entitlement;
      }
      return restored;
    });
  }

  // ── entitlements ─────────────────────────────────────────────────────

  /// All entitlements for [userId], with states re-derived against
  /// `now`: expired past `expiresAt`, gracePeriod within a grace window
  /// after expiry, otherwise the stored state.
  ///
  /// [context] is named (and last) because the optional [gracePeriod]
  /// follows the positional argument list: the v8 boundary contract
  /// (`ZFA006`) requires `ZfaContext` to be the final parameter.
  Future<Result<List<Entitlement>, AppFailure>> entitlementsFor(
    String userId, {
    Duration gracePeriod = const Duration(days: 3),
    required ZfaContext context,
  }) async {
    final abort = context.abortFailure;
    if (abort != null) return Err(abort);
    final stamp = now();
    return Ok(
      _entitlements.values
          .where((entitlement) => entitlement.userId == userId)
          .map((entitlement) => _deriveState(entitlement, stamp, gracePeriod))
          .toList(growable: false),
    );
  }

  /// Whether [userId] currently holds an active (or grace) entitlement
  /// for [productId].
  Future<Result<bool, AppFailure>> hasEntitlement(
    String userId,
    String productId, {
    Duration gracePeriod = const Duration(days: 3),
    required ZfaContext context,
  }) async {
    final entitlements = await entitlementsFor(
      userId,
      gracePeriod: gracePeriod,
      context: context,
    );
    return entitlements.map(
      (values) => values.any(
        (entitlement) =>
            entitlement.productId == productId &&
            (entitlement.state == EntitlementState.active ||
                entitlement.state == EntitlementState.gracePeriod),
      ),
    );
  }

  /// A full snapshot for [userId] (for gate checks and UI).
  Future<Result<EntitlementSnapshot, AppFailure>> snapshotFor(
    String userId, {
    Duration gracePeriod = const Duration(days: 3),
    required ZfaContext context,
  }) async {
    final entitlements = await entitlementsFor(
      userId,
      gracePeriod: gracePeriod,
      context: context,
    );
    return entitlements.map(
      (values) => EntitlementSnapshot.fromTrusted(
        id: 'snapshot-$userId',
        userId: userId,
        entitlements: values,
        generatedAt: now(),
      ),
    );
  }

  // ── internals ───────────────────────────────────────────────────────

  Entitlement _mapToEntitlement(StorePurchase purchase, {String? userId}) {
    // The full store-outcome → domain-state mapping (spec 001 FR-002,
    // FR-004, FR-006, FR-007): purchased/restored grant active; pending
    // parks as pending (never gates); expired and revoked land in their
    // honest states; cancelled/failed are failure outcomes — adapters
    // SHOULD answer a typed failure instead, and a returned one parks as
    // pending, which never gates.
    const stateMapping = <PurchaseState, EntitlementState>{
      PurchaseState.purchased: EntitlementState.active,
      PurchaseState.restored: EntitlementState.active,
      PurchaseState.pending: EntitlementState.pending,
      PurchaseState.expired: EntitlementState.expired,
      PurchaseState.revoked: EntitlementState.revoked,
      PurchaseState.cancelled: EntitlementState.pending,
      PurchaseState.failed: EntitlementState.pending,
    };
    return Entitlement.fromTrusted(
      id: 'ent-${purchase.transactionId}',
      userId: userId ?? purchase.transactionId,
      productId: purchase.productId,
      state: stateMapping[purchase.state] ?? EntitlementState.pending,
      grantedAt: purchase.purchasedAt,
      expiresAt: purchase.expiresAt,
    );
  }

  Entitlement _deriveState(
    Entitlement entitlement,
    int stamp,
    Duration gracePeriod,
  ) {
    // Revoked and pending are preserved verbatim: clock math never
    // re-activates or expires a state the store has not resolved yet
    // (spec 001 FR-005/FR-006) — a pending purchase (Ask to Buy, SCA
    // retry) may still carry the subscription's future expiry, and must
    // never gate until the store resolves it.
    if (entitlement.state == EntitlementState.revoked ||
        entitlement.state == EntitlementState.pending) {
      return entitlement;
    }
    final expiresAt = entitlement.expiresAt;
    if (expiresAt == null) return entitlement;
    if (stamp < expiresAt) {
      return entitlement.copyWith(state: EntitlementState.active);
    }
    if (stamp < expiresAt + gracePeriod.inMilliseconds) {
      return entitlement.copyWith(state: EntitlementState.gracePeriod);
    }
    return entitlement.copyWith(state: EntitlementState.expired);
  }
}

/// Convenience for gate checks on a snapshot.
extension EntitlementSnapshotActive on EntitlementSnapshot {
  /// Product ids with an active (or grace) entitlement.
  Set<String> get activeProductIds => {
    for (final entitlement in entitlements)
      if (entitlement.state == EntitlementState.active ||
          entitlement.state == EntitlementState.gracePeriod)
        entitlement.productId,
  };
}
