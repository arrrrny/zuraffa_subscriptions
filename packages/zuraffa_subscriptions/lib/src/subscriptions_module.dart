import 'package:zuraffa_core/zuraffa_core.dart';

import 'data/store/in_memory_subscription_store.dart';
import 'domain/entities/entitlement/entitlement.dart';
import 'domain/entities/entitlement_snapshot/entitlement_snapshot.dart';
import 'domain/entities/product/product.dart';
import 'domain/entities/purchase/purchase.dart';
import 'subscription_service.dart';

/// The subscriptions composition unit (spec 001, v8 migration).
///
/// It owns the package's Zorphy entity descriptors and the subscription
/// service lifecycle, and it takes its capability port by constructor
/// injection — there is no service locator: a host composes
/// `SubscriptionsModule(store: ...)` into its bootstrap and reads [service]
/// back after [start].
final class SubscriptionsModule extends ZfaModule {
  /// Creates the module around an injected [store] (defaults to the
  /// scriptable in-memory store) and an injectable clock.
  SubscriptionsModule({SubscriptionStorePort? store, int Function()? now})
    : _store = store ?? InMemorySubscriptionStore(),
      // A field formal (`this._now`) would make the clock parameter private
      // to this library, so the documented injection point would disappear
      // from the public constructor.
      // ignore: prefer_initializing_formals
      _now = now;

  final SubscriptionStorePort _store;
  final int Function()? _now;

  SubscriptionService? _service;

  /// The started service, or a [StateError] when the module has not
  /// [start]ed yet.
  SubscriptionService get service {
    final service = _service;
    if (service == null) {
      throw StateError(
        'SubscriptionsModule.service read before start() succeeded',
      );
    }
    return service;
  }

  /// Whether [start] has completed.
  bool get isStarted => _service != null;

  /// The injected store port.
  SubscriptionStorePort get store => _store;

  @override
  String get id => 'zuraffa_subscriptions';

  @override
  Set<String> get dependsOn => const <String>{};

  @override
  void registerDescriptors(ZfaTypeRegistry registry) {
    registry
      ..register(Entitlement.descriptor)
      ..register(EntitlementSnapshot.descriptor)
      ..register(Product.descriptor)
      ..register(Purchase.descriptor);
  }

  @override
  void configure(ZfaBootstrapBuilder builder) {
    builder.registerFailureClassifier(
      (error, stackTrace) =>
          error is SubscriptionException ? error.toAppFailure() : null,
    );
  }

  @override
  Future<Result<void, AppFailure>> start(ZfaContext context) async {
    final abort = context.abortFailure;
    if (abort != null) return Err(abort);
    _service = SubscriptionService(store: _store, now: _now);
    return const Ok<void, AppFailure>(null);
  }

  @override
  Future<void> stop() async {
    // Idempotent and safe after a partial start: the service is simply
    // released, at most once.
    _service = null;
  }
}
