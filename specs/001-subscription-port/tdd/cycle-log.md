# Cycle Log

Append only. Newest last. Every entry's `red` block is the evidence that the test existed and failed before the implementation.

## Cycle: U1 (red)

- behavior: U1
- kind: red
- classification: assertionFailure
- subject-hash: 38b1718461c1ded93e69e34433f8ceebb30b61fbfa7d17738a8c69f03da395b1
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 1
- at: 2026-09-09T18:28:37.185275Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:08 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:08 +0 -1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog [E]                                                                           
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u1 not implemented: products(List<String>) -> List<Product>>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u1_test.dart 35:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart -p vm --plain-name 'U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog'

00:08 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 221f3f09f7bf8e3a7b0137a4fd7a8c916d0b80fd77e72847cff740d2521be4b9

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 7617ddaa3628a9667343e87dea11e8388a27c71af560b9ca05d6b7a4ff72f5ac
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T18:29:18.075359Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:05 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:05 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:05 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 221f3f09f7bf8e3a7b0137a4fd7a8c916d0b80fd77e72847cff740d2521be4b9
- hash: 373831f875c5cdd2634e52de754f99c36e67f39308c33ab1f764404f66b3b1ab

## Cycle: U2 (red)

- behavior: U2
- kind: red
- classification: assertionFailure
- subject-hash: d38bce8a1309411d647d5db73845dedb884fc98a2c4236d09f75372ed2ae67b7
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 1
- at: 2026-09-09T18:30:59.270203Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:03 +0 -1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store [E]                                                                             
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: provide a representative argument for subject_u2 (declared param 0: PurchaseRequest)>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u2_test.dart 36:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart -p vm --plain-name 'U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store'

00:03 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 83a7fdf21a7bc73fdf62489f71e31131bae4262853bb12d59ebc94d98dde7eb1

## Cycle: U2 (red)

- behavior: U2
- kind: red
- classification: assertionFailure
- subject-hash: e2609a31dc9c227711c7110903e4066236fb8c5a64c8c8e8716cfa81dee9fe80
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 1
- at: 2026-09-09T18:31:56.709079Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:10 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:11 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:12 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:13 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:14 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:15 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:16 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:17 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:18 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:19 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:20 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:21 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:22 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:23 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:24 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:25 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:25 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:25 +0 -1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store [E]                                                                             
  Expected: an object with length of <1>
    Actual: []
     Which: has length of <0>
  the entitlement is the user's
  
  package:matcher                                                               expect
  package:zuraffa_subscriptions/tdd/001-subscription-port/u2_subject.dart 51:3  subject_u2
  ===== asynchronous gap ===========================
  test/tdd/001-subscription-port/u2_test.dart 40:7                              main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart -p vm --plain-name 'U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store'

00:25 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: 83a7fdf21a7bc73fdf62489f71e31131bae4262853bb12d59ebc94d98dde7eb1
- hash: 78b7dc1c3205aac7220a30d11707a83aa4b4ef465c1842b1d9e200a93029bca3

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: 1683278bfcf41e0e8f5b8faee8afef5829a51f1adc6829b5e775fd9641753014
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 0
- at: 2026-09-09T18:35:34.097605Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:03 +1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 78b7dc1c3205aac7220a30d11707a83aa4b4ef465c1842b1d9e200a93029bca3
- hash: dcbf9ba19be0538c7fbec56014482e9107a9eb87f573173632170e0151d1f490

## Cycle: U3 (red)

- behavior: U3
- kind: red
- classification: assertionFailure
- subject-hash: 9fc19770a68fe3b1dcbb9e2ecc559a0fc1056362bb44aca87d649961ee7fefa6
- criterion: FR-003, SubscriptionService.finishPurchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart --plain-name "`SubscriptionService.finishPurchase` MUST acknowledge via the"`
- exit: 1
- at: 2026-09-09T18:37:34.122219Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:02 +0 -1: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the [E]                                                                    
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u3 not implemented: finishPurchase(StorePurchase) -> void>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u3_test.dart 37:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart -p vm --plain-name 'U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the'

00:02 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 4228d119a6a45f9c560874bb24da5bb5896cafe00c67927836c9777b75012caf

## Cycle: U3 (green)

- behavior: U3
- kind: green
- subject-hash: 65cee34ac7a81bb47a11a590cff5a1b694b92ae3e79c0aa08fd54e98665071a7
- criterion: FR-003, SubscriptionService.finishPurchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart --plain-name "`SubscriptionService.finishPurchase` MUST acknowledge via the"`
- exit: 0
- at: 2026-09-09T18:37:46.880183Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:02 +1: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 4228d119a6a45f9c560874bb24da5bb5896cafe00c67927836c9777b75012caf
- hash: bb3f937ebb91c9e203b339f39106386f507ab4a4726930858a8012932f16266d

## Cycle: U4 (red)

- behavior: U4
- kind: red
- classification: assertionFailure
- subject-hash: abd183fefef64ab3bec0aa7c344d41289f42bd5877aaaffdea1a1f07aa6eb3d6
- criterion: FR-004, SubscriptionService.restoreFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart --plain-name "`SubscriptionService.restoreFor(userId)` MUST return the store's"`
- exit: 1
- at: 2026-09-09T18:40:19.073263Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:03 +0 -1: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's [E]                                                                     
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u4 not implemented: restoreFor(String) -> List<StorePurchase>>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u4_test.dart 29:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart -p vm --plain-name 'U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store'\''s'

00:03 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: f53c4fa1816982d4e07b111fcb0802a0c9ff7abb0c54ffad74b8c5f969579358

## Cycle: U5 (red)

- behavior: U5
- kind: red
- classification: assertionFailure
- subject-hash: ceabfb73e52651a1380a9f720a184d4ca3cf89aad3581bda8cad21acc31dcf1a
- criterion: FR-005, SubscriptionService.entitlementsFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart --plain-name "Entitlement state derivation against the injectable clock MUST"`
- exit: 1
- at: 2026-09-09T18:40:23.246938Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:02 +0: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:02 +0 -1: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST [E]                                                                  
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u5 not implemented: entitlementsFor(String) -> List<Entitlement>>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u5_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart -p vm --plain-name 'U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST'

00:02 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: f182057a9aef862c9621017e40688d725907231d490165c738ee410a5acff662

## Cycle: U7 (red)

- behavior: U7
- kind: red
- classification: assertionFailure
- subject-hash: 20e3039e1b491cbdc968debb42f638f74870cef56f2baa87bd8660b7603b814b
- criterion: FR-007, SubscriptionException.code
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart --plain-name "Store failures MUST surface as the typed"`
- exit: 1
- at: 2026-09-09T18:40:31.051145Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:03 +0: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                                                                        
00:03 +0 -1: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed [E]                                                                                                 
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u7 not implemented: code() -> String>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u7_test.dart 28:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart -p vm --plain-name 'U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed'

00:03 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 1b2ab748eeb097c85b7c2fc8c823b8b9717b3f5356e5e48fd39164bd870c3bad

## Cycle: U8 (red)

- behavior: U8
- kind: red
- classification: assertionFailure
- subject-hash: ff536eb8885b400a803bb46d0dd848dd46276ea9377720e51f8b597c2e89b43c
- criterion: FR-008, SubscriptionService.snapshotFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart --plain-name "`SubscriptionService.snapshotFor(userId)` MUST return a snapshot"`
- exit: 1
- at: 2026-09-09T18:40:35.322431Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:02 +0: U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot                                                                           
00:02 +0 -1: U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot [E]                                                                    
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u8 not implemented: snapshotFor(String) -> EntitlementSnapshot>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u8_test.dart 29:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart -p vm --plain-name 'U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot'

00:03 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 07da4124b226c834ca66a64e91da536b675fb0f325cc085a36d0154d5cb8c509

## Cycle: U9 (red)

- behavior: U9
- kind: red
- classification: assertionFailure
- subject-hash: 7d3467fdc04ec8b95de7e67111892cd61cb0d0f8288765c5020a36676e56eded
- criterion: FR-009, Entities.roundTrip
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart --plain-name "The generated entities (`Product`, `Purchase`, `Entitlement`,"`
- exit: 1
- at: 2026-09-09T18:40:38.609945Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart                                                                                           
00:02 +0: U9 (FR-009, Entities.roundTrip) U9 — The generated entities (`Product`, `Purchase`, `Entitlement`,                                                                                           
00:02 +0 -1: U9 (FR-009, Entities.roundTrip) U9 — The generated entities (`Product`, `Purchase`, `Entitlement`, [E]                                                                                    
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u9 not implemented: roundTrip() -> bool>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u9_test.dart 28:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart -p vm --plain-name 'U9 (FR-009, Entities.roundTrip) U9 — The generated entities (`Product`, `Purchase`, `Entitlement`,'

00:02 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: b94970fe5e84a7b945d647139ba20e1cdaafcc13b7738d336eb386aaf9d1d635

## Cycle: U11 (red)

- behavior: U11
- kind: red
- classification: assertionFailure
- subject-hash: c1a5816cbde884b15261bfed01823d8802525f085276f15889457111b0370a42
- criterion: FR-011, InMemorySubscriptionStore.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart --plain-name "The `InMemorySubscriptionStore` default MUST honor: catalog"`
- exit: 1
- at: 2026-09-09T18:40:52.289715Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:10 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:10 +0: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                                                                           
00:10 +0 -1: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog [E]                                                                    
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u11 not implemented: purchase(PurchaseRequest) -> StorePurchase>
  
  package:matcher                                    expect
  test/tdd/001-subscription-port/u11_test.dart 32:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart -p vm --plain-name 'U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog'

00:11 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 3f29dcb2d349303e04b4a17372c40e80b18b922763011e220f20d6d437505589

## Cycle: U6 (red)

- behavior: U6
- kind: red
- classification: assertionFailure
- subject-hash: 1921966b4a97e1bce1069539a4af0b8bbeeacb599df4873c36c9ebe95bfb27cc
- criterion: FR-006, SubscriptionService.hasEntitlement
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart --plain-name "The `PurchaseState` enum MUST gain a `revoked` value and a store"`
- exit: 1
- at: 2026-09-09T18:41:40.544375Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:10 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:11 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:11 +0: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                        
00:11 +0 -1: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store [E]                                                                 
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u6 not implemented: hasEntitlement(String, String) -> bool>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u6_test.dart 29:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart -p vm --plain-name 'U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store'

00:11 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: fd9bb3ba59a72ddc017c8e58b634b939280b7477747458722a16399454c8833f

## Cycle: U10 (red)

- behavior: U10
- kind: red
- classification: assertionFailure
- subject-hash: 5575adbecde6f503241fdd0bbd5ed94561561c7400599b7531e47a1490e9741a
- criterion: FR-010, CompositionRoot.registerSubscriptionDependencies
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart --plain-name "The composition root `registerSubscriptionDependencies` MUST"`
- exit: 1
- at: 2026-09-09T18:41:44.135963Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart                                                                                          
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart                                                                                          
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart                                                                                          
00:02 +0: U10 (FR-010, CompositionRoot.registerSubscriptionDependencies) U10 — The composition root `registerSubscriptionDependencies` MUST                                                            
00:02 +0 -1: U10 (FR-010, CompositionRoot.registerSubscriptionDependencies) U10 — The composition root `registerSubscriptionDependencies` MUST [E]                                                     
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u10 not implemented: registerSubscriptionDependencies(GetIt) -> void>
  
  package:matcher                                    expect
  test/tdd/001-subscription-port/u10_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart -p vm --plain-name 'U10 (FR-010, CompositionRoot.registerSubscriptionDependencies) U10 — The composition root `registerSubscriptionDependencies` MUST'

00:02 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: e8219c8aa3bbf01139f89ce49554b6423220f86d80c696a705a0b74dde36dbf7

## Cycle: U4 (green)

- behavior: U4
- kind: green
- subject-hash: 42ac2d18269ca42e3802ad2bf859465e16aae8468d253f37060a9ec1e78a2b94
- criterion: FR-004, SubscriptionService.restoreFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart --plain-name "`SubscriptionService.restoreFor(userId)` MUST return the store's"`
- exit: 0
- at: 2026-09-09T18:46:43.392137Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:03 +1: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: f53c4fa1816982d4e07b111fcb0802a0c9ff7abb0c54ffad74b8c5f969579358
- hash: e13eec41458cd0410105bd073d5e33343af8747fdb9c7b12a28215fe17a09d52

## Cycle: U5 (green)

- behavior: U5
- kind: green
- subject-hash: 6756e191fa4caa6d5a9ff586253baf6af44ac81f49cc2f53a3270de02b1f07fc
- criterion: FR-005, SubscriptionService.entitlementsFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart --plain-name "Entitlement state derivation against the injectable clock MUST"`
- exit: 0
- at: 2026-09-09T18:46:50.926150Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:05 +0: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:05 +1: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:05 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: f182057a9aef862c9621017e40688d725907231d490165c738ee410a5acff662
- hash: 889eeecb61cc08bc00b0f3a0a5a86fd496881c7d68f89c9677d969ab43a78473

## Cycle: U6 (green)

- behavior: U6
- kind: green
- subject-hash: b8ac7346b6ed9b5df7cc33d5626cfed7477c49ad84c5e3309ca2981d4d229bb4
- criterion: FR-006, SubscriptionService.hasEntitlement
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart --plain-name "The `PurchaseState` enum MUST gain a `revoked` value and a store"`
- exit: 0
- at: 2026-09-09T18:46:58.651541Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:05 +0: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                        
00:05 +1: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                        
00:06 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: fd9bb3ba59a72ddc017c8e58b634b939280b7477747458722a16399454c8833f
- hash: 1c120bb9a108106d5d590f13f2aa0735f798e713ece448cabfb8f523e9b1d92b

## Cycle: U7 (green)

- behavior: U7
- kind: green
- subject-hash: b1a7603d971aff1e988555d24743017b36ab90d28a6ea9ba1b8aa6c3230f9ff1
- criterion: FR-007, SubscriptionException.code
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart --plain-name "Store failures MUST surface as the typed"`
- exit: 0
- at: 2026-09-09T18:47:05.887429Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:05 +0: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                                                                        
00:05 +1: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                                                                        
00:05 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 1b2ab748eeb097c85b7c2fc8c823b8b9717b3f5356e5e48fd39164bd870c3bad
- hash: 0159cabff9fcba20540ec4edd319cbd257d72431bab631e114b1f455971a0c42

## Cycle: U8 (green)

- behavior: U8
- kind: green
- subject-hash: 80f468ed1f7fd36088f850364a24e8f460fcea3306431fc0d1d65ec41957cd82
- criterion: FR-008, SubscriptionService.snapshotFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart --plain-name "`SubscriptionService.snapshotFor(userId)` MUST return a snapshot"`
- exit: 0
- at: 2026-09-09T18:47:11.354886Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:03 +0: U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot                                                                           
00:03 +1: U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot                                                                           
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 07da4124b226c834ca66a64e91da536b675fb0f325cc085a36d0154d5cb8c509
- hash: 9c0658c4696540499fdf223a7611f300c80b2f06488aaeab465299db2aff4e23

## Cycle: U9 (green)

- behavior: U9
- kind: green
- subject-hash: 3691662dcb53e518d8949e81447868036be130adf931d63fa7a22431bf6b0b36
- criterion: FR-009, Entities.roundTrip
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart --plain-name "The generated entities (`Product`, `Purchase`, `Entitlement`,"`
- exit: 0
- at: 2026-09-09T18:47:15.896099Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart                                                                                           
00:03 +0: U9 (FR-009, Entities.roundTrip) U9 — The generated entities (`Product`, `Purchase`, `Entitlement`,                                                                                           
00:03 +1: U9 (FR-009, Entities.roundTrip) U9 — The generated entities (`Product`, `Purchase`, `Entitlement`,                                                                                           
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: b94970fe5e84a7b945d647139ba20e1cdaafcc13b7738d336eb386aaf9d1d635
- hash: 17e378cf0f793d2e7d9c8a23fc45ab4aed4f05666412266ea001ff5788c8f019

## Cycle: U10 (green)

- behavior: U10
- kind: green
- subject-hash: 4481f63dcb08d14700f600a039a734eda867d2143f95b48790956d7db94b4731
- criterion: FR-010, CompositionRoot.registerSubscriptionDependencies
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart --plain-name "The composition root `registerSubscriptionDependencies` MUST"`
- exit: 0
- at: 2026-09-09T18:47:20.407313Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart                                                                                          
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart                                                                                          
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart                                                                                          
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart                                                                                          
00:03 +0: U10 (FR-010, CompositionRoot.registerSubscriptionDependencies) U10 — The composition root `registerSubscriptionDependencies` MUST                                                            
00:03 +1: U10 (FR-010, CompositionRoot.registerSubscriptionDependencies) U10 — The composition root `registerSubscriptionDependencies` MUST                                                            
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: e8219c8aa3bbf01139f89ce49554b6423220f86d80c696a705a0b74dde36dbf7
- hash: a9741a56b84c12c588fa0a51971b61262472a65649644b006740c790c83b1ae9

## Cycle: U11 (green)

- behavior: U11
- kind: green
- subject-hash: 171d990a35cb695628ab56371476a4cddc395c601bed98fa7e76434340836d1c
- criterion: FR-011, InMemorySubscriptionStore.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart --plain-name "The `InMemorySubscriptionStore` default MUST honor: catalog"`
- exit: 0
- at: 2026-09-09T18:47:24.743861Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:02 +0: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                                                                           
00:02 +1: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                                                                           
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 3f29dcb2d349303e04b4a17372c40e80b18b922763011e220f20d6d437505589
- hash: 83387f95e759c0de6befe608f9bf03e802d46c0c937ad42e9b3f5de96b6acc3f

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-007
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T18:48:14.689561Z
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:04 +21: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:04 +21: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:04 +22: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:04 +22: loading test/tdd/001-subscription-port/u11_test.dart                                                                                                                                        
00:04 +22: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:04 +23: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:04 +23: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:04 +23: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:04 +24: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:04 +24: All tests passed!
re-proof: full
receipts refreshed: 10 receipted artifact(s) re-hashed (sanctioned refactor provenance, issue #1311)
applied: 3 action(s), 2 with file changes.
```
actions:
- action: build
  command: `/Users/arrrrny/.local/bin/zfa build`
  exit: 0
  changed: lib/src/domain/entities/purchase/purchase.g.dart, lib/src/domain/entities/purchase/purchase.zorphy.dart
- action: format
  command: `dart format lib/`
  exit: 0
  changed: lib/src/domain/entities/enums/purchase_state.dart, lib/tdd/001-subscription-port/u10_subject.dart, lib/tdd/001-subscription-port/u11_subject.dart, lib/tdd/001-subscription-port/u1_subject.dart, lib/tdd/001-subscription-port/u2_subject.dart, lib/tdd/001-subscription-port/u3_subject.dart, lib/tdd/001-subscription-port/u4_subject.dart, lib/tdd/001-subscription-port/u5_subject.dart, lib/tdd/001-subscription-port/u6_subject.dart, lib/tdd/001-subscription-port/u7_subject.dart, lib/tdd/001-subscription-port/u8_subject.dart
- action: fix
  command: `dart fix --apply lib/`
  exit: 0
  changed: (none)

- schema: 1
- prev-hash: genesis
- hash: ecb55000e6e838a1890a0a6044d98b941c4e34f95392090660858bb9b82c8f8b

## Cycle: U1 (error)

- behavior: U1
- kind: error
- outcome: subject-drift
- criterion: FR-001, SubscriptionService.products
- test: test/
- command: `/Users/arrrrny/.local/bin/zfa tdd make U1 --feature 001-subscription-port --project /Users/arrrrny/Developer/zuraffa_subscriptions --suite-baseline /Users/arrrrny/Developer/zuraffa_subscriptions/specs/001-subscription-port/tdd/run-baseline.json`
- exit: 1
- at: 2026-09-09T18:49:05.300031Z
- output:
```
zfa tdd make: behavior U1
   feature: 001-subscription-port
   test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
zfa tdd make: behavior "U1" — the target test already passes, but the subject file at /Users/arrrrny/Developer/zuraffa_subscriptions/lib/tdd/001-subscription-port/u1_subject.dart no longer matches the shape the certified green evidence captured (issue #1036): a skip here would certify green on a subject the red evidence never exercised — the born-green placeholder class.
   certified green evidence subject-hash: 7617ddaa3628a9667343e87dea11e8388a27c71af560b9ca05d6b7a4ff72f5ac
   current subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
--> fix: restore the subject to its certified shape (git checkout /Users/arrrrny/Developer/zuraffa_subscriptions/lib/tdd/001-subscription-port/u1_subject.dart), or — when the subject was hand-implemented and the passing test genuinely exercises it — re-certify the transition with `zfa tdd verify-red U1 --re-certify` (issue #1162), then re-run make.
make: behavior=U1 outcome=subject-drift feature=001-subscription-port
```

- schema: 1
- prev-hash: 373831f875c5cdd2634e52de754f99c36e67f39308c33ab1f764404f66b3b1ab
- hash: 9fe4c30573c25ecc8f73a8ad2bde44993e8fdb6ff48786d1327da01bf6a06bf1

## Cycle: U1 (error)

- behavior: U1
- kind: error
- outcome: subject-drift
- criterion: FR-001, SubscriptionService.products
- test: test/
- command: `/Users/arrrrny/.local/bin/zfa tdd make U1 --feature 001-subscription-port --project /Users/arrrrny/Developer/zuraffa_subscriptions --suite-baseline /Users/arrrrny/Developer/zuraffa_subscriptions/specs/001-subscription-port/tdd/run-baseline.json`
- exit: 1
- at: 2026-09-09T18:51:17.262869Z
- output:
```
zfa tdd make: behavior U1
   feature: 001-subscription-port
   test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
zfa tdd make: behavior "U1" — the target test already passes, but the subject file at /Users/arrrrny/Developer/zuraffa_subscriptions/lib/tdd/001-subscription-port/u1_subject.dart no longer matches the shape the certified green evidence captured (issue #1036): a skip here would certify green on a subject the red evidence never exercised — the born-green placeholder class.
   certified green evidence subject-hash: 7617ddaa3628a9667343e87dea11e8388a27c71af560b9ca05d6b7a4ff72f5ac
   current subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
--> fix: restore the subject to its certified shape (git checkout /Users/arrrrny/Developer/zuraffa_subscriptions/lib/tdd/001-subscription-port/u1_subject.dart), or — when the subject was hand-implemented and the passing test genuinely exercises it — re-certify the transition with `zfa tdd verify-red U1 --re-certify` (issue #1162), then re-run make.
make: behavior=U1 outcome=subject-drift feature=001-subscription-port
```

- schema: 1
- prev-hash: 9fe4c30573c25ecc8f73a8ad2bde44993e8fdb6ff48786d1327da01bf6a06bf1
- hash: 63ae641e97179112e519a55e4d98ebd7df7117a17ee834a168d2b5a4974aefb6

## Cycle: U1 (red)

- behavior: U1
- kind: red
- classification: assertionFailure
- subject-hash: 38b1718461c1ded93e69e34433f8ceebb30b61fbfa7d17738a8c69f03da395b1
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 1
- at: 2026-09-09T18:52:56.607748Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:04 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:04 +0 -1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog [E]                                                                           
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: provide a representative argument for subject_u1 (declared param 0: List<String>)>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u1_test.dart 36:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart -p vm --plain-name 'U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog'

00:05 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: 63ae641e97179112e519a55e4d98ebd7df7117a17ee834a168d2b5a4974aefb6
- hash: 69cd65bccf4038cef281cbc160e5515158db1289efe24f3655eb68edc3e8fa7e

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T18:53:30.447172Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:10 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:11 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:12 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:13 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:14 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:15 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:16 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:17 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:18 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:19 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:20 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:21 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:22 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:23 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:23 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:23 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:23 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 69cd65bccf4038cef281cbc160e5515158db1289efe24f3655eb68edc3e8fa7e
- hash: 4532a8afa1049d7fb82fd50ad658f3cd0769f4a0ec4492d316c053d67e9899c4

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T18:54:14.268868Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:04 +10: test/subscription_test.dart: state derivation against the clock past the grace window: expired                                                                                              
00:04 +10: test/subscription_test.dart: gate checks + snapshot hasEntitlement follows state derivation                                                                                                 
00:04 +11: test/subscription_test.dart: gate checks + snapshot hasEntitlement follows state derivation                                                                                                 
00:04 +11: test/subscription_test.dart: gate checks + snapshot snapshotFor carries the derived entitlements and the clock                                                                              
00:04 +12: test/subscription_test.dart: gate checks + snapshot snapshotFor carries the derived entitlements and the clock                                                                              
00:04 +12: test/subscription_test.dart: registerSubscriptionDependencies wires store + service with injection honored                                                                                  
00:04 +13: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:05 +13: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:05 +14: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:05 +14: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: ecb55000e6e838a1890a0a6044d98b941c4e34f95392090660858bb9b82c8f8b
- hash: cabd4435ca4c999c331a049df90f3e9e3f5ab280b547f56c0bca63d75eb46b76

## Cycle: U2 (red)

- behavior: U2
- kind: red
- classification: assertionFailure
- subject-hash: d38bce8a1309411d647d5db73845dedb884fc98a2c4236d09f75372ed2ae67b7
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 1
- at: 2026-09-09T18:54:19.769006Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:03 +0 -1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store [E]                                                                             
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: provide a representative argument for subject_u2 (declared param 0: PurchaseRequest)>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u2_test.dart 36:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart -p vm --plain-name 'U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store'

00:03 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: dcbf9ba19be0538c7fbec56014482e9107a9eb87f573173632170e0151d1f490
- hash: 894541f2e997a90246540b5c4aa4fa38221dcf08e1198a3529a13c5640378664

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T18:54:58.847870Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:02 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 4532a8afa1049d7fb82fd50ad658f3cd0769f4a0ec4492d316c053d67e9899c4
- hash: 1305066844c296031a574aa1cf065c7a2ceaf3375e8b612671b585ea81785123

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: f2c955dca9f164c66fbeda5b6c39c0f57c3ffc7aa3592227b1d931b65d93adfc
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 0
- at: 2026-09-09T18:55:03.729197Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:03 +1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 894541f2e997a90246540b5c4aa4fa38221dcf08e1198a3529a13c5640378664
- hash: 64281c0f9e4f4f74f0240875b8d50f9d321235571850d5ef3a0b4f3b2301e41c

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T18:55:35.397715Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:03 +12: test/subscription_test.dart: gate checks + snapshot snapshotFor carries the derived entitlements and the clock                                                                              
00:03 +12: test/subscription_test.dart: registerSubscriptionDependencies wires store + service with injection honored                                                                                  
00:03 +13: test/subscription_test.dart: registerSubscriptionDependencies wires store + service with injection honored                                                                                  
00:03 +13: loading test/tdd/001-subscription-port/u2_test.dart                                                                                                                                         
00:03 +13: test/tdd/001-subscription-port/u2_test.dart: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                      
00:03 +14: test/tdd/001-subscription-port/u2_test.dart: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                      
00:03 +14: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:03 +14: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:03 +15: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:03 +15: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: cabd4435ca4c999c331a049df90f3e9e3f5ab280b547f56c0bca63d75eb46b76
- hash: 80c760e03fdacd353911bc7f77f4e3437ec5b37af068c17ad0203af8231d7a18

## Cycle: U3 (error)

- behavior: U3
- kind: error
- outcome: compile-error
- criterion: FR-003, SubscriptionService.finishPurchase
- test: test/
- command: `/Users/arrrrny/.local/bin/zfa tdd verify-red U3 --feature 001-subscription-port --project /Users/arrrrny/Developer/zuraffa_subscriptions`
- exit: 1
- at: 2026-09-09T18:55:38.333542Z
- output:
```
zfa tdd verify-red: behavior U3
   feature: 001-subscription-port
   test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
   command: dart test {file} --plain-name "{name}"
   runner exit: 1
   classification: compile-error
verify-red: behavior=U3 classification=compile-error certified=false feature=001-subscription-port

zfa tdd verify-red: classification compile-error — fix the compile error in the test or its subject, then re-run `zfa tdd verify-red <behavior-id>`
   no evidence written
```

- schema: 1
- prev-hash: bb3f937ebb91c9e203b339f39106386f507ab4a4726930858a8012932f16266d
- hash: 6469420896f60518c796abe0be8c5afbea39382ccf2d94c16f69112462059551

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T18:56:04.760098Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:02 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 1305066844c296031a574aa1cf065c7a2ceaf3375e8b612671b585ea81785123
- hash: 9dc7cfe6945bffb11cde434c72621d3834e0b3176e18f19bc8a38b43acde3082

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: f2c955dca9f164c66fbeda5b6c39c0f57c3ffc7aa3592227b1d931b65d93adfc
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 0
- at: 2026-09-09T18:56:14.673717Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:04 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:04 +1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 64281c0f9e4f4f74f0240875b8d50f9d321235571850d5ef3a0b4f3b2301e41c
- hash: c7e24fd88b555b3b15a888432bbccf284d8a310b1dec917e520d1cb86f8eb0b7

## Cycle: U3 (error)

- behavior: U3
- kind: error
- outcome: compile-error
- criterion: FR-003, SubscriptionService.finishPurchase
- test: test/
- command: `/Users/arrrrny/.local/bin/zfa tdd verify-red U3 --feature 001-subscription-port --project /Users/arrrrny/Developer/zuraffa_subscriptions`
- exit: 1
- at: 2026-09-09T18:56:19.391143Z
- output:
```
zfa tdd verify-red: behavior U3
   feature: 001-subscription-port
   test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
   command: dart test {file} --plain-name "{name}"
   runner exit: 1
   classification: compile-error
verify-red: behavior=U3 classification=compile-error certified=false feature=001-subscription-port

zfa tdd verify-red: classification compile-error — fix the compile error in the test or its subject, then re-run `zfa tdd verify-red <behavior-id>`
   no evidence written
```

- schema: 1
- prev-hash: 6469420896f60518c796abe0be8c5afbea39382ccf2d94c16f69112462059551
- hash: cfc12cb5067b05cf0df004f6dff4e92927667005bf5e0ab1a75370305f131e17

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T18:59:17.579414Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:03 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 9dc7cfe6945bffb11cde434c72621d3834e0b3176e18f19bc8a38b43acde3082
- hash: e947478d76fc4d098a1a549e2d198960b518b26a71f8a2a007120106e8abd518

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: f2c955dca9f164c66fbeda5b6c39c0f57c3ffc7aa3592227b1d931b65d93adfc
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 0
- at: 2026-09-09T18:59:26.453717Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:03 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:03 +1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: c7e24fd88b555b3b15a888432bbccf284d8a310b1dec917e520d1cb86f8eb0b7
- hash: b30f1b01e4ca475d3bbd16f65386e5f54d43f965d283d5a9ac3a97335dd623d9

## Cycle: U3 (red)

- behavior: U3
- kind: red
- classification: assertionFailure
- subject-hash: a60c94e33e959d377afa44ff73feafc29666846346b9e79f4ec817fb3261f674
- criterion: FR-003, SubscriptionService.finishPurchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart --plain-name "`SubscriptionService.finishPurchase` MUST acknowledge via the"`
- exit: 1
- at: 2026-09-09T18:59:30.774764Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:02 +0 -1: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the [E]                                                                    
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: provide a representative argument for subject_u3 (declared param 0: StorePurchase)>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u3_test.dart 36:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart -p vm --plain-name 'U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the'

00:02 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: cfc12cb5067b05cf0df004f6dff4e92927667005bf5e0ab1a75370305f131e17
- hash: e7e1ec7da56cd1889ca7f539b52f7293279dcfa0caf8cdef630afeb9da224219

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T18:59:56.981491Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:03 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:03 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: e947478d76fc4d098a1a549e2d198960b518b26a71f8a2a007120106e8abd518
- hash: 77102767715d02173356e2174580be5da9a362432e5061595759d5356d9fa9ca

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: f2c955dca9f164c66fbeda5b6c39c0f57c3ffc7aa3592227b1d931b65d93adfc
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 0
- at: 2026-09-09T19:00:15.112228Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:08 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:09 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:09 +1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:09 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: b30f1b01e4ca475d3bbd16f65386e5f54d43f965d283d5a9ac3a97335dd623d9
- hash: dd4f430d8f919bc608d634402cc4cade777db5bab2fd275fa1d9dd6cb6cc13f9

## Cycle: U3 (green)

- behavior: U3
- kind: green
- subject-hash: 8ccb0064949d84494b5791f472756e39e1f274581ddf5ff73ca16f0a1e2dcb8b
- criterion: FR-003, SubscriptionService.finishPurchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart --plain-name "`SubscriptionService.finishPurchase` MUST acknowledge via the"`
- exit: 0
- at: 2026-09-09T19:00:26.627597Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:08 +0: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:08 +1: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:08 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: e7e1ec7da56cd1889ca7f539b52f7293279dcfa0caf8cdef630afeb9da224219
- hash: 3016b9fa6efcba238efc8a47592fd76dd3fcec39bef6009ea3c046223684e54c

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:01:26.684152Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:09 +13: loading test/tdd/001-subscription-port/u2_test.dart                                                                                                                                         
00:09 +13: test/tdd/001-subscription-port/u2_test.dart: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                      
00:09 +14: test/tdd/001-subscription-port/u2_test.dart: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                      
00:09 +14: loading test/tdd/001-subscription-port/u3_test.dart                                                                                                                                         
00:09 +14: test/tdd/001-subscription-port/u3_test.dart: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                             
00:09 +15: test/tdd/001-subscription-port/u3_test.dart: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                             
00:09 +15: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:09 +15: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:09 +16: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:09 +16: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 80c760e03fdacd353911bc7f77f4e3437ec5b37af068c17ad0203af8231d7a18
- hash: ed33a9938fb855c3937faf8575feec43387fbfa68d37b8859c81b41eb66cfdf3

## Cycle: U4 (red)

- behavior: U4
- kind: red
- classification: assertionFailure
- subject-hash: abd183fefef64ab3bec0aa7c344d41289f42bd5877aaaffdea1a1f07aa6eb3d6
- criterion: FR-004, SubscriptionService.restoreFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart --plain-name "`SubscriptionService.restoreFor(userId)` MUST return the store's"`
- exit: 1
- at: 2026-09-09T19:01:33.958172Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:04 +0: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:04 +0 -1: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's [E]                                                                     
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u4 not implemented: restoreFor(String) -> List<StorePurchase>>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u4_test.dart 35:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart -p vm --plain-name 'U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store'\''s'

00:04 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: e13eec41458cd0410105bd073d5e33343af8747fdb9c7b12a28215fe17a09d52
- hash: eb4deecfda028a2212bdca2ac4e96d779d3d6f83cfb81832d2cce94359c05450

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T19:02:07.286679Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:05 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:05 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:05 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 77102767715d02173356e2174580be5da9a362432e5061595759d5356d9fa9ca
- hash: 6e6cf3ed9b4f60930536a50bc52867c1794f02fa7751d6d14e62e1a393d308d1

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: f2c955dca9f164c66fbeda5b6c39c0f57c3ffc7aa3592227b1d931b65d93adfc
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 0
- at: 2026-09-09T19:02:27.032752Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:07 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:07 +1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:07 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: dd4f430d8f919bc608d634402cc4cade777db5bab2fd275fa1d9dd6cb6cc13f9
- hash: b76b249b77a83239a93bcc59167103121c35b95f008eb9f9aba1ece94ef1aee7

## Cycle: U3 (green)

- behavior: U3
- kind: green
- subject-hash: 8ccb0064949d84494b5791f472756e39e1f274581ddf5ff73ca16f0a1e2dcb8b
- criterion: FR-003, SubscriptionService.finishPurchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart --plain-name "`SubscriptionService.finishPurchase` MUST acknowledge via the"`
- exit: 0
- at: 2026-09-09T19:02:43.005200Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:04 +0: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:04 +1: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 3016b9fa6efcba238efc8a47592fd76dd3fcec39bef6009ea3c046223684e54c
- hash: b306b437d173a49248705339c94b6821dc8f2d2c5aeb2150ea03e971a807bf02

## Cycle: U4 (green)

- behavior: U4
- kind: green
- subject-hash: e002c13d399257a7129d10acccc65a164e5af4ceef999a9d0aaca494810697c2
- criterion: FR-004, SubscriptionService.restoreFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart --plain-name "`SubscriptionService.restoreFor(userId)` MUST return the store's"`
- exit: 0
- at: 2026-09-09T19:02:49.852562Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:05 +0: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:05 +1: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:05 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: eb4deecfda028a2212bdca2ac4e96d779d3d6f83cfb81832d2cce94359c05450
- hash: c8ccaf03e8c594460c3e10835283278c62c7451e055889a0d9300264e3e8850c

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:03:58.334551Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:07 +14: test/tdd/001-subscription-port/u2_test.dart: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                      
00:08 +14: test/tdd/001-subscription-port/u2_test.dart: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                      
00:08 +15: test/tdd/001-subscription-port/u2_test.dart: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                      
00:08 +15: loading test/tdd/001-subscription-port/u3_test.dart                                                                                                                                         
00:08 +15: test/tdd/001-subscription-port/u3_test.dart: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                             
00:08 +16: test/tdd/001-subscription-port/u3_test.dart: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                             
00:08 +16: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:08 +16: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:08 +17: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:08 +17: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: ed33a9938fb855c3937faf8575feec43387fbfa68d37b8859c81b41eb66cfdf3
- hash: 6b2221405810c96627d14d8eb9f79e31940834ed6e2de860bd415f7174982057

## Cycle: U5 (red)

- behavior: U5
- kind: red
- classification: assertionFailure
- subject-hash: ceabfb73e52651a1380a9f720a184d4ca3cf89aad3581bda8cad21acc31dcf1a
- criterion: FR-005, SubscriptionService.entitlementsFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart --plain-name "Entitlement state derivation against the injectable clock MUST"`
- exit: 1
- at: 2026-09-09T19:04:05.328996Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:03 +0: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:03 +0 -1: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST [E]                                                                  
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u5 not implemented: entitlementsFor(String) -> List<Entitlement>>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u5_test.dart 35:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart -p vm --plain-name 'U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST'

00:03 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: 889eeecb61cc08bc00b0f3a0a5a86fd496881c7d68f89c9677d969ab43a78473
- hash: ae0a3664c61f9b93bd6885019d4d6bdcbed078e656eaa2c89195b0a632ac179f

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T19:04:58.254663Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:09 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:09 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:09 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 6e6cf3ed9b4f60930536a50bc52867c1794f02fa7751d6d14e62e1a393d308d1
- hash: 2b6b6e6f54238c3d5fa59e47064bc76919c1f8e0e5c5e3ed96e04720be704089

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: f2c955dca9f164c66fbeda5b6c39c0f57c3ffc7aa3592227b1d931b65d93adfc
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 0
- at: 2026-09-09T19:05:16.515997Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:05 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:05 +1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:05 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: b76b249b77a83239a93bcc59167103121c35b95f008eb9f9aba1ece94ef1aee7
- hash: 6fbabad8555697f109b739e266e7b72022c16c53c2cba160b1a4d36c9201f34f

## Cycle: U3 (green)

- behavior: U3
- kind: green
- subject-hash: 8ccb0064949d84494b5791f472756e39e1f274581ddf5ff73ca16f0a1e2dcb8b
- criterion: FR-003, SubscriptionService.finishPurchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart --plain-name "`SubscriptionService.finishPurchase` MUST acknowledge via the"`
- exit: 0
- at: 2026-09-09T19:05:32.106109Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:05 +0: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:05 +1: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:05 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: b306b437d173a49248705339c94b6821dc8f2d2c5aeb2150ea03e971a807bf02
- hash: 490a8fa7aeb043bf3fd98dff5824d12a073a24c786957206fbe793f0525155e5

## Cycle: U4 (error)

- behavior: U4
- kind: error
- outcome: compile-error
- criterion: FR-004, SubscriptionService.restoreFor
- test: test/
- command: `/Users/arrrrny/.local/bin/zfa tdd verify-red U4 --feature 001-subscription-port --project /Users/arrrrny/Developer/zuraffa_subscriptions`
- exit: 1
- at: 2026-09-09T19:05:39.729488Z
- output:
```
zfa tdd verify-red: behavior U4
   feature: 001-subscription-port
   test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart
   command: dart test {file} --plain-name "{name}"
   runner exit: 1
   classification: compile-error
verify-red: behavior=U4 classification=compile-error certified=false feature=001-subscription-port

zfa tdd verify-red: classification compile-error — fix the compile error in the test or its subject, then re-run `zfa tdd verify-red <behavior-id>`
   no evidence written
```

- schema: 1
- prev-hash: c8ccaf03e8c594460c3e10835283278c62c7451e055889a0d9300264e3e8850c
- hash: 5d96b8b7d323ac1fb5e0f3116ef557978050bcd0cbdd45cc8a4ac7ee654d286d

## Cycle: U1 (error)

- behavior: U1
- kind: error
- outcome: compile-error
- criterion: FR-001, SubscriptionService.products
- test: test/
- command: `/Users/arrrrny/.local/bin/zfa tdd verify-red U1 --feature 001-subscription-port --project /Users/arrrrny/Developer/zuraffa_subscriptions`
- exit: 1
- at: 2026-09-09T19:05:49.407896Z
- output:
```
zfa tdd verify-red: behavior U1
   feature: 001-subscription-port
   test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
   command: dart test {file} --plain-name "{name}"
   runner exit: 1
   classification: compile-error
verify-red: behavior=U1 classification=compile-error certified=false feature=001-subscription-port

zfa tdd verify-red: classification compile-error — fix the compile error in the test or its subject, then re-run `zfa tdd verify-red <behavior-id>`
   no evidence written
```

- schema: 1
- prev-hash: 2b6b6e6f54238c3d5fa59e47064bc76919c1f8e0e5c5e3ed96e04720be704089
- hash: 7e04c6a4087a6d9608bb89eb22ecf0f70923c30783f0a2324d9cacf783a1c8b1

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T19:07:16.156853Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:03 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 7e04c6a4087a6d9608bb89eb22ecf0f70923c30783f0a2324d9cacf783a1c8b1
- hash: ca17ee113227531b41809de63e55248b3a79b9d666ac4c6f983207d30c588a54

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: f2c955dca9f164c66fbeda5b6c39c0f57c3ffc7aa3592227b1d931b65d93adfc
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 0
- at: 2026-09-09T19:07:28.323711Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:04 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:04 +1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 6fbabad8555697f109b739e266e7b72022c16c53c2cba160b1a4d36c9201f34f
- hash: 519aef6786e8b5f10ed606f1d4281bb5f138ad46a2d92f28f45f1482b407b64c

## Cycle: U3 (green)

- behavior: U3
- kind: green
- subject-hash: 8ccb0064949d84494b5791f472756e39e1f274581ddf5ff73ca16f0a1e2dcb8b
- criterion: FR-003, SubscriptionService.finishPurchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart --plain-name "`SubscriptionService.finishPurchase` MUST acknowledge via the"`
- exit: 0
- at: 2026-09-09T19:07:44.260302Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:06 +0: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:06 +1: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:06 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 490a8fa7aeb043bf3fd98dff5824d12a073a24c786957206fbe793f0525155e5
- hash: 06a50bc433e999af9738ebd9f3f74c5f8c92dc4a94097a34e2675109aab022ff

## Cycle: U4 (green)

- behavior: U4
- kind: green
- subject-hash: e002c13d399257a7129d10acccc65a164e5af4ceef999a9d0aaca494810697c2
- criterion: FR-004, SubscriptionService.restoreFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart --plain-name "`SubscriptionService.restoreFor(userId)` MUST return the store's"`
- exit: 0
- at: 2026-09-09T19:07:56.514424Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:04 +0: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:04 +1: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 5d96b8b7d323ac1fb5e0f3116ef557978050bcd0cbdd45cc8a4ac7ee654d286d
- hash: 6c882d87a0d06d05df0001f60cb6105c8fa3ab470b72e24f7cb9bc6ec54b92ee

## Cycle: U5 (green)

- behavior: U5
- kind: green
- subject-hash: 508b3581a7e6d2c95e1fbdc14c438dd0fe43ea208b1ff85569f1989e1909eead
- criterion: FR-005, SubscriptionService.entitlementsFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart --plain-name "Entitlement state derivation against the injectable clock MUST"`
- exit: 0
- at: 2026-09-09T19:08:03.123675Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:04 +0: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:04 +1: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: ae0a3664c61f9b93bd6885019d4d6bdcbed078e656eaa2c89195b0a632ac179f
- hash: be5a10f539f5f0dc643ab8331ff72d18d9f07f3d41d0bba2e4ffd9e2c7686094

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:08:58.366546Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:08 +15: loading test/tdd/001-subscription-port/u5_test.dart                                                                                                                                         
00:08 +15: test/tdd/001-subscription-port/u5_test.dart: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                           
00:08 +16: test/tdd/001-subscription-port/u5_test.dart: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                           
00:08 +16: loading test/tdd/001-subscription-port/u3_test.dart                                                                                                                                         
00:08 +16: test/tdd/001-subscription-port/u3_test.dart: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                             
00:08 +17: test/tdd/001-subscription-port/u3_test.dart: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                             
00:08 +17: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:08 +17: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:08 +18: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:08 +18: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 6b2221405810c96627d14d8eb9f79e31940834ed6e2de860bd415f7174982057
- hash: 88d9d9f8d0e3df5610c006c4a8c361d8ec0413d6640cb7900dc9981f2a4a9149

## Cycle: U6 (red)

- behavior: U6
- kind: red
- classification: assertionFailure
- subject-hash: a367c8494d124d4b4774d6b2dffb9db4bda2c372b1711fb9032acf67818a8ad6
- criterion: FR-006, SubscriptionService.hasEntitlement
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart --plain-name "The `PurchaseState` enum MUST gain a `revoked` value and a store"`
- exit: 1
- at: 2026-09-09T19:09:03.728047Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:03 +0: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                        
00:03 +0 -1: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store [E]                                                                 
  Expected: <Instance of 'bool'>
    Actual: UnimplementedError:<UnimplementedError: subject_u6 not implemented: hasEntitlement(String, String) -> bool>
     Which: is not an instance of 'bool'
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u6_test.dart 29:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart -p vm --plain-name 'U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store'

00:03 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: 1c120bb9a108106d5d590f13f2aa0735f798e713ece448cabfb8f523e9b1d92b
- hash: 23f2460d82e91827ebc6326b90504a799cb06f2f1042847fdf17b1528ff83806

## Cycle: U6 (green)

- behavior: U6
- kind: green
- subject-hash: b06dbefb47b35a32534dca206ecc488f34a55826b58e20b56bfee3784992a280
- criterion: FR-006, SubscriptionService.hasEntitlement
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart --plain-name "The `PurchaseState` enum MUST gain a `revoked` value and a store"`
- exit: 0
- at: 2026-09-09T19:09:17.068244Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:01 +0: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                        
00:01 +1: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                        
00:01 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/.local/bin/zfa tdd func U6 --feature 001-subscription-port
    exit: 0
    purpose: scaffold the plain-function function for behavior U6 from its description
  - step: /Users/arrrrny/.local/bin/zfa build
    exit: 0
    purpose: build generated code for behavior U6
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 23f2460d82e91827ebc6326b90504a799cb06f2f1042847fdf17b1528ff83806
- hash: 1bd4cbd5ae6718cddfc16c94818550cc8268b3ba0473a83fb75d6cc0a58e1b7d

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:10:07.141310Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:08 +16: test/tdd/001-subscription-port/u6_test.dart: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                          
00:08 +17: test/tdd/001-subscription-port/u6_test.dart: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                          
00:09 +17: test/tdd/001-subscription-port/u6_test.dart: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                          
00:09 +17: loading test/tdd/001-subscription-port/u3_test.dart                                                                                                                                         
00:09 +17: test/tdd/001-subscription-port/u3_test.dart: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                             
00:09 +18: test/tdd/001-subscription-port/u3_test.dart: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                             
00:09 +18: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:09 +18: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:09 +19: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:09 +19: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 88d9d9f8d0e3df5610c006c4a8c361d8ec0413d6640cb7900dc9981f2a4a9149
- hash: 213fcb7e84df1fa61e072f5c02cc5e1feb0c9627a1f071aad7cd0c80567da573

## Cycle: U7 (red)

- behavior: U7
- kind: red
- classification: assertionFailure
- subject-hash: 20e3039e1b491cbdc968debb42f638f74870cef56f2baa87bd8660b7603b814b
- criterion: FR-007, SubscriptionException.code
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart --plain-name "Store failures MUST surface as the typed"`
- exit: 1
- at: 2026-09-09T19:10:17.912629Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:07 +0: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                                                                        
00:07 +0 -1: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed [E]                                                                                                 
  Expected: <Instance of 'String'>
    Actual: UnimplementedError:<UnimplementedError: subject_u7 not implemented: code() -> String>
     Which: is not an instance of 'String'
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u7_test.dart 29:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart -p vm --plain-name 'U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed'

00:07 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: 0159cabff9fcba20540ec4edd319cbd257d72431bab631e114b1f455971a0c42
- hash: e9c10341bd0564f0f17e015add5776cafc9b5e4513ce833a2c94763bf90f02a6

## Cycle: U7 (green)

- behavior: U7
- kind: green
- subject-hash: d7fb80afa195259195aa3cfa9c2655da64dc4a28b2a25c76640276c6bdb84b44
- criterion: FR-007, SubscriptionException.code
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart --plain-name "Store failures MUST surface as the typed"`
- exit: 0
- at: 2026-09-09T19:10:45.461013Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:01 +0: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                                                                        
00:01 +1: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                                                                        
00:01 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/.local/bin/zfa tdd func U7 --feature 001-subscription-port
    exit: 0
    purpose: scaffold the plain-function function for behavior U7 from its description
  - step: /Users/arrrrny/.local/bin/zfa build
    exit: 0
    purpose: build generated code for behavior U7
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: e9c10341bd0564f0f17e015add5776cafc9b5e4513ce833a2c94763bf90f02a6
- hash: 2103565224749bae77800b892414b97aa967b63cab77c9d20ef1b452418429fc

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:11:33.675200Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:04 +17: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:04 +18: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:04 +18: loading test/tdd/001-subscription-port/u3_test.dart                                                                                                                                         
00:04 +18: test/tdd/001-subscription-port/u3_test.dart: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                             
00:04 +19: test/tdd/001-subscription-port/u3_test.dart: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                             
00:05 +19: test/tdd/001-subscription-port/u3_test.dart: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                             
00:05 +19: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:05 +19: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:05 +20: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:05 +20: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 213fcb7e84df1fa61e072f5c02cc5e1feb0c9627a1f071aad7cd0c80567da573
- hash: 7bea53d1bab2253b7d20097e6f026b85870236309a504b58b4722e2b869589af

## Cycle: U8 (red)

- behavior: U8
- kind: red
- classification: assertionFailure
- subject-hash: ff536eb8885b400a803bb46d0dd848dd46276ea9377720e51f8b597c2e89b43c
- criterion: FR-008, SubscriptionService.snapshotFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart --plain-name "`SubscriptionService.snapshotFor(userId)` MUST return a snapshot"`
- exit: 1
- at: 2026-09-09T19:11:39.327301Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:03 +0: U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot                                                                           
00:04 +0 -1: U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot [E]                                                                    
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u8 not implemented: snapshotFor(String) -> EntitlementSnapshot>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u8_test.dart 35:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart -p vm --plain-name 'U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot'

00:04 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: 9c0658c4696540499fdf223a7611f300c80b2f06488aaeab465299db2aff4e23
- hash: 7f63289333bcc467c7e8b496eecc38e3424c258dbbc918b98b82a7f78b80816d

## Cycle: U1 (red)

- behavior: U1
- kind: red
- classification: assertionFailure
- subject-hash: 38b1718461c1ded93e69e34433f8ceebb30b61fbfa7d17738a8c69f03da395b1
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 1
- at: 2026-09-09T19:16:11.172192Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:02 +0 -1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog [E]                                                                           
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: provide a representative argument for subject_u1 (declared param 0: List<String>)>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u1_test.dart 36:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart -p vm --plain-name 'U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog'

00:02 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: ca17ee113227531b41809de63e55248b3a79b9d666ac4c6f983207d30c588a54
- hash: 13105ed853886fc53e4c32645c8d7ec164925f4864e341887fc41714b86d452b

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T19:17:29.719146Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:10 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:10 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:10 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:10 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 13105ed853886fc53e4c32645c8d7ec164925f4864e341887fc41714b86d452b
- hash: 224ba0a9b718b6004a95a951e875032d565190b7405e274b95fb6d1c2c8807f2

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:17:48.432826Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:03 +9: test/subscription_test.dart: state derivation against the clock past the grace window: expired                                                                                               
00:03 +10: test/subscription_test.dart: state derivation against the clock past the grace window: expired                                                                                              
00:03 +10: test/subscription_test.dart: gate checks + snapshot hasEntitlement follows state derivation                                                                                                 
00:03 +11: test/subscription_test.dart: gate checks + snapshot hasEntitlement follows state derivation                                                                                                 
00:03 +11: test/subscription_test.dart: gate checks + snapshot snapshotFor carries the derived entitlements and the clock                                                                              
00:03 +12: test/subscription_test.dart: gate checks + snapshot snapshotFor carries the derived entitlements and the clock                                                                              
00:03 +12: test/subscription_test.dart: registerSubscriptionDependencies wires store + service with injection honored                                                                                  
00:03 +13: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:03 +14: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:03 +14: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 7bea53d1bab2253b7d20097e6f026b85870236309a504b58b4722e2b869589af
- hash: a209b97444f252d9512ceaeaf7c55a42cf405ff4b84704e4862d4cc4b98b9d66

## Cycle: U2 (red)

- behavior: U2
- kind: red
- classification: assertionFailure
- subject-hash: d38bce8a1309411d647d5db73845dedb884fc98a2c4236d09f75372ed2ae67b7
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 1
- at: 2026-09-09T19:17:51.939722Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:02 +0 -1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store [E]                                                                             
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: provide a representative argument for subject_u2 (declared param 0: PurchaseRequest)>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u2_test.dart 36:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart -p vm --plain-name 'U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store'

00:02 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: 519aef6786e8b5f10ed606f1d4281bb5f138ad46a2d92f28f45f1482b407b64c
- hash: 4df40d257f7eb01e719e7e625a09108c1ca4b70f6b89bf90c80c671490ebc1c5

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T19:18:13.932255Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:03 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 224ba0a9b718b6004a95a951e875032d565190b7405e274b95fb6d1c2c8807f2
- hash: 9817c99824950d9b9d55dc05f510df051d554427c18b5f24aad8e80437c9b6a9

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: f2c955dca9f164c66fbeda5b6c39c0f57c3ffc7aa3592227b1d931b65d93adfc
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 0
- at: 2026-09-09T19:18:19.815028Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:04 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:04 +1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 4df40d257f7eb01e719e7e625a09108c1ca4b70f6b89bf90c80c671490ebc1c5
- hash: 0dbacd9a5faa442227c6da80971e1e1227e4105caf734952b3c69689ad5fada4

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:19:04.894354Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:03 +12: test/subscription_test.dart: registerSubscriptionDependencies wires store + service with injection honored                                                                                  
00:03 +13: test/subscription_test.dart: registerSubscriptionDependencies wires store + service with injection honored                                                                                  
00:04 +13: test/subscription_test.dart: registerSubscriptionDependencies wires store + service with injection honored                                                                                  
00:04 +13: loading test/tdd/001-subscription-port/u2_test.dart                                                                                                                                         
00:04 +13: test/tdd/001-subscription-port/u2_test.dart: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                      
00:04 +14: test/tdd/001-subscription-port/u2_test.dart: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                      
00:04 +14: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:04 +14: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:04 +15: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:04 +15: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: a209b97444f252d9512ceaeaf7c55a42cf405ff4b84704e4862d4cc4b98b9d66
- hash: 0c4840dfb215361871aef12e02aea636d751f0a70dd83fecbc614a30ab198afc

## Cycle: U3 (red)

- behavior: U3
- kind: red
- classification: assertionFailure
- subject-hash: a60c94e33e959d377afa44ff73feafc29666846346b9e79f4ec817fb3261f674
- criterion: FR-003, SubscriptionService.finishPurchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart --plain-name "`SubscriptionService.finishPurchase` MUST acknowledge via the"`
- exit: 1
- at: 2026-09-09T19:19:08.831749Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:02 +0 -1: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the [E]                                                                    
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: provide a representative argument for subject_u3 (declared param 0: StorePurchase)>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u3_test.dart 36:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart -p vm --plain-name 'U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the'

00:02 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: 06a50bc433e999af9738ebd9f3f74c5f8c92dc4a94097a34e2675109aab022ff
- hash: 387ac54bdcd6dd836bb75ef12857be437451abb9eea4d80bf858343dd2bdce17

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T19:19:33.834884Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:04 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:04 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 9817c99824950d9b9d55dc05f510df051d554427c18b5f24aad8e80437c9b6a9
- hash: 2be7a604a258d373b9b2305508b4f5e030e296844199b416bcbeb33fa4803c87

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: f2c955dca9f164c66fbeda5b6c39c0f57c3ffc7aa3592227b1d931b65d93adfc
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 0
- at: 2026-09-09T19:19:48.833986Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:05 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:05 +1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:05 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 0dbacd9a5faa442227c6da80971e1e1227e4105caf734952b3c69689ad5fada4
- hash: 40e864be3561575c577c14679a7a45d2db4fb8e225b3348e24df41adb71667e0

## Cycle: U3 (green)

- behavior: U3
- kind: green
- subject-hash: 8ccb0064949d84494b5791f472756e39e1f274581ddf5ff73ca16f0a1e2dcb8b
- criterion: FR-003, SubscriptionService.finishPurchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart --plain-name "`SubscriptionService.finishPurchase` MUST acknowledge via the"`
- exit: 0
- at: 2026-09-09T19:19:55.217226Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:04 +0: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:04 +1: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 387ac54bdcd6dd836bb75ef12857be437451abb9eea4d80bf858343dd2bdce17
- hash: 7ae1fe55426ed20ba93d570b2a2bb880b294c96a32f1cb2ef7b2e7240fce54b0

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:20:36.813741Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:04 +13: loading test/tdd/001-subscription-port/u2_test.dart                                                                                                                                         
00:04 +13: test/tdd/001-subscription-port/u2_test.dart: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                      
00:04 +14: test/tdd/001-subscription-port/u2_test.dart: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                      
00:04 +14: loading test/tdd/001-subscription-port/u3_test.dart                                                                                                                                         
00:04 +14: test/tdd/001-subscription-port/u3_test.dart: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                             
00:04 +15: test/tdd/001-subscription-port/u3_test.dart: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                             
00:04 +15: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:04 +15: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:04 +16: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:04 +16: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 0c4840dfb215361871aef12e02aea636d751f0a70dd83fecbc614a30ab198afc
- hash: c777eea9bb28884587bbfb44444bae06fab159e4c97c2c092485d20f1ee17ca7

## Cycle: U4 (red)

- behavior: U4
- kind: red
- classification: assertionFailure
- subject-hash: abd183fefef64ab3bec0aa7c344d41289f42bd5877aaaffdea1a1f07aa6eb3d6
- criterion: FR-004, SubscriptionService.restoreFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart --plain-name "`SubscriptionService.restoreFor(userId)` MUST return the store's"`
- exit: 1
- at: 2026-09-09T19:20:42.661051Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:04 +0: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:04 +0 -1: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's [E]                                                                     
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u4 not implemented: restoreFor(String) -> List<StorePurchase>>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u4_test.dart 35:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart -p vm --plain-name 'U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store'\''s'

00:04 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: 6c882d87a0d06d05df0001f60cb6105c8fa3ab470b72e24f7cb9bc6ec54b92ee
- hash: 2097b87049d9aa90c7903079a56b38dbefab9e3f2701022cc9713dd0c91ca8d4

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T19:21:05.258995Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:02 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 2be7a604a258d373b9b2305508b4f5e030e296844199b416bcbeb33fa4803c87
- hash: 0c978d8b2cfb8bdf22b3dc1be4fa14fa9efe2630e73d091c4e68d49aecc2c899

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: f2c955dca9f164c66fbeda5b6c39c0f57c3ffc7aa3592227b1d931b65d93adfc
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 0
- at: 2026-09-09T19:21:12.982891Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:02 +1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 40e864be3561575c577c14679a7a45d2db4fb8e225b3348e24df41adb71667e0
- hash: ec0dc21531253474c5226e6f7b90cc67f998b4e423dbb814304ade6eafe4f3e0

## Cycle: U3 (green)

- behavior: U3
- kind: green
- subject-hash: 8ccb0064949d84494b5791f472756e39e1f274581ddf5ff73ca16f0a1e2dcb8b
- criterion: FR-003, SubscriptionService.finishPurchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart --plain-name "`SubscriptionService.finishPurchase` MUST acknowledge via the"`
- exit: 0
- at: 2026-09-09T19:21:19.965710Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:02 +1: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 7ae1fe55426ed20ba93d570b2a2bb880b294c96a32f1cb2ef7b2e7240fce54b0
- hash: 5eb7b2dc69c765878c69a8a3aafcc657ee2b29bd11fae05f543981d05e6c1bef

## Cycle: U4 (green)

- behavior: U4
- kind: green
- subject-hash: e002c13d399257a7129d10acccc65a164e5af4ceef999a9d0aaca494810697c2
- criterion: FR-004, SubscriptionService.restoreFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart --plain-name "`SubscriptionService.restoreFor(userId)` MUST return the store's"`
- exit: 0
- at: 2026-09-09T19:21:23.514308Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:02 +0: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:02 +1: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 2097b87049d9aa90c7903079a56b38dbefab9e3f2701022cc9713dd0c91ca8d4
- hash: c805e079dc9c82b502961f50277d25b8d9c762b6630eb8972a1aa73c584ab32b

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:21:48.070509Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:02 +14: loading test/tdd/001-subscription-port/u2_test.dart                                                                                                                                         
00:02 +14: test/tdd/001-subscription-port/u2_test.dart: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                      
00:02 +15: test/tdd/001-subscription-port/u2_test.dart: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                      
00:02 +15: loading test/tdd/001-subscription-port/u3_test.dart                                                                                                                                         
00:02 +15: test/tdd/001-subscription-port/u3_test.dart: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                             
00:02 +16: test/tdd/001-subscription-port/u3_test.dart: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                             
00:02 +16: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:02 +16: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:02 +17: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:02 +17: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: c777eea9bb28884587bbfb44444bae06fab159e4c97c2c092485d20f1ee17ca7
- hash: 3d20009f4f6d7f4ecae7a313497f54a547ab6e348e8e7f0bb1de3e73983c924b

## Cycle: U5 (red)

- behavior: U5
- kind: red
- classification: assertionFailure
- subject-hash: ceabfb73e52651a1380a9f720a184d4ca3cf89aad3581bda8cad21acc31dcf1a
- criterion: FR-005, SubscriptionService.entitlementsFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart --plain-name "Entitlement state derivation against the injectable clock MUST"`
- exit: 1
- at: 2026-09-09T19:21:52.930411Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:03 +0: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:03 +0 -1: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST [E]                                                                  
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u5 not implemented: entitlementsFor(String) -> List<Entitlement>>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u5_test.dart 35:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart -p vm --plain-name 'U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST'

00:03 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: be5a10f539f5f0dc643ab8331ff72d18d9f07f3d41d0bba2e4ffd9e2c7686094
- hash: d63367aa41013f04d91e0ff9b5bbbb9ca72cc42e251d429dc1602502d3603bdc

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T19:22:26.594876Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:03 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 0c978d8b2cfb8bdf22b3dc1be4fa14fa9efe2630e73d091c4e68d49aecc2c899
- hash: 007a4aac53f9d60f0a717cdbe9f00b08c9748844cced24c66ce697e81ce8b7d4

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: f2c955dca9f164c66fbeda5b6c39c0f57c3ffc7aa3592227b1d931b65d93adfc
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 0
- at: 2026-09-09T19:22:34.901917Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:02 +1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: ec0dc21531253474c5226e6f7b90cc67f998b4e423dbb814304ade6eafe4f3e0
- hash: f0c7f4bc5506296620474cc7a80743d43ef8cef7601cb51bf24850641ee23289

## Cycle: U3 (green)

- behavior: U3
- kind: green
- subject-hash: 8ccb0064949d84494b5791f472756e39e1f274581ddf5ff73ca16f0a1e2dcb8b
- criterion: FR-003, SubscriptionService.finishPurchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart --plain-name "`SubscriptionService.finishPurchase` MUST acknowledge via the"`
- exit: 0
- at: 2026-09-09T19:22:42.732019Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:02 +1: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 5eb7b2dc69c765878c69a8a3aafcc657ee2b29bd11fae05f543981d05e6c1bef
- hash: 98b8cdedaa59cc58ada61df3baf9ab40a71f284e0d52b107b32167b95974ef9f

## Cycle: U4 (green)

- behavior: U4
- kind: green
- subject-hash: e002c13d399257a7129d10acccc65a164e5af4ceef999a9d0aaca494810697c2
- criterion: FR-004, SubscriptionService.restoreFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart --plain-name "`SubscriptionService.restoreFor(userId)` MUST return the store's"`
- exit: 0
- at: 2026-09-09T19:22:50.707656Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:02 +0: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:02 +1: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: c805e079dc9c82b502961f50277d25b8d9c762b6630eb8972a1aa73c584ab32b
- hash: 141fcf9a91ae63c5ffada252a48e371882757d32dc47beb5c7e2e4b3e1d0ff80

## Cycle: U5 (green)

- behavior: U5
- kind: green
- subject-hash: 508b3581a7e6d2c95e1fbdc14c438dd0fe43ea208b1ff85569f1989e1909eead
- criterion: FR-005, SubscriptionService.entitlementsFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart --plain-name "Entitlement state derivation against the injectable clock MUST"`
- exit: 0
- at: 2026-09-09T19:22:55.237542Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:03 +0: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:03 +1: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: d63367aa41013f04d91e0ff9b5bbbb9ca72cc42e251d429dc1602502d3603bdc
- hash: ffe9f683f8775579bd660bdbf8b6d089f6c536654d62b00f533d06154b93c69a

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:23:36.708339Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:04 +15: test/tdd/001-subscription-port/u5_test.dart: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                           
00:04 +16: test/tdd/001-subscription-port/u5_test.dart: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                           
00:04 +16: loading test/tdd/001-subscription-port/u3_test.dart                                                                                                                                         
00:04 +16: test/tdd/001-subscription-port/u3_test.dart: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                             
00:04 +17: test/tdd/001-subscription-port/u3_test.dart: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                             
00:05 +17: test/tdd/001-subscription-port/u3_test.dart: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                             
00:05 +17: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:05 +17: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:05 +18: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:05 +18: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 3d20009f4f6d7f4ecae7a313497f54a547ab6e348e8e7f0bb1de3e73983c924b
- hash: 314fe21529a0c461da245f31e937a585ba554c5883230a01a2b3ed4b345f06ff

## Cycle: U6 (red)

- behavior: U6
- kind: red
- classification: assertionFailure
- subject-hash: 3d733ba05d6c06773751a002e41e70d7d6a2c4f47949288daf45669d84ad28fe
- criterion: FR-006
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart --plain-name "The `PurchaseState` enum MUST gain a `revoked` value and a store"`
- exit: 1
- at: 2026-09-09T19:23:41.675791Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:03 +0: U6 (FR-006) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                                                            
00:03 +0 -1: U6 (FR-006) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store [E]                                                                                                     
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u6 not implemented>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u6_test.dart 29:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart -p vm --plain-name 'U6 (FR-006) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store'

00:03 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: 1bd4cbd5ae6718cddfc16c94818550cc8268b3ba0473a83fb75d6cc0a58e1b7d
- hash: 949ebd4343531c49ae8cbba93ca221de1c079e718723e2221de07986d4abbc0f

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T19:24:17.273210Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:05 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:05 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:05 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 007a4aac53f9d60f0a717cdbe9f00b08c9748844cced24c66ce697e81ce8b7d4
- hash: 6a8f4f3d256683037412d954f8452bc8ca18d17ac9fa60ece5c0c862e076e2c5

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: f2c955dca9f164c66fbeda5b6c39c0f57c3ffc7aa3592227b1d931b65d93adfc
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 0
- at: 2026-09-09T19:24:30.237883Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:04 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:04 +1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:05 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: f0c7f4bc5506296620474cc7a80743d43ef8cef7601cb51bf24850641ee23289
- hash: 762e347f82ca3c13aac5dbdbcd806c8133fe7fa17658a2151c1b6bf16be1eae8

## Cycle: U3 (green)

- behavior: U3
- kind: green
- subject-hash: 8ccb0064949d84494b5791f472756e39e1f274581ddf5ff73ca16f0a1e2dcb8b
- criterion: FR-003, SubscriptionService.finishPurchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart --plain-name "`SubscriptionService.finishPurchase` MUST acknowledge via the"`
- exit: 0
- at: 2026-09-09T19:24:42.291975Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:03 +0: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:03 +1: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 98b8cdedaa59cc58ada61df3baf9ab40a71f284e0d52b107b32167b95974ef9f
- hash: 8f6864b5e7aab09a3b9d3b1b24fddcfe4c6ba81dff3578608b0c45f4e9bd13be

## Cycle: U4 (green)

- behavior: U4
- kind: green
- subject-hash: e002c13d399257a7129d10acccc65a164e5af4ceef999a9d0aaca494810697c2
- criterion: FR-004, SubscriptionService.restoreFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart --plain-name "`SubscriptionService.restoreFor(userId)` MUST return the store's"`
- exit: 0
- at: 2026-09-09T19:24:52.859969Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:04 +0: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:04 +1: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 141fcf9a91ae63c5ffada252a48e371882757d32dc47beb5c7e2e4b3e1d0ff80
- hash: 15b466c7d08d8713a29b58aad0946b63a7cb40fb05a4bbae444d6c6ca23c9352

## Cycle: U5 (green)

- behavior: U5
- kind: green
- subject-hash: 508b3581a7e6d2c95e1fbdc14c438dd0fe43ea208b1ff85569f1989e1909eead
- criterion: FR-005, SubscriptionService.entitlementsFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart --plain-name "Entitlement state derivation against the injectable clock MUST"`
- exit: 0
- at: 2026-09-09T19:25:05.656691Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:04 +0: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:04 +1: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: ffe9f683f8775579bd660bdbf8b6d089f6c536654d62b00f533d06154b93c69a
- hash: 1ff94da914d935348de7c5ed6ae79c66e2bc3f4b3cbd64aa13fb4689cb04208f

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T19:25:34.069724Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:03 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 6a8f4f3d256683037412d954f8452bc8ca18d17ac9fa60ece5c0c862e076e2c5
- hash: 08dbe5d214c3f2f37f6164ea995d6d0ee97e842680aa0db0ad9a449ea38d5a40

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: f2c955dca9f164c66fbeda5b6c39c0f57c3ffc7aa3592227b1d931b65d93adfc
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 0
- at: 2026-09-09T19:25:43.844868Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:03 +1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 762e347f82ca3c13aac5dbdbcd806c8133fe7fa17658a2151c1b6bf16be1eae8
- hash: 3cf68727729697b62acc7cdf09d4dcde08e9b42b1277161facc6a268c58a4bc5

## Cycle: U3 (green)

- behavior: U3
- kind: green
- subject-hash: 8ccb0064949d84494b5791f472756e39e1f274581ddf5ff73ca16f0a1e2dcb8b
- criterion: FR-003, SubscriptionService.finishPurchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart --plain-name "`SubscriptionService.finishPurchase` MUST acknowledge via the"`
- exit: 0
- at: 2026-09-09T19:25:52.888432Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:03 +0: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:03 +1: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 8f6864b5e7aab09a3b9d3b1b24fddcfe4c6ba81dff3578608b0c45f4e9bd13be
- hash: 1f7aec6d89b6e0745a4f6b158983cb400893025a24bbf8d22a040296a69e3560

## Cycle: U4 (green)

- behavior: U4
- kind: green
- subject-hash: e002c13d399257a7129d10acccc65a164e5af4ceef999a9d0aaca494810697c2
- criterion: FR-004, SubscriptionService.restoreFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart --plain-name "`SubscriptionService.restoreFor(userId)` MUST return the store's"`
- exit: 0
- at: 2026-09-09T19:26:02.098450Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:03 +1: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 15b466c7d08d8713a29b58aad0946b63a7cb40fb05a4bbae444d6c6ca23c9352
- hash: 246ef5591c9dbba5693aa07017b1aa0ca082c72b8276827c784e48cfcb2087a9

## Cycle: U5 (green)

- behavior: U5
- kind: green
- subject-hash: 508b3581a7e6d2c95e1fbdc14c438dd0fe43ea208b1ff85569f1989e1909eead
- criterion: FR-005, SubscriptionService.entitlementsFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart --plain-name "Entitlement state derivation against the injectable clock MUST"`
- exit: 0
- at: 2026-09-09T19:26:11.954606Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:03 +0: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:04 +0: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:04 +1: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 1ff94da914d935348de7c5ed6ae79c66e2bc3f4b3cbd64aa13fb4689cb04208f
- hash: 7a3c5b31463abaf22ff2d3856f2442b685619b85b2fb197586128fc65a6ef12d

## Cycle: U6 (green)

- behavior: U6
- kind: green
- subject-hash: 375e8b20147afa4dad01a3aa03d6d3ed772061def506941e4ce71f0cce09e539
- criterion: FR-006
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart --plain-name "The `PurchaseState` enum MUST gain a `revoked` value and a store"`
- exit: 0
- at: 2026-09-09T19:26:16.642067Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:03 +0: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                        
00:03 +1: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                        
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 949ebd4343531c49ae8cbba93ca221de1c079e718723e2221de07986d4abbc0f
- hash: 3eba110e3b08c23738cfbe5ff4c4d316d3c866c13d37ddfd67e4536d9684278b

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:26:52.259121Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:04 +16: loading test/tdd/001-subscription-port/u3_test.dart                                                                                                                                         
00:04 +16: test/tdd/001-subscription-port/u3_test.dart: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                             
00:04 +17: test/tdd/001-subscription-port/u3_test.dart: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                             
00:05 +17: loading test/tdd/001-subscription-port/u6_test.dart                                                                                                                                         
00:05 +17: test/tdd/001-subscription-port/u6_test.dart: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                          
00:05 +18: test/tdd/001-subscription-port/u6_test.dart: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                          
00:05 +18: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:05 +18: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:05 +19: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:05 +19: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 314fe21529a0c461da245f31e937a585ba554c5883230a01a2b3ed4b345f06ff
- hash: c9656a52489b3936493687707cf1bd26fe8e48d1df15c657dc44c5a120f9d976

## Cycle: U7 (red)

- behavior: U7
- kind: red
- classification: assertionFailure
- subject-hash: fe196ee430483ad17a6a2861e832ebdb11d5479a0d097cb39ff4d54a7d209bb6
- criterion: FR-007
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart --plain-name "Store failures MUST surface as the typed"`
- exit: 1
- at: 2026-09-09T19:26:56.067379Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:02 +0: U7 (FR-007) U7 — Store failures MUST surface as the typed                                                                                                                                    
00:02 +0 -1: U7 (FR-007) U7 — Store failures MUST surface as the typed [E]                                                                                                                             
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u7 not implemented>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u7_test.dart 29:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart -p vm --plain-name 'U7 (FR-007) U7 — Store failures MUST surface as the typed'

00:02 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: 2103565224749bae77800b892414b97aa967b63cab77c9d20ef1b452418429fc
- hash: f785dc9ba7d9f5a7c1303f95dcf6ef2a1b48183dc2c65a6fe3823fa43ac526b6

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T19:27:26.833717Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:03 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 08dbe5d214c3f2f37f6164ea995d6d0ee97e842680aa0db0ad9a449ea38d5a40
- hash: f10a21a7826d80275b4af6732db57ae53bb9ca5a53d238ff7f8224f6be0e79b6

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: f2c955dca9f164c66fbeda5b6c39c0f57c3ffc7aa3592227b1d931b65d93adfc
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 0
- at: 2026-09-09T19:27:40.734280Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:04 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:04 +1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 3cf68727729697b62acc7cdf09d4dcde08e9b42b1277161facc6a268c58a4bc5
- hash: e2b8499c88bbbd5b28a5e82f3b9641ed8f62bc2b24aa7d9a3cdb295f8a50af3e

## Cycle: U3 (green)

- behavior: U3
- kind: green
- subject-hash: 8ccb0064949d84494b5791f472756e39e1f274581ddf5ff73ca16f0a1e2dcb8b
- criterion: FR-003, SubscriptionService.finishPurchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart --plain-name "`SubscriptionService.finishPurchase` MUST acknowledge via the"`
- exit: 0
- at: 2026-09-09T19:27:54.480080Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:05 +0: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:05 +1: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:05 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 1f7aec6d89b6e0745a4f6b158983cb400893025a24bbf8d22a040296a69e3560
- hash: fac1ef2035262f7575306d893d64af01ab8fd088fd9a57fc4b2be62545b66c74

## Cycle: U4 (green)

- behavior: U4
- kind: green
- subject-hash: e002c13d399257a7129d10acccc65a164e5af4ceef999a9d0aaca494810697c2
- criterion: FR-004, SubscriptionService.restoreFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart --plain-name "`SubscriptionService.restoreFor(userId)` MUST return the store's"`
- exit: 0
- at: 2026-09-09T19:28:03.672160Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:03 +1: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 246ef5591c9dbba5693aa07017b1aa0ca082c72b8276827c784e48cfcb2087a9
- hash: 7f1adf94535f08c0262dd296a772c91c82f29a28fae802eda9d60dbf7e735418

## Cycle: U5 (green)

- behavior: U5
- kind: green
- subject-hash: 508b3581a7e6d2c95e1fbdc14c438dd0fe43ea208b1ff85569f1989e1909eead
- criterion: FR-005, SubscriptionService.entitlementsFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart --plain-name "Entitlement state derivation against the injectable clock MUST"`
- exit: 0
- at: 2026-09-09T19:28:12.017094Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:02 +0: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:02 +1: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 7a3c5b31463abaf22ff2d3856f2442b685619b85b2fb197586128fc65a6ef12d
- hash: 04b2a1022b4a8f4da2f6e2afbe74d7b7b68fe282eccac39a8b9b64c4e2187c65

## Cycle: U6 (green)

- behavior: U6
- kind: green
- subject-hash: 375e8b20147afa4dad01a3aa03d6d3ed772061def506941e4ce71f0cce09e539
- criterion: FR-006
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart --plain-name "The `PurchaseState` enum MUST gain a `revoked` value and a store"`
- exit: 0
- at: 2026-09-09T19:28:20.525518Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:02 +0: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                        
00:02 +1: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                        
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 3eba110e3b08c23738cfbe5ff4c4d316d3c866c13d37ddfd67e4536d9684278b
- hash: 58460b543a4d0c2dad5c49e498d72e93ff966ec111d269d7a6633ab269378b76

## Cycle: U7 (green)

- behavior: U7
- kind: green
- subject-hash: ce5fa723c2e9a88e933b14124f99d24eb222140a9415b4901e921100bc923539
- criterion: FR-007
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart --plain-name "Store failures MUST surface as the typed"`
- exit: 0
- at: 2026-09-09T19:28:24.946239Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:03 +0: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                                                                        
00:03 +1: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                                                                        
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: f785dc9ba7d9f5a7c1303f95dcf6ef2a1b48183dc2c65a6fe3823fa43ac526b6
- hash: daeef23ada83a5300a3fd1a5e739a12781e54ca69f83e356bc009fc8fdbdcfda

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:29:12.824117Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:05 +17: test/tdd/001-subscription-port/u6_test.dart: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                          
00:05 +18: test/tdd/001-subscription-port/u6_test.dart: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                          
00:05 +18: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:05 +18: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:05 +19: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:05 +19: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:05 +19: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:06 +19: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:06 +20: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:06 +20: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: c9656a52489b3936493687707cf1bd26fe8e48d1df15c657dc44c5a120f9d976
- hash: 8109f908244172cceb38827e394d3eb79ce5a13d999215c715a8ec3b80223752

## Cycle: U8 (red)

- behavior: U8
- kind: red
- classification: assertionFailure
- subject-hash: ff536eb8885b400a803bb46d0dd848dd46276ea9377720e51f8b597c2e89b43c
- criterion: FR-008, SubscriptionService.snapshotFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart --plain-name "`SubscriptionService.snapshotFor(userId)` MUST return a snapshot"`
- exit: 1
- at: 2026-09-09T19:29:17.777375Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:03 +0: U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot                                                                           
00:03 +0 -1: U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot [E]                                                                    
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u8 not implemented: snapshotFor(String) -> EntitlementSnapshot>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u8_test.dart 35:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart -p vm --plain-name 'U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot'

00:03 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: 7f63289333bcc467c7e8b496eecc38e3424c258dbbc918b98b82a7f78b80816d
- hash: bf7be7946d6453430adfd8376f33150d24d69a5e377011c7e41030367738feb7

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T19:30:05.389723Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:06 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:06 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:06 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: f10a21a7826d80275b4af6732db57ae53bb9ca5a53d238ff7f8224f6be0e79b6
- hash: b796cff2ea4101e14d936ed50ecdb759da689b17683d328cfa05773971c24cbc

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: f2c955dca9f164c66fbeda5b6c39c0f57c3ffc7aa3592227b1d931b65d93adfc
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 0
- at: 2026-09-09T19:30:28.760366Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:06 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:07 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:07 +1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:07 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: e2b8499c88bbbd5b28a5e82f3b9641ed8f62bc2b24aa7d9a3cdb295f8a50af3e
- hash: bbfb5e2abaa09ab90d968e5b2915d5d1195232859cf26b658035a59bc313a5da

## Cycle: U3 (green)

- behavior: U3
- kind: green
- subject-hash: 8ccb0064949d84494b5791f472756e39e1f274581ddf5ff73ca16f0a1e2dcb8b
- criterion: FR-003, SubscriptionService.finishPurchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart --plain-name "`SubscriptionService.finishPurchase` MUST acknowledge via the"`
- exit: 0
- at: 2026-09-09T19:30:44.450012Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:04 +0: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:05 +0: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:05 +1: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:05 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: fac1ef2035262f7575306d893d64af01ab8fd088fd9a57fc4b2be62545b66c74
- hash: 6b4b500f1f267613e46da5b2a9383dc12a2d1c1cad63ac90019514ff659e45ba

## Cycle: U4 (green)

- behavior: U4
- kind: green
- subject-hash: e002c13d399257a7129d10acccc65a164e5af4ceef999a9d0aaca494810697c2
- criterion: FR-004, SubscriptionService.restoreFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart --plain-name "`SubscriptionService.restoreFor(userId)` MUST return the store's"`
- exit: 0
- at: 2026-09-09T19:30:54.710132Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:03 +1: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 7f1adf94535f08c0262dd296a772c91c82f29a28fae802eda9d60dbf7e735418
- hash: 750a25cc5c183e6fe4909bb5e0a9268f70446eda2e4f71a4c256ec608e4f30d6

## Cycle: U5 (green)

- behavior: U5
- kind: green
- subject-hash: 508b3581a7e6d2c95e1fbdc14c438dd0fe43ea208b1ff85569f1989e1909eead
- criterion: FR-005, SubscriptionService.entitlementsFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart --plain-name "Entitlement state derivation against the injectable clock MUST"`
- exit: 0
- at: 2026-09-09T19:31:05.212105Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:02 +0: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:02 +1: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 04b2a1022b4a8f4da2f6e2afbe74d7b7b68fe282eccac39a8b9b64c4e2187c65
- hash: 44a4075b67491fb821490dc261aba75b5d0c0e61eb8faa3a8f0e4a74b11958de

## Cycle: U6 (green)

- behavior: U6
- kind: green
- subject-hash: 375e8b20147afa4dad01a3aa03d6d3ed772061def506941e4ce71f0cce09e539
- criterion: FR-006
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart --plain-name "The `PurchaseState` enum MUST gain a `revoked` value and a store"`
- exit: 0
- at: 2026-09-09T19:31:15.584988Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:04 +0: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                        
00:04 +1: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                        
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 58460b543a4d0c2dad5c49e498d72e93ff966ec111d269d7a6633ab269378b76
- hash: 352d4ed370f941dff198f111d6b938582ef7475a87112e6b7ab7bdc28db4051b

## Cycle: U7 (green)

- behavior: U7
- kind: green
- subject-hash: ce5fa723c2e9a88e933b14124f99d24eb222140a9415b4901e921100bc923539
- criterion: FR-007
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart --plain-name "Store failures MUST surface as the typed"`
- exit: 0
- at: 2026-09-09T19:31:26.732493Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:03 +0: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                                                                        
00:03 +1: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                                                                        
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: daeef23ada83a5300a3fd1a5e739a12781e54ca69f83e356bc009fc8fdbdcfda
- hash: 221a3250a3916fc921edb88ad4a8b1ba91a9f7d02ba51c17a368e5dce5c8f594

## Cycle: U8 (green)

- behavior: U8
- kind: green
- subject-hash: 8ed2af438fe8ffd064d0eebb714264ec951bb08968b0950050d8dcc6e85ff28c
- criterion: FR-008, SubscriptionService.snapshotFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart --plain-name "`SubscriptionService.snapshotFor(userId)` MUST return a snapshot"`
- exit: 0
- at: 2026-09-09T19:31:32.691610Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:04 +0: U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot                                                                           
00:04 +1: U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot                                                                           
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: bf7be7946d6453430adfd8376f33150d24d69a5e377011c7e41030367738feb7
- hash: 9a4a0da15afd3602df26f8f64f5da906f259c1414245ff97525c052504ae9da9

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:32:51.409460Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:12 +18: loading test/tdd/001-subscription-port/u6_test.dart                                                                                                                                         
00:12 +18: test/tdd/001-subscription-port/u6_test.dart: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                          
00:12 +19: test/tdd/001-subscription-port/u6_test.dart: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                          
00:12 +19: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:12 +19: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:12 +20: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:12 +20: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:12 +20: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:12 +21: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:12 +21: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 8109f908244172cceb38827e394d3eb79ce5a13d999215c715a8ec3b80223752
- hash: fb2a94bd16d955aad1f0f671133eec229cdcb5b64df55e6f69fa16dbbc4e857f

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:33:20.471808Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:04 +18: test/tdd/001-subscription-port/u6_test.dart: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                          
00:04 +19: test/tdd/001-subscription-port/u6_test.dart: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                          
00:04 +19: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:04 +19: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:04 +20: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:05 +20: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:05 +20: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:05 +20: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:05 +21: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:05 +21: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: fb2a94bd16d955aad1f0f671133eec229cdcb5b64df55e6f69fa16dbbc4e857f
- hash: 2027b5a66699c33ee95c361dcfbfb254e080b4da5c0856877e3f4bcd69d3dae0

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:33:49.093786Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:06 +18: test/tdd/001-subscription-port/u6_test.dart: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                          
00:06 +19: test/tdd/001-subscription-port/u6_test.dart: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                          
00:06 +19: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:06 +19: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:06 +20: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:07 +20: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:07 +20: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:07 +20: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:07 +21: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:07 +21: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 2027b5a66699c33ee95c361dcfbfb254e080b4da5c0856877e3f4bcd69d3dae0
- hash: 2198831f473c1fe779e5c2b1b6d5e59eeed51caf02b39d8fd47c393d91e63262

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:34:26.804479Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:07 +18: test/tdd/001-subscription-port/u6_test.dart: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                          
00:07 +19: test/tdd/001-subscription-port/u6_test.dart: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                          
00:07 +19: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:07 +19: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:07 +20: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:08 +20: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:08 +20: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:08 +20: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:08 +21: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:08 +21: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 2198831f473c1fe779e5c2b1b6d5e59eeed51caf02b39d8fd47c393d91e63262
- hash: 5b63c41704a22c226f35ba2031dc7b71678298466e565fcde5cac1c96aac46e8

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:34:53.042320Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:06 +18: loading test/tdd/001-subscription-port/u6_test.dart                                                                                                                                         
00:06 +18: test/tdd/001-subscription-port/u6_test.dart: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                          
00:06 +19: test/tdd/001-subscription-port/u6_test.dart: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                          
00:06 +19: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:07 +19: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:07 +20: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:07 +20: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:07 +20: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:07 +21: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:07 +21: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 5b63c41704a22c226f35ba2031dc7b71678298466e565fcde5cac1c96aac46e8
- hash: fb2f9cbf4545c563a95664198087b880482627c89743fd23084216b7b6737223

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:35:20.536853Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:05 +18: test/tdd/001-subscription-port/u6_test.dart: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                          
00:05 +19: test/tdd/001-subscription-port/u6_test.dart: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                          
00:05 +19: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:05 +19: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:05 +20: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:05 +20: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:05 +20: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:06 +20: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:06 +21: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:06 +21: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: fb2f9cbf4545c563a95664198087b880482627c89743fd23084216b7b6737223
- hash: c408fd223dec5bde54e06582dc084cf1abe818a8a8fbd65a61340b0f58d4b819

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:36:01.935141Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:08 +19: test/tdd/001-subscription-port/u6_test.dart: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                          
00:08 +19: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:08 +19: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:08 +20: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:09 +20: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:09 +20: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:09 +20: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:10 +20: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:10 +21: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:10 +21: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: c408fd223dec5bde54e06582dc084cf1abe818a8a8fbd65a61340b0f58d4b819
- hash: e0dae073c596b62f817412d1acbb36dc0a71e3fe190e50cfc3d16517a30f825a

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:36:55.295696Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:07 +18: loading test/tdd/001-subscription-port/u6_test.dart                                                                                                                                         
00:07 +18: test/tdd/001-subscription-port/u6_test.dart: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                          
00:07 +19: test/tdd/001-subscription-port/u6_test.dart: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                          
00:07 +19: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:07 +19: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:07 +20: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:07 +20: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:07 +20: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:07 +21: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:07 +21: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: e0dae073c596b62f817412d1acbb36dc0a71e3fe190e50cfc3d16517a30f825a
- hash: 221f4aa42d2cada55372e5dc10060e7427dd7e0e6fef7fc9a38223e66d888095

## Two-cycle run: 001-subscription-port

- feature: 001-subscription-port
- engine-receipt: 04-engine-receipt.json (verdict: green)
- skin-receipt: 04-skin-receipt.json (verdict: green)
- at: 2026-09-09T19:36:55.464994Z

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T19:37:52.016123Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:03 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: b796cff2ea4101e14d936ed50ecdb759da689b17683d328cfa05773971c24cbc
- hash: b54c825ed539989bf48fbc5207774ec96b57ac00546c4f6dff9dcf7b1969f41e

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: f2c955dca9f164c66fbeda5b6c39c0f57c3ffc7aa3592227b1d931b65d93adfc
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 0
- at: 2026-09-09T19:38:01.500232Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:03 +1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: bbfb5e2abaa09ab90d968e5b2915d5d1195232859cf26b658035a59bc313a5da
- hash: 337317f2ee80ae9f49b3764b1721dfae73f3c657d089b3412b730b0b71b95833

## Cycle: U3 (green)

- behavior: U3
- kind: green
- subject-hash: 8ccb0064949d84494b5791f472756e39e1f274581ddf5ff73ca16f0a1e2dcb8b
- criterion: FR-003, SubscriptionService.finishPurchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart --plain-name "`SubscriptionService.finishPurchase` MUST acknowledge via the"`
- exit: 0
- at: 2026-09-09T19:38:11.123497Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:03 +0: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:03 +1: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 6b4b500f1f267613e46da5b2a9383dc12a2d1c1cad63ac90019514ff659e45ba
- hash: 646ca9ccf0193652dc97f5684b553bc4a8ef4f4b52f55adbf6f72875e929c453

## Cycle: U4 (green)

- behavior: U4
- kind: green
- subject-hash: e002c13d399257a7129d10acccc65a164e5af4ceef999a9d0aaca494810697c2
- criterion: FR-004, SubscriptionService.restoreFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart --plain-name "`SubscriptionService.restoreFor(userId)` MUST return the store's"`
- exit: 0
- at: 2026-09-09T19:38:21.156400Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:03 +1: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 750a25cc5c183e6fe4909bb5e0a9268f70446eda2e4f71a4c256ec608e4f30d6
- hash: f60080309ef482b7d6c3eed294e554ddedb8600c53481d6f1b1a297862f602a4

## Cycle: U5 (green)

- behavior: U5
- kind: green
- subject-hash: 508b3581a7e6d2c95e1fbdc14c438dd0fe43ea208b1ff85569f1989e1909eead
- criterion: FR-005, SubscriptionService.entitlementsFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart --plain-name "Entitlement state derivation against the injectable clock MUST"`
- exit: 0
- at: 2026-09-09T19:38:31.624254Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:03 +0: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:03 +1: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 44a4075b67491fb821490dc261aba75b5d0c0e61eb8faa3a8f0e4a74b11958de
- hash: 8e979f0df1ed5a370f6d447821a198aea41077e2d92a89905a9780dda42de109

## Cycle: U6 (green)

- behavior: U6
- kind: green
- subject-hash: 375e8b20147afa4dad01a3aa03d6d3ed772061def506941e4ce71f0cce09e539
- criterion: FR-006
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart --plain-name "The `PurchaseState` enum MUST gain a `revoked` value and a store"`
- exit: 0
- at: 2026-09-09T19:38:44.381990Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:04 +0: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                        
00:04 +1: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                        
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 352d4ed370f941dff198f111d6b938582ef7475a87112e6b7ab7bdc28db4051b
- hash: ff5802bef87f9262ae8c6bd859e0ac8ece1bfb3972b34a7e1782a7168ae080a4

## Cycle: U7 (green)

- behavior: U7
- kind: green
- subject-hash: ce5fa723c2e9a88e933b14124f99d24eb222140a9415b4901e921100bc923539
- criterion: FR-007
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart --plain-name "Store failures MUST surface as the typed"`
- exit: 0
- at: 2026-09-09T19:39:00.150263Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:05 +0: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                                                                        
00:05 +1: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                                                                        
00:05 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 221a3250a3916fc921edb88ad4a8b1ba91a9f7d02ba51c17a368e5dce5c8f594
- hash: 26c8230ff944e05b53ba61167163653911e96e8741e94e911881e2c7dff86e46

## Cycle: U8 (green)

- behavior: U8
- kind: green
- subject-hash: 8ed2af438fe8ffd064d0eebb714264ec951bb08968b0950050d8dcc6e85ff28c
- criterion: FR-008, SubscriptionService.snapshotFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart --plain-name "`SubscriptionService.snapshotFor(userId)` MUST return a snapshot"`
- exit: 0
- at: 2026-09-09T19:39:15.463715Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:04 +0: U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot                                                                           
00:04 +1: U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot                                                                           
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 9a4a0da15afd3602df26f8f64f5da906f259c1414245ff97525c052504ae9da9
- hash: 8471ceed8d842a02c0b68a84b16abe378932ce19d844e14a0fbcd335297a6206

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:40:01.241727Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:06 +21: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:06 +22: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:07 +22: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:07 +22: loading test/tdd/001-subscription-port/u11_test.dart                                                                                                                                        
00:07 +22: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:07 +23: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:07 +23: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:07 +23: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:07 +24: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:07 +24: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 221f4aa42d2cada55372e5dc10060e7427dd7e0e6fef7fc9a38223e66d888095
- hash: 7aab6c972dad40b72e1a49d1c04e5a2b58853fd93063a6d46f1f3b0d45e6dbdf

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:40:52.144435Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:11 +21: test/tdd/001-subscription-port/u10_test.dart: U10 (FR-010, CompositionRoot.registerSubscriptionDependencies) U10 — The composition root `registerSubscriptionDependencies` MUST             
00:11 +21: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:11 +21: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:12 +21: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:12 +22: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:12 +23: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:12 +23: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:12 +23: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:12 +24: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:12 +24: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 7aab6c972dad40b72e1a49d1c04e5a2b58853fd93063a6d46f1f3b0d45e6dbdf
- hash: f363cad4bf003a55bd5bc508f2da19702827715189295d36d341aa1636f536b1

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:41:42.111740Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:06 +21: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:06 +21: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:06 +22: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:06 +22: loading test/tdd/001-subscription-port/u11_test.dart                                                                                                                                        
00:06 +22: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:06 +23: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:06 +23: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:06 +23: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:06 +24: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:06 +24: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: f363cad4bf003a55bd5bc508f2da19702827715189295d36d341aa1636f536b1
- hash: 3276fef6acbf1732a55b9b4d17ad97d61c70ae8b4eb35917be9fc5fd21a46761

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:42:05.068879Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:05 +21: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:05 +21: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:05 +22: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:05 +22: loading test/tdd/001-subscription-port/u11_test.dart                                                                                                                                        
00:05 +22: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:05 +23: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:05 +23: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:05 +23: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:05 +24: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:05 +24: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 3276fef6acbf1732a55b9b4d17ad97d61c70ae8b4eb35917be9fc5fd21a46761
- hash: ecc383775fe77a0e23660ea9d4f390eb68bed8dc66067b4fa777a86784cdc0bd

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:42:37.521954Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:07 +21: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:07 +21: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:07 +22: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:07 +22: loading test/tdd/001-subscription-port/u11_test.dart                                                                                                                                        
00:07 +22: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:07 +23: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:07 +23: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:07 +23: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:07 +24: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:07 +24: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: ecc383775fe77a0e23660ea9d4f390eb68bed8dc66067b4fa777a86784cdc0bd
- hash: 8749732a688bf88abab5e478e3bbf037a7611148d02100036d189a5b4abd97cf

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:42:59.695612Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:04 +21: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:04 +22: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:04 +22: loading test/tdd/001-subscription-port/u11_test.dart                                                                                                                                        
00:04 +22: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:04 +23: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:05 +23: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:05 +23: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:05 +23: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:05 +24: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:05 +24: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 8749732a688bf88abab5e478e3bbf037a7611148d02100036d189a5b4abd97cf
- hash: 2a9eb6db184d164995954ec9a77fcd7c5fb6e726c65021d18be8d5a5e64979c7

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:43:25.694856Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:05 +21: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:05 +22: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:05 +22: loading test/tdd/001-subscription-port/u11_test.dart                                                                                                                                        
00:05 +22: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:06 +22: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:06 +23: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:06 +23: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:06 +23: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:06 +24: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:06 +24: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 2a9eb6db184d164995954ec9a77fcd7c5fb6e726c65021d18be8d5a5e64979c7
- hash: 53e5067f638f665ee905126ee96f41b5ef2574f8351e2d68db5c9cf380cc754f

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:43:50.480936Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:05 +21: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:05 +21: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:05 +22: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:05 +22: loading test/tdd/001-subscription-port/u11_test.dart                                                                                                                                        
00:05 +22: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:05 +23: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:05 +23: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:05 +23: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:05 +24: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:05 +24: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 53e5067f638f665ee905126ee96f41b5ef2574f8351e2d68db5c9cf380cc754f
- hash: 7386a484a66244a4ac1a0760409052749aa069e54a2cfc2e070d25052da441a4

## Two-cycle run: 001-subscription-port

- feature: 001-subscription-port
- engine-receipt: 04-engine-receipt.json (verdict: green)
- skin-receipt: 04-skin-receipt.json (verdict: green)
- at: 2026-09-09T19:43:50.634095Z

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T19:44:47.104739Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:07 +21: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:07 +21: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:07 +22: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:07 +22: loading test/tdd/001-subscription-port/u11_test.dart                                                                                                                                        
00:07 +22: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:07 +23: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:07 +23: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:07 +23: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:07 +24: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:07 +24: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 7386a484a66244a4ac1a0760409052749aa069e54a2cfc2e070d25052da441a4
- hash: 53b25e37975669c6b082163a2a15698cef475c1ed48dd40b7f604d22aec6b6ba

## Cycle: A1 (red)

- behavior: A1
- kind: red
- classification: assertionFailure
- subject-hash: 27b238acd83be78d4e46602f9a19011c35f43a89dd94a7dd6c04c60ef47e4181
- criterion: AC-1
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart --plain-name "the granted entitlement is owned by the app account and `hasEntitlement` is true for that user only."`
- exit: 1
- at: 2026-09-09T19:53:51.160110Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart                                                                                           
00:02 +0: A1 (AC-1) A1 — the granted entitlement is owned by the app account and `hasEntitlement` is true for that user only.                                                                          
00:02 +0 -1: A1 (AC-1) A1 — the granted entitlement is owned by the app account and `hasEntitlement` is true for that user only. [E]                                                                   
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_a1 not implemented>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/a1_test.dart 30:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart -p vm --plain-name 'A1 (AC-1) A1 — the granted entitlement is owned by the app account and `hasEntitlement` is true for that user only.'

00:02 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: genesis
- hash: 8d14165df72dffd2aab0db65ffd75fcd9b22d84cf5c14e139dee8a7931482f7f

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T19:54:10.117355Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:03 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: b54c825ed539989bf48fbc5207774ec96b57ac00546c4f6dff9dcf7b1969f41e
- hash: e03b0645c28722fe574edca8530e2adf46c3a9ff12fc2aef4d9ada0fa4841118

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: f2c955dca9f164c66fbeda5b6c39c0f57c3ffc7aa3592227b1d931b65d93adfc
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 0
- at: 2026-09-09T19:54:23.023476Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:04 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:04 +1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 337317f2ee80ae9f49b3764b1721dfae73f3c657d089b3412b730b0b71b95833
- hash: 2d6f65db2715f47eb12a77f9686d7c16688327801f986e0344e2259dfcb0cc4d

## Cycle: U3 (green)

- behavior: U3
- kind: green
- subject-hash: 8ccb0064949d84494b5791f472756e39e1f274581ddf5ff73ca16f0a1e2dcb8b
- criterion: FR-003, SubscriptionService.finishPurchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart --plain-name "`SubscriptionService.finishPurchase` MUST acknowledge via the"`
- exit: 0
- at: 2026-09-09T19:54:34.408667Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:04 +0: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:04 +1: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 646ca9ccf0193652dc97f5684b553bc4a8ef4f4b52f55adbf6f72875e929c453
- hash: 5c70458066d8bc4f7c4792bbbad503e26cf3ef3239aeb7aaced30bf543b98109

## Cycle: U4 (green)

- behavior: U4
- kind: green
- subject-hash: e002c13d399257a7129d10acccc65a164e5af4ceef999a9d0aaca494810697c2
- criterion: FR-004, SubscriptionService.restoreFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart --plain-name "`SubscriptionService.restoreFor(userId)` MUST return the store's"`
- exit: 0
- at: 2026-09-09T19:54:45.748555Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:03 +1: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: f60080309ef482b7d6c3eed294e554ddedb8600c53481d6f1b1a297862f602a4
- hash: e6a768fa9815517718c99b1d362e38af890f1c7f0759442a0ef7131680887fc7

## Cycle: U5 (error)

- behavior: U5
- kind: error
- outcome: generation-error
- criterion: FR-005
- test: test/
- command: `/Users/arrrrny/.local/bin/zfa tdd make U5 --feature 001-subscription-port --project /Users/arrrrny/Developer/zuraffa_subscriptions --suite-baseline /Users/arrrrny/Developer/zuraffa_subscriptions/specs/001-subscription-port/tdd/run-baseline.json`
- exit: 1
- at: 2026-09-09T19:54:53.190250Z
- output:
```
zfa tdd make: behavior U5
   feature: 001-subscription-port
   test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart
   suite baseline: cached (2026-09-09T18:48:51.549278Z) — 0 pre-existing failure(s) (issue #741)
   entity Entitlement already exists — reuse (never overwrite hand-tuned fields)
   plan: 3 step(s)
zfa tdd make: generation step failed at index 2 (build generated code for behavior U5):
   command: `/Users/arrrrny/.local/bin/zfa build`
   exit: 1
   output (tail):
   Entities: 4, Dart files: 55
🔨 Running build_runner build...

⚠️  Build failed (exit 255) — pub resolution error detected.
   A pub resolution failure is not a cache problem: skipping the clean-cache retry (cache state cannot fix resolution).
--> fix: resolve the pubspec problem reported above (e.g. a stale dependency_overrides path), then re-run `zfa build`.
Because zuraffa_subscriptions depends on zuraffa_auth from path which doesn't exist (No pubspec.yaml found for package zuraffa_auth in /Users/arrrrny/Developer/zuraffa_auth.), version solving failed.


make: behavior=U5 outcome=generation-error feature=001-subscription-port
```

- schema: 1
- prev-hash: 8e979f0df1ed5a370f6d447821a198aea41077e2d92a89905a9780dda42de109
- hash: a3d248867a0a68217b6da8f41fb57bd640f67a2760955ff52f29f542889a2089


## 2026-09-09T20:01:38.094357Z: certified simulation fixtures (bug #832)
- behavior: 001-subscription-port-fixtures
- kind: fixtures
- at: 2026-09-09T20:01:38.094357Z
- exit: 0
- criterion: certified fixture world committed under tdd/fixtures/ and hashed into the manifest digest
- command: `zfa mock create Entitlement --fixtures-dir specs/001-subscription-port/tdd/fixtures`
- schema: 1
- prev-hash: genesis
- hash: 78bd182bb460a9cd63e8d043b18a9f64580a5fd1032c2aec6e58ad728822c514
- families: 
- fixtures: entitlement_fixtures.json=00c9a0f4963f509a2b20988f784b1ddee83bf555f6c158f56853dfb7b3930bb1

## 2026-09-09T20:02:52.922222Z: certified mock Entitlement (spec 1001)
- behavior: 001-subscription-port-mock-cert-entitlement
- kind: mock-cert
- at: 2026-09-09T20:02:52.922222Z
- exit: 0
- criterion: Tier-1 mock for Entitlement satisfies its interface (contract test green in sandbox) and is receipted under tdd/fixtures/
- command: `zfa mock certify Entitlement`
- schema: 1
- prev-hash: genesis
- hash: 1f0f4ca30fac71beb89ae73adca559e43c5a0e252ef54cc23f50ee3a445c303f
- receipt: mock-cert.Entitlement.json=6e08c387b1c8dd898ca0ebfba8e7d1538b486644410f65bf7956a9f37bcad6cc
- mocks: Entitlement
## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T20:03:19.434109Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:02 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: e03b0645c28722fe574edca8530e2adf46c3a9ff12fc2aef4d9ada0fa4841118
- hash: 7db5cd245015349d40a32802e1e0439fc0327f69766aed09b2ab65dfda503750

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: f2c955dca9f164c66fbeda5b6c39c0f57c3ffc7aa3592227b1d931b65d93adfc
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 0
- at: 2026-09-09T20:03:27.445536Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:02 +1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 2d6f65db2715f47eb12a77f9686d7c16688327801f986e0344e2259dfcb0cc4d
- hash: ce201bdede5a99100307b086443982e1d0d7e155cf6ba1fddee83d33fb47db7d

## Cycle: U3 (green)

- behavior: U3
- kind: green
- subject-hash: 8ccb0064949d84494b5791f472756e39e1f274581ddf5ff73ca16f0a1e2dcb8b
- criterion: FR-003, SubscriptionService.finishPurchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart --plain-name "`SubscriptionService.finishPurchase` MUST acknowledge via the"`
- exit: 0
- at: 2026-09-09T20:03:36.951954Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:03 +0: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:03 +1: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 5c70458066d8bc4f7c4792bbbad503e26cf3ef3239aeb7aaced30bf543b98109
- hash: e5dd86c29b325d8b3739453127c5f28caab00a89e0530401a9944b2ce6744609

## Cycle: U4 (green)

- behavior: U4
- kind: green
- subject-hash: e002c13d399257a7129d10acccc65a164e5af4ceef999a9d0aaca494810697c2
- criterion: FR-004, SubscriptionService.restoreFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart --plain-name "`SubscriptionService.restoreFor(userId)` MUST return the store's"`
- exit: 0
- at: 2026-09-09T20:03:51.583011Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:05 +0: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:05 +1: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:05 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: e6a768fa9815517718c99b1d362e38af890f1c7f0759442a0ef7131680887fc7
- hash: abf94a223049f0e28bf3a2e8dad847bd7a767a7b073eace1c8035d78baa9a2d8

## Cycle: U5 (green)

- behavior: U5
- kind: green
- subject-hash: 508b3581a7e6d2c95e1fbdc14c438dd0fe43ea208b1ff85569f1989e1909eead
- criterion: FR-005, SubscriptionService.entitlementsFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart --plain-name "Entitlement state derivation against the injectable clock MUST"`
- exit: 0
- at: 2026-09-09T20:04:05.474650Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:05 +0: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:05 +1: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:05 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: a3d248867a0a68217b6da8f41fb57bd640f67a2760955ff52f29f542889a2089
- hash: f95fe95cec89dfb6f4028ae4f0fac37e44a6eb54a76e995352a195a6d5ada3b0

## Cycle: U6 (green)

- behavior: U6
- kind: green
- subject-hash: 375e8b20147afa4dad01a3aa03d6d3ed772061def506941e4ce71f0cce09e539
- criterion: FR-006
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart --plain-name "The `PurchaseState` enum MUST gain a `revoked` value and a store"`
- exit: 0
- at: 2026-09-09T20:04:15.540758Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:02 +0: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                        
00:02 +1: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                        
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: ff5802bef87f9262ae8c6bd859e0ac8ece1bfb3972b34a7e1782a7168ae080a4
- hash: c7928a6fcd36e414f91044c992a3a2aef21a7d9fbe2c2c4fcc73ddbfd0621b98

## Cycle: U7 (green)

- behavior: U7
- kind: green
- subject-hash: ce5fa723c2e9a88e933b14124f99d24eb222140a9415b4901e921100bc923539
- criterion: FR-007
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart --plain-name "Store failures MUST surface as the typed"`
- exit: 0
- at: 2026-09-09T20:04:23.066966Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:02 +0: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                                                                        
00:02 +1: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                                                                        
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 26c8230ff944e05b53ba61167163653911e96e8741e94e911881e2c7dff86e46
- hash: adb14a250270f88529d0f40ce7023174d1058635e1a5db92311494447390d49e

## Cycle: U8 (green)

- behavior: U8
- kind: green
- subject-hash: 8ed2af438fe8ffd064d0eebb714264ec951bb08968b0950050d8dcc6e85ff28c
- criterion: FR-008, SubscriptionService.snapshotFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart --plain-name "`SubscriptionService.snapshotFor(userId)` MUST return a snapshot"`
- exit: 0
- at: 2026-09-09T20:04:31.283278Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:02 +0: U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot                                                                           
00:02 +1: U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot                                                                           
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 8471ceed8d842a02c0b68a84b16abe378932ce19d844e14a0fbcd335297a6206
- hash: 394d21d6f386d2b8ab20613875f5b98c38d930c24ff7645dd95343d9d396b04c

## Cycle: A1 (error)

- behavior: A1
- kind: error
- outcome: unexpressible
- criterion: AC-1
- test: test/
- command: `/Users/arrrrny/.local/bin/zfa tdd make A1 --feature 001-subscription-port --project /Users/arrrrny/Developer/zuraffa_subscriptions --suite-baseline /Users/arrrrny/Developer/zuraffa_subscriptions/specs/001-subscription-port/tdd/run-baseline.json`
- exit: 1
- at: 2026-09-09T20:04:34.689132Z
- output:
```
zfa tdd make: behavior A1
   feature: 001-subscription-port
   test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart
   suite baseline: cached (2026-09-09T20:02:58.686489Z) — 1 pre-existing failure(s) (issue #741)
   composition fallback disengaged: green unit subject "U9" has no registry record with a subject_path in /Users/arrrrny/Developer/zuraffa_subscriptions/specs/001-subscription-port/tdd/artifacts.json. Run `zfa tdd gen U9` to restore its artifacts.
zfa tdd make: cannot plan a generation for behavior "A1". behavior "A1" requires an implementation the zuraffa generation pipeline cannot express: no generator surface maps the behavior description "the granted entitlement is owned by the app account and `hasEntitlement` is true for that user only." to a `zfa entity create` / `zfa make` / `zfa build` invocation. File a zuraffa gap per the STOP-ON-ROADBLOCK policy.
make: behavior=A1 outcome=unexpressible feature=001-subscription-port
```

- schema: 1
- prev-hash: 8d14165df72dffd2aab0db65ffd75fcd9b22d84cf5c14e139dee8a7931482f7f
- hash: 49cd65ffce3678e1126b11fc2c7994cfbe36ee442f0e8ba44ad9540e35f77788

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T20:05:14.471082Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:05 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:05 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:05 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 7db5cd245015349d40a32802e1e0439fc0327f69766aed09b2ab65dfda503750
- hash: 7276732e0999def1797f6bd8a46941e2a24d1c09cb5b7750e1636d0dca9c6fd3

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: f2c955dca9f164c66fbeda5b6c39c0f57c3ffc7aa3592227b1d931b65d93adfc
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 0
- at: 2026-09-09T20:05:28.287671Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:05 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:05 +1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:05 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: ce201bdede5a99100307b086443982e1d0d7e155cf6ba1fddee83d33fb47db7d
- hash: 4e0f3ce44951a40f190e89be9d7b645f40d47f4ab424e392696f6f7d759e02b2

## Cycle: U3 (green)

- behavior: U3
- kind: green
- subject-hash: 8ccb0064949d84494b5791f472756e39e1f274581ddf5ff73ca16f0a1e2dcb8b
- criterion: FR-003, SubscriptionService.finishPurchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart --plain-name "`SubscriptionService.finishPurchase` MUST acknowledge via the"`
- exit: 0
- at: 2026-09-09T20:05:46.254338Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:06 +0: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:06 +1: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:06 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: e5dd86c29b325d8b3739453127c5f28caab00a89e0530401a9944b2ce6744609
- hash: 669226775318ab1770dd990ed326366c8c4180a8de75f6c97d441720ff5842f5

## Cycle: U4 (green)

- behavior: U4
- kind: green
- subject-hash: e002c13d399257a7129d10acccc65a164e5af4ceef999a9d0aaca494810697c2
- criterion: FR-004, SubscriptionService.restoreFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart --plain-name "`SubscriptionService.restoreFor(userId)` MUST return the store's"`
- exit: 0
- at: 2026-09-09T20:05:59.366628Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:03 +0: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:03 +1: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: abf94a223049f0e28bf3a2e8dad847bd7a767a7b073eace1c8035d78baa9a2d8
- hash: d3e8cfd0383e35208d0ca33bad19e83ff13bd42ded242379d5212604b1685301

## Cycle: U5 (green)

- behavior: U5
- kind: green
- subject-hash: 508b3581a7e6d2c95e1fbdc14c438dd0fe43ea208b1ff85569f1989e1909eead
- criterion: FR-005, SubscriptionService.entitlementsFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart --plain-name "Entitlement state derivation against the injectable clock MUST"`
- exit: 0
- at: 2026-09-09T20:06:12.105274Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:04 +0: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:04 +1: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: f95fe95cec89dfb6f4028ae4f0fac37e44a6eb54a76e995352a195a6d5ada3b0
- hash: 6a8f88e45a528a4ef804af59df0ab644e4482624e15155438826d2f8c6caa95a

## Cycle: U6 (green)

- behavior: U6
- kind: green
- subject-hash: 375e8b20147afa4dad01a3aa03d6d3ed772061def506941e4ce71f0cce09e539
- criterion: FR-006
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart --plain-name "The `PurchaseState` enum MUST gain a `revoked` value and a store"`
- exit: 0
- at: 2026-09-09T20:06:27.195796Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:04 +0: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                        
00:04 +1: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                        
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: c7928a6fcd36e414f91044c992a3a2aef21a7d9fbe2c2c4fcc73ddbfd0621b98
- hash: 002e7b6e18e077d55038fea3f38618e6d1f09fb7fd9a3ae1ff57787a088642e9

## Cycle: U7 (green)

- behavior: U7
- kind: green
- subject-hash: ce5fa723c2e9a88e933b14124f99d24eb222140a9415b4901e921100bc923539
- criterion: FR-007
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart --plain-name "Store failures MUST surface as the typed"`
- exit: 0
- at: 2026-09-09T20:06:42.205027Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:04 +0: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                                                                        
00:04 +1: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                                                                        
00:05 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: adb14a250270f88529d0f40ce7023174d1058635e1a5db92311494447390d49e
- hash: f269b4269cd42675c0ea0c839e7e3dd53374e8baf5a6f0b582519584e1763a11

## Cycle: U8 (green)

- behavior: U8
- kind: green
- subject-hash: 8ed2af438fe8ffd064d0eebb714264ec951bb08968b0950050d8dcc6e85ff28c
- criterion: FR-008, SubscriptionService.snapshotFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart --plain-name "`SubscriptionService.snapshotFor(userId)` MUST return a snapshot"`
- exit: 0
- at: 2026-09-09T20:06:54.273060Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:03 +0: U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot                                                                           
00:04 +0: U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot                                                                           
00:04 +1: U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot                                                                           
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 394d21d6f386d2b8ab20613875f5b98c38d930c24ff7645dd95343d9d396b04c
- hash: 790e397da3fa9c273e04d4874d8a7a9a7821e37e67e765748eebe8c4d2d418a8

## Cycle: A1 (error)

- behavior: A1
- kind: error
- outcome: unexpressible
- criterion: AC-1
- test: test/
- command: `/Users/arrrrny/.local/bin/zfa tdd make A1 --feature 001-subscription-port --project /Users/arrrrny/Developer/zuraffa_subscriptions --suite-baseline /Users/arrrrny/Developer/zuraffa_subscriptions/specs/001-subscription-port/tdd/run-baseline.json`
- exit: 1
- at: 2026-09-09T20:06:58.624296Z
- output:
```
zfa tdd make: behavior A1
   feature: 001-subscription-port
   test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart
   suite baseline: cached (2026-09-09T20:02:58.686489Z) — 1 pre-existing failure(s) (issue #741)
   composition fallback disengaged: green unit subject "U9" has no registry record with a subject_path in /Users/arrrrny/Developer/zuraffa_subscriptions/specs/001-subscription-port/tdd/artifacts.json. Run `zfa tdd gen U9` to restore its artifacts.
zfa tdd make: cannot plan a generation for behavior "A1". behavior "A1" requires an implementation the zuraffa generation pipeline cannot express: no generator surface maps the behavior description "the granted entitlement is owned by the app account and `hasEntitlement` is true for that user only." to a `zfa entity create` / `zfa make` / `zfa build` invocation. File a zuraffa gap per the STOP-ON-ROADBLOCK policy.
make: behavior=A1 outcome=unexpressible feature=001-subscription-port
```

- schema: 1
- prev-hash: 49cd65ffce3678e1126b11fc2c7994cfbe36ee442f0e8ba44ad9540e35f77788
- hash: 3ff8134bbfbf95bd2134c4075b438eaaf5917871ce595cc9f8ac8fe1fd6fa44d

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T20:08:31.478381Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:05 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:05 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:05 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 7276732e0999def1797f6bd8a46941e2a24d1c09cb5b7750e1636d0dca9c6fd3
- hash: 2e6c67d0780ca614d2d60690c59e5996d79b98fa863a4f0d1f4a9d4106fd4e1a

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: f2c955dca9f164c66fbeda5b6c39c0f57c3ffc7aa3592227b1d931b65d93adfc
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 0
- at: 2026-09-09T20:08:44.384985Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:03 +1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 4e0f3ce44951a40f190e89be9d7b645f40d47f4ab424e392696f6f7d759e02b2
- hash: 655e917b95a6ca7ac856d257fca0d4644d25165a9e5459e5b5c2c5f0eca89fb5

## Cycle: U3 (green)

- behavior: U3
- kind: green
- subject-hash: 8ccb0064949d84494b5791f472756e39e1f274581ddf5ff73ca16f0a1e2dcb8b
- criterion: FR-003, SubscriptionService.finishPurchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart --plain-name "`SubscriptionService.finishPurchase` MUST acknowledge via the"`
- exit: 0
- at: 2026-09-09T20:08:54.214495Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:03 +0: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:03 +1: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 669226775318ab1770dd990ed326366c8c4180a8de75f6c97d441720ff5842f5
- hash: 37db80163161951121137cfad0144f68085a1cc5bce7e99024359d305d6463e9

## Cycle: U4 (green)

- behavior: U4
- kind: green
- subject-hash: e002c13d399257a7129d10acccc65a164e5af4ceef999a9d0aaca494810697c2
- criterion: FR-004, SubscriptionService.restoreFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart --plain-name "`SubscriptionService.restoreFor(userId)` MUST return the store's"`
- exit: 0
- at: 2026-09-09T20:09:02.636044Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:02 +0: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:02 +1: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: d3e8cfd0383e35208d0ca33bad19e83ff13bd42ded242379d5212604b1685301
- hash: ca64b2240aefb701df5d65fc69d58ed46a7bf658c055e48980ac8ef7a666065a

## Cycle: U5 (green)

- behavior: U5
- kind: green
- subject-hash: 508b3581a7e6d2c95e1fbdc14c438dd0fe43ea208b1ff85569f1989e1909eead
- criterion: FR-005, SubscriptionService.entitlementsFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart --plain-name "Entitlement state derivation against the injectable clock MUST"`
- exit: 0
- at: 2026-09-09T20:09:11.428697Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:03 +0: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:03 +1: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 6a8f88e45a528a4ef804af59df0ab644e4482624e15155438826d2f8c6caa95a
- hash: 3cc0690e52bd7aefcd53c7f006eea302438f523d96f373f88249141b757ee83b

## Cycle: U6 (green)

- behavior: U6
- kind: green
- subject-hash: 375e8b20147afa4dad01a3aa03d6d3ed772061def506941e4ce71f0cce09e539
- criterion: FR-006
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart --plain-name "The `PurchaseState` enum MUST gain a `revoked` value and a store"`
- exit: 0
- at: 2026-09-09T20:09:20.649366Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:02 +0: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                        
00:02 +1: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                        
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 002e7b6e18e077d55038fea3f38618e6d1f09fb7fd9a3ae1ff57787a088642e9
- hash: d1b0482a0e3741ea2e1994767b151e3203a196616978222939c9829901556e4b

## Cycle: U7 (green)

- behavior: U7
- kind: green
- subject-hash: ce5fa723c2e9a88e933b14124f99d24eb222140a9415b4901e921100bc923539
- criterion: FR-007
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart --plain-name "Store failures MUST surface as the typed"`
- exit: 0
- at: 2026-09-09T20:09:29.094767Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:02 +0: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                                                                        
00:02 +1: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                                                                        
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: f269b4269cd42675c0ea0c839e7e3dd53374e8baf5a6f0b582519584e1763a11
- hash: cd5441f81a6d5027dc2c59ff345f27d46ee7fb05808ecc4af498fe87d656ad14

## Cycle: U8 (green)

- behavior: U8
- kind: green
- subject-hash: 8ed2af438fe8ffd064d0eebb714264ec951bb08968b0950050d8dcc6e85ff28c
- criterion: FR-008, SubscriptionService.snapshotFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart --plain-name "`SubscriptionService.snapshotFor(userId)` MUST return a snapshot"`
- exit: 0
- at: 2026-09-09T20:09:39.265842Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:04 +0: U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot                                                                           
00:04 +1: U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot                                                                           
00:04 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 790e397da3fa9c273e04d4874d8a7a9a7821e37e67e765748eebe8c4d2d418a8
- hash: 557aa7a4a871029a3cc497e9ba5270f09c8dfe40d30099b6e7ce1f16fabda5a9

## Cycle: A1 (error)

- behavior: A1
- kind: error
- outcome: unexpressible
- criterion: AC-1
- test: test/
- command: `/Users/arrrrny/.local/bin/zfa tdd make A1 --feature 001-subscription-port --project /Users/arrrrny/Developer/zuraffa_subscriptions --suite-baseline /Users/arrrrny/Developer/zuraffa_subscriptions/specs/001-subscription-port/tdd/run-baseline.json`
- exit: 1
- at: 2026-09-09T20:09:45.721358Z
- output:
```
zfa tdd make: behavior A1
   feature: 001-subscription-port
   test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart
   suite baseline: cached (2026-09-09T20:02:58.686489Z) — 1 pre-existing failure(s) (issue #741)
   composition fallback disengaged: green unit subject "U9" has no registry record with a subject_path in /Users/arrrrny/Developer/zuraffa_subscriptions/specs/001-subscription-port/tdd/artifacts.json. Run `zfa tdd gen U9` to restore its artifacts.
zfa tdd make: cannot plan a generation for behavior "A1". behavior "A1" requires an implementation the zuraffa generation pipeline cannot express: no generator surface maps the behavior description "the granted entitlement is owned by the app account and `hasEntitlement` is true for that user only." to a `zfa entity create` / `zfa make` / `zfa build` invocation. File a zuraffa gap per the STOP-ON-ROADBLOCK policy.
make: behavior=A1 outcome=unexpressible feature=001-subscription-port
```

- schema: 1
- prev-hash: 3ff8134bbfbf95bd2134c4075b438eaaf5917871ce595cc9f8ac8fe1fd6fa44d
- hash: 5fe2661c89078cd1b75f029496bc95d39b63ec0ac42ae21433604ac55b06bfc6

## Cycle: U9 (red)

- behavior: U9
- kind: red
- classification: assertionFailure
- subject-hash: 625b64f028a2ba01d2711f45dd6b73d4cb6cade65e18e978d1488a48a19b9be3
- criterion: FR-009
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart --plain-name "The generated entities (`Product`, `Purchase`, `Entitlement`,"`
- exit: 1
- at: 2026-09-09T20:10:37.718583Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart                                                                                           
00:00 +0: U9 (FR-009) U9 — The generated entities (`Product`, `Purchase`, `Entitlement`,                                                                                                               
00:00 +0 -1: U9 (FR-009) U9 — The generated entities (`Product`, `Purchase`, `Entitlement`, [E]                                                                                                        
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u9 not implemented>
  
  package:matcher                                   expect
  test/tdd/001-subscription-port/u9_test.dart 29:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart -p vm --plain-name 'U9 (FR-009) U9 — The generated entities (`Product`, `Purchase`, `Entitlement`,'

00:00 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: 17e378cf0f793d2e7d9c8a23fc45ab4aed4f05666412266ea001ff5788c8f019
- hash: df07efd29d8ef6dcecc8b2643777c9771ab37d03e1a5eea68eebeb148c0977da

## Cycle: U9 (green)

- behavior: U9
- kind: green
- subject-hash: 3691662dcb53e518d8949e81447868036be130adf931d63fa7a22431bf6b0b36
- criterion: FR-009
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart --plain-name "The generated entities (`Product`, `Purchase`, `Entitlement`,"`
- exit: 0
- at: 2026-09-09T20:10:51.087639Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart                                                                                           
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart                                                                                           
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart                                                                                           
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart                                                                                           
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart                                                                                           
00:10 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart                                                                                           
00:11 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u9_test.dart                                                                                           
00:11 +0: U9 (FR-009, Entities.roundTrip) U9 — The generated entities (`Product`, `Purchase`, `Entitlement`,                                                                                           
00:12 +1: U9 (FR-009, Entities.roundTrip) U9 — The generated entities (`Product`, `Purchase`, `Entitlement`,                                                                                           
00:12 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: df07efd29d8ef6dcecc8b2643777c9771ab37d03e1a5eea68eebeb148c0977da
- hash: e061c25a6ae583d754c14a05221db756e89c2db31f9e945ae28b9b8d981be6d2

## Cycle: U10 (red)

- behavior: U10
- kind: red
- classification: assertionFailure
- subject-hash: 0123e9d254aa847b825495f69c25479ab46bc2dde661f2997a6f3b3330144740
- criterion: FR-010
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart --plain-name "The composition root `registerSubscriptionDependencies` MUST"`
- exit: 1
- at: 2026-09-09T20:10:54.744645Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart                                                                                          
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart                                                                                          
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart                                                                                          
00:02 +0: U10 (FR-010) U10 — The composition root `registerSubscriptionDependencies` MUST                                                                                                              
00:02 +0 -1: U10 (FR-010) U10 — The composition root `registerSubscriptionDependencies` MUST [E]                                                                                                       
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u10 not implemented>
  
  package:matcher                                    expect
  test/tdd/001-subscription-port/u10_test.dart 29:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart -p vm --plain-name 'U10 (FR-010) U10 — The composition root `registerSubscriptionDependencies` MUST'

00:02 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: a9741a56b84c12c588fa0a51971b61262472a65649644b006740c790c83b1ae9
- hash: f1048af1af201089b898911526577f68613fe04660ebdf0a2e40f5da6cfc9db0

## Cycle: U11 (red)

- behavior: U11
- kind: red
- classification: assertionFailure
- subject-hash: dde6cf3565f7a20a330a55f730fb6cbc006f8d16cd15b1ffb77aca4f15e9d371
- criterion: FR-011
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart --plain-name "The `InMemorySubscriptionStore` default MUST honor: catalog"`
- exit: 1
- at: 2026-09-09T20:11:18.526214Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:04 +0: U11 (FR-011) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                                                                                                               
00:04 +0 -1: U11 (FR-011) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog [E]                                                                                                        
  Expected: not <Instance of 'UnimplementedError'>
    Actual: UnimplementedError:<UnimplementedError: subject_u11 not implemented>
  
  package:matcher                                    expect
  test/tdd/001-subscription-port/u11_test.dart 29:7  main.<fn>.<fn>
  

To run this test again: dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart -p vm --plain-name 'U11 (FR-011) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog'

00:04 +0 -1: Some tests failed.                                                                                                                                                                        

Consider enabling the flag chain-stack-traces to receive more detailed exceptions.
For example, 'dart test --chain-stack-traces'.
```

- schema: 1
- prev-hash: 83387f95e759c0de6befe608f9bf03e802d46c0c937ad42e9b3f5de96b6acc3f
- hash: 7b5f571937c22deb260268b4124c24165bd18acc28c5c8962180c8a457d411a5

## Cycle: U10 (green)

- behavior: U10
- kind: green
- evidence: issue #1162 re-certification — the subject was hand-implemented after the certified red; this green evidence binds the NEW subject shape with the passing transcript
- subject-hash: 2b9f79cdfe0a90a101350be0558142009ac939f85693db9d4ce0122fef585f9b
- criterion: FR-010
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart --plain-name "The composition root `registerSubscriptionDependencies` MUST"`
- exit: 0
- at: 2026-09-09T20:12:06.232415Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart                                                                                          
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart                                                                                          
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart                                                                                          
00:02 +0: U10 (FR-010, CompositionRoot.registerSubscriptionDependencies) U10 — The composition root `registerSubscriptionDependencies` MUST                                                            
00:02 +1: U10 (FR-010, CompositionRoot.registerSubscriptionDependencies) U10 — The composition root `registerSubscriptionDependencies` MUST                                                            
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: f1048af1af201089b898911526577f68613fe04660ebdf0a2e40f5da6cfc9db0
- hash: edd178c83f55c4fffa7bc90babf7646bc5886c4db48930fd7a875927ebd8c08d

## Cycle: U10 (green)

- behavior: U10
- kind: green
- subject-hash: 2b9f79cdfe0a90a101350be0558142009ac939f85693db9d4ce0122fef585f9b
- criterion: FR-010
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart --plain-name "The composition root `registerSubscriptionDependencies` MUST"`
- exit: 0
- at: 2026-09-09T20:12:10.461921Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart                                                                                          
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart                                                                                          
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u10_test.dart                                                                                          
00:02 +0: U10 (FR-010, CompositionRoot.registerSubscriptionDependencies) U10 — The composition root `registerSubscriptionDependencies` MUST                                                            
00:02 +1: U10 (FR-010, CompositionRoot.registerSubscriptionDependencies) U10 — The composition root `registerSubscriptionDependencies` MUST                                                            
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: edd178c83f55c4fffa7bc90babf7646bc5886c4db48930fd7a875927ebd8c08d
- hash: 9f20dc6b075b36d6393bc6145e249c2bacd3cc6fbfd74f06db59ef5c9bd5d2da

## Cycle: U11 (green)

- behavior: U11
- kind: green
- evidence: issue #1162 re-certification — the subject was hand-implemented after the certified red; this green evidence binds the NEW subject shape with the passing transcript
- subject-hash: 400c6b0f71724af0c233eff84107e800bd2b33a7de0499fb3df66e26eb2ccddb
- criterion: FR-011
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart --plain-name "The `InMemorySubscriptionStore` default MUST honor: catalog"`
- exit: 0
- at: 2026-09-09T20:12:14.907185Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:02 +0: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                                                                           
00:02 +1: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                                                                           
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 7b5f571937c22deb260268b4124c24165bd18acc28c5c8962180c8a457d411a5
- hash: aba63a1c3cb7f0c9976fadd6f3c8a2b44212aac1e870b88541dc7620c74cabff

## Cycle: U11 (green)

- behavior: U11
- kind: green
- subject-hash: 400c6b0f71724af0c233eff84107e800bd2b33a7de0499fb3df66e26eb2ccddb
- criterion: FR-011
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart --plain-name "The `InMemorySubscriptionStore` default MUST honor: catalog"`
- exit: 0
- at: 2026-09-09T20:12:19.146812Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u11_test.dart                                                                                          
00:02 +0: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                                                                           
00:02 +1: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                                                                           
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: aba63a1c3cb7f0c9976fadd6f3c8a2b44212aac1e870b88541dc7620c74cabff
- hash: e744fb4390ee9599d4169d4138fd57aa4379c959a277108dae48db1d0a7ed7c5

## Cycle: A1 (green)

- behavior: A1
- kind: green
- subject-hash: 03da695e9d0518ce5a3355b635f94f32ee21451f6b48598faba2c933172a5233
- criterion: AC-1
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart --plain-name "the granted entitlement is owned by the app account and `hasEntitlement` is true for that user only."`
- exit: 0
- at: 2026-09-09T20:13:50.427903Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart                                                                                           
00:04 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart                                                                                           
00:05 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart                                                                                           
00:06 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart                                                                                           
00:07 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart                                                                                           
00:08 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart                                                                                           
00:09 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart                                                                                           
00:10 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart                                                                                           
00:11 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart                                                                                           
00:12 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart                                                                                           
00:13 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart                                                                                           
00:14 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart                                                                                           
00:15 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/a1_test.dart                                                                                           
00:15 +0: A1 (AC-1) A1 — the granted entitlement is owned by the app account and `hasEntitlement` is true for that user only.                                                                          
00:15 +1: A1 (AC-1) A1 — the granted entitlement is owned by the app account and `hasEntitlement` is true for that user only.                                                                          
00:15 +1: All tests passed!
```
- generation:
  - step: /Users/arrrrny/.local/bin/zfa tdd compose A1 --feature 001-subscription-port
    exit: 0
    purpose: compose subject of behavior A1 against 11 green unit subject(s)
  - step: /Users/arrrrny/.local/bin/zfa build
    exit: 0
    purpose: build composed code for behavior A1
- suite: baseline=1 guard=0 new=(none)

- schema: 1
- prev-hash: 5fe2661c89078cd1b75f029496bc95d39b63ec0ac42ae21433604ac55b06bfc6
- hash: ccf3e49a4239987d724128c8c2a371a51bf3bfcab849742b5e1a5955f34d5d45

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T20:13:59.798584Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:02 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 2e6c67d0780ca614d2d60690c59e5996d79b98fa863a4f0d1f4a9d4106fd4e1a
- hash: d177a05daf252cabe2924b5d3fe47dc7d6c9f56a77414c1c6d725849d167e842

## Cycle: U2 (green)

- behavior: U2
- kind: green
- subject-hash: f2c955dca9f164c66fbeda5b6c39c0f57c3ffc7aa3592227b1d931b65d93adfc
- criterion: FR-002, SubscriptionService.purchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart --plain-name "`SubscriptionService.purchase` MUST map a successful store"`
- exit: 0
- at: 2026-09-09T20:14:09.606168Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u2_test.dart                                                                                           
00:03 +0: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:03 +1: U2 (FR-002, SubscriptionService.purchase) U2 — `SubscriptionService.purchase` MUST map a successful store                                                                                    
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 655e917b95a6ca7ac856d257fca0d4644d25165a9e5459e5b5c2c5f0eca89fb5
- hash: 35dbb993a35ba2ad8afce2111ae2b87b37aad934d45c668c69bb528c0692421b

## Cycle: U3 (green)

- behavior: U3
- kind: green
- subject-hash: 8ccb0064949d84494b5791f472756e39e1f274581ddf5ff73ca16f0a1e2dcb8b
- criterion: FR-003, SubscriptionService.finishPurchase
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart --plain-name "`SubscriptionService.finishPurchase` MUST acknowledge via the"`
- exit: 0
- at: 2026-09-09T20:14:20.804832Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u3_test.dart                                                                                           
00:03 +0: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:03 +1: U3 (FR-003, SubscriptionService.finishPurchase) U3 — `SubscriptionService.finishPurchase` MUST acknowledge via the                                                                           
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 37db80163161951121137cfad0144f68085a1cc5bce7e99024359d305d6463e9
- hash: 541d7379c40675336bb5cbdf21dc8be422d0febeaa8a7dbd14981a7b71dc7ffb

## Cycle: U4 (green)

- behavior: U4
- kind: green
- subject-hash: e002c13d399257a7129d10acccc65a164e5af4ceef999a9d0aaca494810697c2
- criterion: FR-004, SubscriptionService.restoreFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart --plain-name "`SubscriptionService.restoreFor(userId)` MUST return the store's"`
- exit: 0
- at: 2026-09-09T20:14:31.017118Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u4_test.dart                                                                                           
00:02 +0: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:03 +0: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:03 +1: U4 (FR-004, SubscriptionService.restoreFor) U4 — `SubscriptionService.restoreFor(userId)` MUST return the store's                                                                            
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: ca64b2240aefb701df5d65fc69d58ed46a7bf658c055e48980ac8ef7a666065a
- hash: 7e1d7587ccc50f5dc59670750d6b1972873cd4b634eac2ee827f711596abc812

## Cycle: U5 (green)

- behavior: U5
- kind: green
- subject-hash: 508b3581a7e6d2c95e1fbdc14c438dd0fe43ea208b1ff85569f1989e1909eead
- criterion: FR-005, SubscriptionService.entitlementsFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart --plain-name "Entitlement state derivation against the injectable clock MUST"`
- exit: 0
- at: 2026-09-09T20:14:39.445461Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u5_test.dart                                                                                           
00:02 +0: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:02 +1: U5 (FR-005, SubscriptionService.entitlementsFor) U5 — Entitlement state derivation against the injectable clock MUST                                                                         
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 3cc0690e52bd7aefcd53c7f006eea302438f523d96f373f88249141b757ee83b
- hash: 7e1feaa7ac0b2a3d6a044f865231fd8d9fb3270e3d2a92ff7c015737f7c43951

## Cycle: U6 (green)

- behavior: U6
- kind: green
- subject-hash: 375e8b20147afa4dad01a3aa03d6d3ed772061def506941e4ce71f0cce09e539
- criterion: FR-006
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart --plain-name "The `PurchaseState` enum MUST gain a `revoked` value and a store"`
- exit: 0
- at: 2026-09-09T20:14:47.233861Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u6_test.dart                                                                                           
00:02 +0: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                        
00:02 +1: U6 (FR-006, SubscriptionService.hasEntitlement) U6 — The `PurchaseState` enum MUST gain a `revoked` value and a store                                                                        
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: d1b0482a0e3741ea2e1994767b151e3203a196616978222939c9829901556e4b
- hash: e4679de3c99e360898ad5374f21fefe6a819d365538cebec68357bbbfe36b84a

## Cycle: U7 (green)

- behavior: U7
- kind: green
- subject-hash: ce5fa723c2e9a88e933b14124f99d24eb222140a9415b4901e921100bc923539
- criterion: FR-007
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart --plain-name "Store failures MUST surface as the typed"`
- exit: 0
- at: 2026-09-09T20:14:55.248388Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u7_test.dart                                                                                           
00:02 +0: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                                                                        
00:02 +1: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                                                                        
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: cd5441f81a6d5027dc2c59ff345f27d46ee7fb05808ecc4af498fe87d656ad14
- hash: 1158c6cda5deceaad9ccc578a68aaf64363c9e192cc007c1d3d9beafb820ba95

## Cycle: U8 (green)

- behavior: U8
- kind: green
- subject-hash: 8ed2af438fe8ffd064d0eebb714264ec951bb08968b0950050d8dcc6e85ff28c
- criterion: FR-008, SubscriptionService.snapshotFor
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart --plain-name "`SubscriptionService.snapshotFor(userId)` MUST return a snapshot"`
- exit: 0
- at: 2026-09-09T20:15:03.716044Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:03 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u8_test.dart                                                                                           
00:03 +0: U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot                                                                           
00:03 +1: U8 (FR-008, SubscriptionService.snapshotFor) U8 — `SubscriptionService.snapshotFor(userId)` MUST return a snapshot                                                                           
00:03 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 557aa7a4a871029a3cc497e9ba5270f09c8dfe40d30099b6e7ce1f16fabda5a9
- hash: 1233c964b663396bfed0f88ef9ad8ffa18b65fb7996270eb408328bc18ce3c84

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-007
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T20:15:32.133670Z
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:06 +28: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:06 +28: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:06 +29: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:06 +29: loading test/tdd/001-subscription-port/u11_test.dart                                                                                                                                        
00:06 +29: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:06 +30: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:06 +30: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:06 +30: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:06 +31: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:06 +31: All tests passed!
re-proof: full
receipts refreshed: 2 receipted artifact(s) re-hashed (sanctioned refactor provenance, issue #1311)
applied: 3 action(s), 1 with file changes.
```
actions:
- action: build
  command: `/Users/arrrrny/.local/bin/zfa build`
  exit: 0
  changed: (none)
- action: format
  command: `dart format lib/`
  exit: 0
  changed: lib/src/data/datasources/entitlement/entitlement_mock_datasource.dart, lib/tdd/001-subscription-port/a1_subject.dart
- action: fix
  command: `dart fix --apply lib/`
  exit: 0
  changed: (none)

- schema: 1
- prev-hash: 53b25e37975669c6b082163a2a15698cef475c1ed48dd40b7f604d22aec6b6ba
- hash: 8a4fb8b2304e0322e0a16b82a508be09478d5df551349aa183849cb72c91b458

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T20:16:06.899285Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:05 +28: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:05 +28: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:05 +29: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:05 +29: loading test/tdd/001-subscription-port/u11_test.dart                                                                                                                                        
00:05 +29: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:05 +30: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:05 +30: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:05 +30: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:05 +31: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:05 +31: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 8a4fb8b2304e0322e0a16b82a508be09478d5df551349aa183849cb72c91b458
- hash: 107a77c0780483bcbd00e7b6f762dc146910174d4719ec40fe25b0158223b358

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T20:16:34.912797Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:06 +28: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:06 +28: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:06 +29: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:06 +29: loading test/tdd/001-subscription-port/u11_test.dart                                                                                                                                        
00:06 +29: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:06 +30: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:06 +30: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:06 +30: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:06 +31: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:06 +31: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 107a77c0780483bcbd00e7b6f762dc146910174d4719ec40fe25b0158223b358
- hash: c4f9fa763bc27240bea76ec87e84b9124b2dbbc884f615c32079e07df9931685

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T20:17:00.280964Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:05 +28: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:05 +28: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:05 +29: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:05 +29: loading test/tdd/001-subscription-port/u11_test.dart                                                                                                                                        
00:05 +29: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:05 +30: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:05 +30: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:05 +30: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:05 +31: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:05 +31: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: c4f9fa763bc27240bea76ec87e84b9124b2dbbc884f615c32079e07df9931685
- hash: 1f8b5b0521cc7c4988543a16c4911b381687401bf4c4b351f6c74d4c92008d48

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T20:17:24.814916Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:04 +28: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:04 +28: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:04 +29: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:04 +29: loading test/tdd/001-subscription-port/u11_test.dart                                                                                                                                        
00:04 +29: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:04 +30: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:04 +30: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:04 +30: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:04 +31: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:04 +31: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 1f8b5b0521cc7c4988543a16c4911b381687401bf4c4b351f6c74d4c92008d48
- hash: 05ec3c8dd9df64764364d6f033469643b4fdd3ef0055dccfe9663162381fb36c

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T20:17:47.792246Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:04 +28: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:04 +28: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:04 +29: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:04 +29: loading test/tdd/001-subscription-port/u11_test.dart                                                                                                                                        
00:04 +29: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:04 +30: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:04 +30: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:04 +30: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:04 +31: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:04 +31: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 05ec3c8dd9df64764364d6f033469643b4fdd3ef0055dccfe9663162381fb36c
- hash: 9e1bdf9f5f9202defdabd0a5e94f6074e66048bcc557d220b61749804136e978

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T20:18:09.320750Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:04 +28: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:04 +28: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:04 +29: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:04 +29: loading test/tdd/001-subscription-port/u11_test.dart                                                                                                                                        
00:04 +29: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:04 +30: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:04 +30: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:04 +30: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:04 +31: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:04 +31: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: 9e1bdf9f5f9202defdabd0a5e94f6074e66048bcc557d220b61749804136e978
- hash: bf279b06311293ce23094160a979b54fa1ea49e2bb4f95417933eaf768747adb

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T20:18:30.871565Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:04 +28: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:04 +28: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:04 +29: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:04 +29: loading test/tdd/001-subscription-port/u11_test.dart                                                                                                                                        
00:04 +29: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:04 +30: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:04 +30: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:04 +30: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:04 +31: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:04 +31: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: bf279b06311293ce23094160a979b54fa1ea49e2bb4f95417933eaf768747adb
- hash: fefa60b49fe1d6bac9cc0aac2ae989df8ff6256cfe199458776ae982c14e5ff9

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T20:18:49.208320Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:03 +28: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:03 +28: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:03 +29: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:03 +29: loading test/tdd/001-subscription-port/u11_test.dart                                                                                                                                        
00:03 +29: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:03 +30: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:03 +30: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:03 +30: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:03 +31: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:03 +31: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: fefa60b49fe1d6bac9cc0aac2ae989df8ff6256cfe199458776ae982c14e5ff9
- hash: a4a726a5c2fe3eb819f0923b4dbdf6246a578db1bce93bd79468b3d9305d475e

## Two-cycle run: 001-subscription-port

- feature: 001-subscription-port
- engine-receipt: 04-engine-receipt.json (verdict: green)
- skin-receipt: 04-skin-receipt.json (verdict: green)
- at: 2026-09-09T20:18:49.316489Z

## Cycle: 001-subscription-port-refactor (refactor)

- behavior: 001-subscription-port-refactor
- kind: refactor
- criterion: FR-008
- test: test/
- command: `dart test`
- exit: 0
- at: 2026-09-09T20:19:40.148349Z
- no-op: true
- output:
```
preflight: green
re-proof: green
re-proof verdict: green (exit 0)
re-proof retries: 0
re-proof output tail (stdout+stderr, truncated):
...(truncated)
00:03 +28: loading test/tdd/001-subscription-port/u7_test.dart                                                                                                                                         
00:03 +28: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:03 +29: test/tdd/001-subscription-port/u7_test.dart: U7 (FR-007, SubscriptionException.code) U7 — Store failures MUST surface as the typed                                                          
00:03 +29: loading test/tdd/001-subscription-port/u11_test.dart                                                                                                                                        
00:03 +29: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:03 +30: test/tdd/001-subscription-port/u11_test.dart: U11 (FR-011, InMemorySubscriptionStore.purchase) U11 — The `InMemorySubscriptionStore` default MUST honor: catalog                            
00:03 +30: loading test/tdd/001-subscription-port/u1_test.dart                                                                                                                                         
00:03 +30: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:03 +31: test/tdd/001-subscription-port/u1_test.dart: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                    
00:03 +31: All tests passed!
re-proof: full
applied: 0 actions.
```

- schema: 1
- prev-hash: a4a726a5c2fe3eb819f0923b4dbdf6246a578db1bce93bd79468b3d9305d475e
- hash: 67f23b04468f76fcf45fee0ac797bf62947712f26454433ee6799cb34daa8e84

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T20:20:44.019427Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:02 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: d177a05daf252cabe2924b5d3fe47dc7d6c9f56a77414c1c6d725849d167e842
- hash: 719ac9d9f8775cd3dae32ee75cdaa5cb9b3bdd93b414c6e319a9671b3e25343d

## Cycle: U1 (green)

- behavior: U1
- kind: green
- evidence: issue #1162 re-certification — the subject was hand-implemented after the certified red; this green evidence binds the NEW subject shape with the passing transcript
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T20:22:16.312218Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:02 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 719ac9d9f8775cd3dae32ee75cdaa5cb9b3bdd93b414c6e319a9671b3e25343d
- hash: 8f570ebf53a11b40cb24e6d77ed370cd4fafb2d8c79359062636838987fdcb2f

## Cycle: U1 (green)

- behavior: U1
- kind: green
- subject-hash: 333c34aa13f78d40977e0a619be8e98ed55775d9040a63b7d8a6114f5a38a6aa
- criterion: FR-001, SubscriptionService.products
- test: /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart
- command: `dart test /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart --plain-name "`SubscriptionService.products` MUST return the store catalog"`
- exit: 0
- at: 2026-09-09T20:22:20.320942Z
- output:
```
00:00 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:01 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: loading /Users/arrrrny/Developer/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart                                                                                           
00:02 +0: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:02 +1: U1 (FR-001, SubscriptionService.products) U1 — `SubscriptionService.products` MUST return the store catalog                                                                                  
00:02 +1: All tests passed!
```
- generation:
  (none)
- suite: baseline=0 guard=0 new=(none)

- schema: 1
- prev-hash: 8f570ebf53a11b40cb24e6d77ed370cd4fafb2d8c79359062636838987fdcb2f
- hash: 7432f46ac8ed70c0a77911e9d858269eda705d1db90424c272fdb3d631b0ec58

