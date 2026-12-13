import 'package:zuraffa_core/zuraffa_core.dart';

import '../entities/enums/purchase_state.dart';
import '../entities/product/product.dart';

/// A purchase prepared/happening on the store.
class PurchaseRequest {
  /// The store product id being purchased.
  final String productId;

  /// Optional upgrade/downgrade context (Android replacement modes).
  final String? oldPurchaseId;

  /// App account id for fraud checks / receipt attribution.
  final String? appAccountUserId;

  const PurchaseRequest({
    required this.productId,
    this.oldPurchaseId,
    this.appAccountUserId,
  });
}

/// A store-side purchase result to map into the domain.
class StorePurchase {
  /// Store's unique transaction id.
  final String transactionId;

  /// The product purchased.
  final String productId;

  /// Purchase outcome state.
  final PurchaseState state;

  /// Epoch-ms purchase time.
  final int purchasedAt;

  /// Epoch-ms expiry for subscriptions (null for consumables).
  final int? expiresAt;

  /// Whether the transaction is already finished on the store side
  /// (StoreKit finish / Play acknowledge).
  final bool pendingFinish;

  /// Raw receipt/token for server validation.
  final String? receipt;

  const StorePurchase({
    required this.transactionId,
    required this.productId,
    required this.state,
    required this.purchasedAt,
    this.expiresAt,
    this.pendingFinish = false,
    this.receipt,
  });
}

/// Recoverable, typed subscription error raised by a store adapter.
///
/// It never crosses a port boundary: [toAppFailure] maps it into the kernel's
/// typed failure vocabulary first (spec 001, FR-002/FR-004).
class SubscriptionException implements Exception {
  /// Machine-readable reason, stable across releases.
  final String code;

  /// Human-readable description.
  final String message;

  const SubscriptionException(this.code, this.message);

  /// The user cancelled the purchase sheet.
  factory SubscriptionException.cancelled() => const SubscriptionException(
    'cancelled',
    'The purchase flow was cancelled by the user.',
  );

  /// The product is not available in this store/region.
  factory SubscriptionException.productUnavailable(String productId) =>
      SubscriptionException(
        'product_unavailable',
        'Product "$productId" is not available.',
      );

  /// The store is unreachable.
  factory SubscriptionException.storeUnavailable(String detail) =>
      SubscriptionException('store_unavailable', 'Store unavailable: $detail');

  /// The purchase is pending parental approval / payment retry.
  factory SubscriptionException.pending() => const SubscriptionException(
    'pending',
    'The purchase is pending and will complete later.',
  );

  /// Maps this store error into the kernel's closed failure union.
  ///
  /// The store is a platform capability, so its errors land in the transport
  /// / permission / auth vocabulary: an unreachable store is a
  /// [NetworkFailure], a cancellation is a [CancelledFailure], a missing
  /// product is a [NotFoundFailure]. `pending` is an outcome, not an error,
  /// and parks as an [UnexpectedFailure] when an adapter raises it.
  AppFailure toAppFailure() => switch (code) {
    'cancelled' => AppFailure.cancelled(message: message, code: code),
    'product_unavailable' => AppFailure.notFound(message: message, code: code),
    'store_unavailable' => AppFailure.network(
      message: message,
      code: code,
      reason: NetworkFailureReason.unknown,
    ),
    _ => AppFailure.unexpected(message: message, code: code),
  };

  @override
  String toString() => 'SubscriptionException($code): $message';
}

/// The store capability port: products, purchasing, restoring, finishing.
///
/// Every method takes the ambient [ZfaContext] as its trailing argument and
/// answers a typed [Result] — a raw exception never crosses this boundary.
abstract class SubscriptionStorePort {
  /// Loads the available products for [productIds]; unknown ids are
  /// simply absent from the result.
  Future<Result<List<Product>, AppFailure>> fetchProducts(
    List<String> productIds,
    ZfaContext context,
  );

  /// Launches the purchase flow for [request]; resolves the store
  /// purchase (pending finishes must be completed via [finishPurchase]).
  Future<Result<StorePurchase, AppFailure>> purchase(
    PurchaseRequest request,
    ZfaContext context,
  );

  /// Restores previous purchases for the current user.
  Future<Result<List<StorePurchase>, AppFailure>> restore(ZfaContext context);

  /// Finishes (acknowledges) a pending transaction so the store stops
  /// reminding; idempotent.
  Future<Result<void, AppFailure>> finishPurchase(
    String transactionId,
    ZfaContext context,
  );
}
