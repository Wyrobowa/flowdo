import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flowdo/extensions.dart';
import 'package:flowdo/main.dart';
import 'package:flowdo/providers/defaults_provider.dart';
import 'package:flowdo/providers/extras_provider.dart';
import 'package:flowdo/providers/theme_provider.dart';
import 'package:flowdo/router.dart';
import 'package:flowdo/screens/extras_screen.dart';
import 'package:flowdo/screens/splash_screen.dart';
import 'package:flowdo/theme.dart';

import 'support/contrast.dart';
import 'support/notification_stub.dart';

/// A store that sells the extras and does what the test tells it to.
class _FakeStore implements InAppPurchase {
  final purchases = StreamController<List<PurchaseDetails>>.broadcast();
  final confirmed = <PurchaseDetails>[];

  bool available = true;
  bool listed = true;
  bool starts = true;

  /// What a restore turns up.
  List<PurchaseDetails> owned = [];

  @override
  Stream<List<PurchaseDetails>> get purchaseStream => purchases.stream;

  @override
  Future<bool> isAvailable() async => available;

  @override
  Future<ProductDetailsResponse> queryProductDetails(Set<String> ids) async =>
      ProductDetailsResponse(
        productDetails: [
          if (listed)
            ProductDetails(
              id: ids.single,
              title: 'Extras',
              description: '',
              price: '9,99 zł',
              rawPrice: 9.99,
              currencyCode: 'PLN',
            ),
        ],
        notFoundIDs: [if (!listed) ids.single],
      );

  @override
  Future<bool> buyNonConsumable({required PurchaseParam purchaseParam}) async =>
      starts;

  @override
  Future<void> restorePurchases({String? applicationUserName}) async =>
      purchases.add(owned);

  @override
  Future<void> completePurchase(PurchaseDetails purchase) async =>
      confirmed.add(purchase);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

PurchaseDetails _purchase(
  PurchaseStatus status, {
  String id = extrasProductId,
}) => PurchaseDetails(
  productID: id,
  verificationData: PurchaseVerificationData(
    localVerificationData: '',
    serverVerificationData: '',
    source: 'test',
  ),
  transactionDate: null,
  status: status,
)..pendingCompletePurchase = status == PurchaseStatus.purchased;

/// As Google Play hands it back: always "restored", whatever its state.
PurchaseDetails _fromPlay(PurchaseStateWrapper state) =>
    GooglePlayPurchaseDetails.fromPurchase(
      PurchaseWrapper(
        orderId: 'order',
        packageName: 'com.wyrobowa.flowdo',
        purchaseTime: 0,
        purchaseToken: 'token',
        signature: '',
        products: const [extrasProductId],
        isAutoRenewing: false,
        originalJson: '',
        isAcknowledged: false,
        purchaseState: state,
      ),
    ).single..status = PurchaseStatus.restored;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _FakeStore store;
  late ProviderContainer container;

  Future<void> open([Map<String, Object> stored = const {}]) async {
    SharedPreferences.setMockInitialValues({
      'onboarding_done': true,
      ...stored,
    });
    await loadPreferences();
    container = ProviderContainer(
      overrides: [storeProvider.overrideWithValue(store)],
    );
    addTearDown(container.dispose);
  }

  setUp(() => store = _FakeStore());

  ExtrasState extras() => container.read(extrasProvider);
  ExtrasNotifier notifier() => container.read(extrasProvider.notifier);

  /// Ready to buy, with the store listened to.
  Future<void> openShop() async {
    await open();
    await notifier().connect();
    await notifier().loadProduct();
  }

  group('buying', () {
    test('shows the store\'s own price', () async {
      await openShop();
      expect(extras().price, '9,99 zł');
      expect(extras().status, ExtrasStatus.ready);
      expect(extras().unlocked, isFalse);
    });

    test('unlocks, is remembered and is confirmed to the store', () async {
      await openShop();
      await notifier().buy();
      expect(extras().status, ExtrasStatus.busy);
      expect(extras().unlocked, isFalse);

      store.purchases.add([_purchase(PurchaseStatus.purchased)]);
      await pumpEventQueue();
      expect(extras().unlocked, isTrue);
      expect(store.confirmed, hasLength(1));
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getBool('extras_unlocked'), isTrue);
    });

    test('cancelling goes back to the offer without a complaint', () async {
      await openShop();
      await notifier().buy();
      store.purchases.add([_purchase(PurchaseStatus.canceled, id: '')]);
      await pumpEventQueue();
      expect(extras().unlocked, isFalse);
      expect(extras().status, ExtrasStatus.ready);
      expect(extras().problem, isNull);
    });

    test('a failure says so and can be tried again', () async {
      await openShop();
      await notifier().buy();
      store.purchases.add([_purchase(PurchaseStatus.error)]);
      await pumpEventQueue();
      expect(extras().unlocked, isFalse);
      expect(extras().status, ExtrasStatus.ready);
      expect(extras().problem, ExtrasProblem.failed);

      store.starts = false;
      await notifier().buy();
      expect(extras().problem, ExtrasProblem.failed);
    });

    test('a payment under way unlocks only once it is through', () async {
      await openShop();
      await notifier().buy();
      store.purchases.add([_purchase(PurchaseStatus.pending)]);
      await pumpEventQueue();
      expect(extras().unlocked, isFalse);
      expect(extras().status, ExtrasStatus.pending);

      store.purchases.add([_purchase(PurchaseStatus.purchased)]);
      await pumpEventQueue();
      expect(extras().unlocked, isTrue);
    });

    test('another product unlocks nothing', () async {
      await openShop();
      store.purchases.add([_purchase(PurchaseStatus.purchased, id: 'other')]);
      await pumpEventQueue();
      expect(extras().unlocked, isFalse);
    });

    test('a store without the product is unavailable', () async {
      store.listed = false;
      await openShop();
      expect(extras().status, ExtrasStatus.unavailable);
      store.available = false;
      await notifier().loadProduct();
      expect(extras().status, ExtrasStatus.unavailable);
    });
  });

  group('an earlier purchase', () {
    test('comes back by itself on a new phone', () async {
      store.owned = [_purchase(PurchaseStatus.restored)];
      await open();
      await notifier().connect();
      await pumpEventQueue();
      expect(extras().unlocked, isTrue);
    });

    test('is there before the store is asked', () async {
      await open({'extras_unlocked': true});
      expect(extras().unlocked, isTrue);
    });

    test('paid for on Google Play is confirmed at the next start', () async {
      store.owned = [_fromPlay(PurchaseStateWrapper.purchased)];
      await open();
      await notifier().connect();
      await pumpEventQueue();
      expect(extras().unlocked, isTrue);
      expect(store.confirmed, hasLength(1));
    });

    test('not yet paid for on Google Play unlocks nothing', () async {
      store.owned = [_fromPlay(PurchaseStateWrapper.pending)];
      await open();
      await notifier().connect();
      await pumpEventQueue();
      expect(extras().unlocked, isFalse);
      expect(extras().status, ExtrasStatus.pending);
      expect(store.confirmed, isEmpty);
    });

    test('that does not exist is reported', () async {
      await openShop();
      await notifier().restore();
      expect(extras().unlocked, isFalse);
      expect(extras().problem, ExtrasProblem.nothingToRestore);
      expect(extras().status, ExtrasStatus.ready);
    });
  });

  test('a colour needs Extras', () async {
    await open({'palette': 'violet'});
    expect(container.read(paletteProvider), AppPalette.amber);
    await open({'palette': 'violet', 'extras_unlocked': true});
    expect(container.read(paletteProvider), AppPalette.violet);
  });

  testWidgets('from a locked colour to a violet app', (tester) async {
    stubNotificationPlugin();
    addTearDown(clearNotificationStub);
    addTearDown(() => SplashScreen.finished = false);
    await open();
    await notifier().connect();
    router.go('/settings');
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const FlowdoApp()),
    );
    await tester.pumpAndSettle();

    final violet = find.bySemanticsLabel('Violet, Extras');
    await tester.ensureVisible(violet);
    await tester.tap(violet);
    await tester.pumpAndSettle();
    expect(find.byType(ExtrasScreen), findsOneWidget);

    await tester.tap(find.text('Unlock for 9,99 zł'));
    await tester.pump();
    store.purchases.add([_purchase(PurchaseStatus.purchased)]);
    await tester.pumpAndSettle();
    expect(find.text('Extras are unlocked. Thank you!'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Violet'));
    await tester.pumpAndSettle();
    expect(
      Theme.of(tester.element(find.byType(ExtrasScreen))).colorScheme.primary,
      AppPalette.violet.light.colorScheme.primary,
    );
  });

  for (final palette in AppPalette.values) {
    test('${palette.name} is legible in light and dark', () {
      for (final theme in [palette.light, palette.dark]) {
        final cs = theme.colorScheme;
        for (final (ink, paper) in [
          (cs.primary, cs.surface),
          (cs.primary, cs.surfaceContainer),
          (cs.onPrimary, cs.primary),
          (cs.onPrimaryContainer, cs.primaryContainer),
        ]) {
          expect(contrastRatio(ink, paper), greaterThanOrEqualTo(4.5));
        }
        expect(contrastRatio(cs.primary.onFill, cs.primary), greaterThan(3));
      }
    });
  }
}
