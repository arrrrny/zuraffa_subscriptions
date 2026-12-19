// The public barrel: the documented example compiles against the single
// import that is the package's whole public surface.
import 'package:test/test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_subscriptions/zuraffa_subscriptions.dart';

void main() {
  test(
    'the barrel exports the module, the service and the store port',
    () async {
      final context = ZfaContext.root();
      final module = SubscriptionsModule();
      expect(module, isA<ZfaModule>());
      expect(module.store, isA<SubscriptionStorePort>());

      await module.start(context);
      final subs = module.service;
      final hasPro = await subs.hasEntitlement(
        'u-1',
        'pro.monthly',
        context: context,
      );
      expect(hasPro.isOk, isTrue);
      await module.stop();
    },
  );
}
