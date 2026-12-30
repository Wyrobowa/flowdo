import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'defaults_provider.dart';

/// The one product, under this id in both App Store Connect and Google Play.
const extrasProductId = 'flowdo_extras';

/// The phone's store, or null where Flowdo sells nothing.
final storeProvider = Provider<InAppPurchase?>((ref) {
  if (kIsWeb) return null;
  return switch (defaultTargetPlatform) {
    TargetPlatform.android || TargetPlatform.iOS => InAppPurchase.instance,
    _ => null,
  };
});

enum ExtrasStatus {
  /// Asking the store for the price.
  loading,

  /// The price is known and the purchase can start.
  ready,

  /// The store, or the product in it, could not be reached.
  unavailable,

  /// The store's own payment sheet is up, or a restore is running.
  busy,

  /// Waiting for the payment, or for a parent, outside the app.
  pending,
}

/// What came of the last thing the user asked for, when it was not a purchase.
enum ExtrasProblem { failed, nothingToRestore }

class ExtrasState {
  const ExtrasState({
    this.unlocked = false,
    this.status = ExtrasStatus.loading,
    this.price,
    this.problem,
  });

  final bool unlocked;
  final ExtrasStatus status;

  /// As the store writes it, in the user's own currency.
  final String? price;
  final ExtrasProblem? problem;

  /// [problem] never carries over: it belongs to one attempt.
  ExtrasState copyWith({
    bool? unlocked,
    ExtrasStatus? status,
    String? price,
    ExtrasProblem? problem,
  }) => ExtrasState(
    unlocked: unlocked ?? this.unlocked,
    status: status ?? this.status,
    price: price ?? this.price,
    problem: problem,
  );
}

/// The one-time purchase: the home screen widget and the colour themes.
///
/// The store keeps the record of who paid. The phone remembers the answer, so
/// the extras work offline and are there on the first frame.
class ExtrasNotifier extends StateNotifier<ExtrasState> {
  ExtrasNotifier(this._ref) : super(_read(preloadedPreferences)) {
    if (preloadedPreferences == null) _load();
  }

  static const _key = 'extras_unlocked';

  /// How long the store gets to deliver what a restore found.
  static const _restoreGrace = Duration(seconds: 1);

  final Ref _ref;
  StreamSubscription<List<PurchaseDetails>>? _purchases;
  ProductDetails? _product;

  InAppPurchase? get _store => _ref.read(storeProvider);

  static ExtrasState _read(SharedPreferences? prefs) =>
      ExtrasState(unlocked: prefs?.getBool(_key) ?? false);

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted && prefs.getBool(_key) == true) {
      state = state.copyWith(unlocked: true);
    }
  }

  /// Starts listening to the store. Called once, as the app starts: a payment
  /// can complete while Flowdo is closed, and Google returns the money for one
  /// the app does not confirm within three days.
  Future<void> connect() async {
    final store = _store;
    if (store == null || _purchases != null) return;
    _purchases = store.purchaseStream.listen(
      _onPurchases,
      onError: (Object e) => debugPrint('The store reported: $e'),
    );
    try {
      // Silent on both stores. Also what unlocks the extras on a new phone.
      if (await store.isAvailable()) await store.restorePurchases();
    } catch (e) {
      debugPrint('Could not check for earlier purchases: $e');
    }
  }

  /// Asks the store for the price, for the screen that sells the extras.
  Future<void> loadProduct() async {
    if (state.unlocked) return;
    if (state.status != ExtrasStatus.pending) {
      state = state.copyWith(status: ExtrasStatus.loading);
    }
    ProductDetails? product;
    try {
      final store = _store;
      if (store != null && await store.isAvailable()) {
        final found = await store.queryProductDetails({extrasProductId});
        product = found.productDetails.firstOrNull;
        if (product == null) {
          debugPrint('The store has no $extrasProductId: ${found.error}');
        }
      }
    } catch (e) {
      debugPrint('Could not load the product: $e');
    }
    if (!mounted) return;
    _product = product;
    state = state.copyWith(
      price: product?.price,
      status: state.status == ExtrasStatus.pending
          ? ExtrasStatus.pending
          : product == null
          ? ExtrasStatus.unavailable
          : ExtrasStatus.ready,
    );
  }

  Future<void> buy() async {
    final product = _product;
    final store = _store;
    if (product == null || store == null) return;
    state = state.copyWith(status: ExtrasStatus.busy);
    var started = false;
    try {
      started = await store.buyNonConsumable(
        purchaseParam: PurchaseParam(productDetails: product),
      );
    } catch (e) {
      debugPrint('Could not start the purchase: $e');
    }
    // Started, the outcome arrives through [_onPurchases].
    if (!started) _settle(ExtrasProblem.failed);
  }

  Future<void> restore() async {
    final store = _store;
    if (store == null) return;
    state = state.copyWith(status: ExtrasStatus.busy);
    try {
      await store.restorePurchases();
    } catch (e) {
      debugPrint('Could not restore: $e');
      _settle(ExtrasProblem.failed);
      return;
    }
    await Future<void>.delayed(_restoreGrace);
    _settle(ExtrasProblem.nothingToRestore);
  }

  /// Ends a [ExtrasStatus.busy] stretch, unless something else already has.
  void _settle([ExtrasProblem? problem]) {
    if (!mounted || state.unlocked || state.status != ExtrasStatus.busy) return;
    state = state.copyWith(
      status: _product == null ? ExtrasStatus.unavailable : ExtrasStatus.ready,
      problem: problem,
    );
  }

  Future<void> _onPurchases(List<PurchaseDetails> purchases) async {
    for (final purchase in purchases) {
      switch (_statusOf(purchase)) {
        case PurchaseStatus.canceled:
          _settle();
        case PurchaseStatus.error:
          _settle(ExtrasProblem.failed);
        case _ when purchase.productID != extrasProductId:
          break;
        case PurchaseStatus.pending:
          // Cash at a shop, or a child waiting for a parent's approval. The
          // store sends the purchase itself once it goes through.
          if (mounted && !state.unlocked) {
            state = state.copyWith(status: ExtrasStatus.pending);
          }
        case PurchaseStatus.purchased || PurchaseStatus.restored:
          await _unlock();
          await _confirm(purchase);
      }
    }
  }

  /// Google Play hands back a payment still under way as restored.
  static PurchaseStatus _statusOf(PurchaseDetails purchase) =>
      purchase is GooglePlayPurchaseDetails &&
          purchase.billingClientPurchase.purchaseState !=
              PurchaseStateWrapper.purchased &&
          purchase.status != PurchaseStatus.canceled &&
          purchase.status != PurchaseStatus.error
      ? PurchaseStatus.pending
      : purchase.status;

  Future<void> _unlock() async {
    if (mounted) {
      state = state.copyWith(unlocked: true, status: ExtrasStatus.ready);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, true);
  }

  /// Tells the store the extras were delivered. If this fails, the store
  /// brings the purchase up again at the next start.
  Future<void> _confirm(PurchaseDetails purchase) async {
    if (!purchase.pendingCompletePurchase) return;
    try {
      await _store?.completePurchase(purchase);
    } catch (e) {
      debugPrint('Could not confirm the purchase: $e');
    }
  }

  @override
  void dispose() {
    _purchases?.cancel();
    super.dispose();
  }
}

final extrasProvider = StateNotifierProvider<ExtrasNotifier, ExtrasState>(
  ExtrasNotifier.new,
);

final extrasUnlockedProvider = Provider<bool>(
  (ref) => ref.watch(extrasProvider.select((s) => s.unlocked)),
);
