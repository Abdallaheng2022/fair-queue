// Organization plans and their store subscriptions (Google Play Billing); the server verifies every purchase.
import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'api.dart';

/// Plans in order of power; each includes everything in the ones before it.
const plans = ['free', 'fair', 'seniority', 'business'];

/// Allocation modes each plan allows (mirrors private.require_mode on the server).
const planModes = {
  'free': ['fifo'],
  'fair': ['fifo', 'lottery', 'weighted'],
  'seniority': ['fifo', 'lottery', 'weighted', 'seniority'],
  'business': ['fifo', 'lottery', 'weighted', 'seniority'],
};

/// Store product id for each paid plan (create these subscriptions in Play Console).
const planProducts = {
  'fair': 'fq_fair_monthly',
  'seniority': 'fq_seniority_monthly',
  'business': 'fq_business_monthly',
};

/// Shown until the store answers, or where there is no store (web, emulator without Play).
const fallbackPrices = {'free': r'$0', 'fair': r'$3', 'seniority': r'$10', 'business': r'$30'};

/// Monthly registrations per plan until the server answers (mirrors private.plan_limits).
const fallbackVolumes = {'free': 200, 'fair': 1000, 'seniority': 5000, 'business': 20000};

/// Longest wait for the store to answer before giving up with 'store unavailable'.
const storeTimeout = Duration(seconds: 15);

/// Test builds (--dart-define=DEMO_BILLING=true) skip the store; the server must also allow demo tokens.
const demoBilling = bool.fromEnvironment('DEMO_BILLING');

/// True when the plan allows the mode.
bool planAllows(String plan, String mode) => planModes[plan]?.contains(mode) ?? false;

/// Subscriptions among the phone's store purchases that were bought for this organization.
List<GooglePlayPurchaseDetails> orgSubscriptions(List<GooglePlayPurchaseDetails> past, String orgId) => [
  for (final p in past)
    if (planProducts.containsValue(p.productID) &&
        p.status == PurchaseStatus.purchased &&
        p.billingClientPurchase.obfuscatedAccountId == orgId)
      p,
];

class Billing {
  static bool get _storeUsable => !kIsWeb && !demoBilling;

  /// True when Google Play billing answers on this device; false if it is missing or too slow.
  static Future<bool> _available() => InAppPurchase.instance
      .isAvailable()
      .timeout(storeTimeout, onTimeout: () => false);

  /// Monthly price per plan, in the store's local currency when available.
  static Future<Map<String, String>> prices() async {
    final out = Map.of(fallbackPrices);
    if (!_storeUsable || !await _available()) return out;
    final r = await InAppPurchase.instance
        .queryProductDetails(planProducts.values.toSet())
        .timeout(storeTimeout);
    for (final p in r.productDetails) {
      final plan = planProducts.entries.firstWhere((e) => e.value == p.id).key;
      out[plan] = p.price;
    }
    return out;
  }

  /// The organization's running store subscriptions on this phone (Android only).
  static Future<List<GooglePlayPurchaseDetails>> _owned(String orgId) async {
    if (defaultTargetPlatform != TargetPlatform.android) return const [];
    final r = await InAppPurchase.instance
        .getPlatformAddition<InAppPurchaseAndroidPlatformAddition>()
        .queryPastPurchases()
        .timeout(storeTimeout, onTimeout: () => throw Exception('store unavailable'));
    // Buying without knowing the current subscription could charge twice.
    if (r.error != null) throw Exception('store unavailable');
    return orgSubscriptions(r.pastPurchases, orgId);
  }

  /// Buys a plan for an organization, replacing its current subscription if it has one; completes once the server has verified it and set the plan.
  static Future<void> buy(String orgId, String plan) async {
    final product = planProducts[plan]!;
    if (!_storeUsable) {
      if (!demoBilling) throw Exception('store unavailable');
      await Api.verifyPurchase(orgId, product, 'demo-${DateTime.now().microsecondsSinceEpoch}');
      return;
    }
    final iap = InAppPurchase.instance;
    if (!await _available()) throw Exception('store unavailable');
    final details = await iap.queryProductDetails({product}).timeout(
      storeTimeout,
      onTimeout: () => throw Exception('store unavailable'),
    );
    if (details.productDetails.isEmpty) throw Exception('store unavailable');
    final owned = await _owned(orgId);
    for (final p in owned.where((p) => p.productID == product)) {
      // Already paid for (e.g. the app closed before the server heard of it): only verify it.
      await Api.verifyPurchase(orgId, product, p.verificationData.serverVerificationData);
      if (p.pendingCompletePurchase) await iap.completePurchase(p);
      return;
    }
    final done = Completer<void>();
    late final StreamSubscription<List<PurchaseDetails>> sub;
    sub = iap.purchaseStream.listen((list) async {
      for (final p in list.where((p) => p.productID == product)) {
        if (p.status == PurchaseStatus.purchased || p.status == PurchaseStatus.restored) {
          try {
            await Api.verifyPurchase(orgId, product, p.verificationData.serverVerificationData);
            if (p.pendingCompletePurchase) await iap.completePurchase(p);
            if (!done.isCompleted) done.complete();
          } catch (e) {
            if (!done.isCompleted) done.completeError(e);
          }
        } else if (p.status == PurchaseStatus.error || p.status == PurchaseStatus.canceled) {
          if (!done.isCompleted) done.completeError(Exception(p.error?.message ?? 'purchase cancelled'));
        }
      }
    });
    try {
      await iap.buyNonConsumable(
        purchaseParam: owned.isEmpty
            ? PurchaseParam(productDetails: details.productDetails.first, applicationUserName: orgId)
            : GooglePlayPurchaseParam(
                productDetails: details.productDetails.first,
                applicationUserName: orgId,
                // The new plan starts now; what is left of the old one is credited to it.
                changeSubscriptionParam: ChangeSubscriptionParam(
                  oldPurchaseDetails: owned.first,
                  replacementMode: ReplacementMode.withTimeProration,
                ),
              ),
      );
      await done.future;
    } finally {
      await sub.cancel();
    }
  }
}
