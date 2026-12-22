// Which store subscription a plan change replaces, and when a renewal check is due.
import 'package:fair_queue/api.dart';
import 'package:fair_queue/billing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';

GooglePlayPurchaseDetails purchase(String product, String? org, {PurchaseStateWrapper state = PurchaseStateWrapper.purchased}) =>
    GooglePlayPurchaseDetails.fromPurchase(
      PurchaseWrapper(
        orderId: 'o',
        packageName: 'com.fairqueue.app',
        purchaseTime: 0,
        purchaseToken: 'token-$product-$org',
        signature: '',
        products: [product],
        isAutoRenewing: true,
        originalJson: '{}',
        isAcknowledged: true,
        purchaseState: state,
        obfuscatedAccountId: org,
      ),
    ).single;

void main() {
  test('only this organization\'s paid subscriptions are replaced', () {
    final found = orgSubscriptions([
      purchase('fq_fair_monthly', 'org1'),
      purchase('fq_seniority_monthly', 'org2'),
      purchase('fq_business_monthly', null),
      purchase('something_else', 'org1'),
      purchase('fq_business_monthly', 'org1', state: PurchaseStateWrapper.pending),
    ], 'org1');
    expect([for (final p in found) p.productID], ['fq_fair_monthly']);
  });

  test('renewal check runs for an admin once the paid period ended', () {
    final now = DateTime.utc(2026, 12, 22);
    Json org(String role, String? until) => {'my_role': role, 'plan_until': until};
    expect(renewalDue(org('admin', '2026-12-21T00:00:00+00:00'), now, null), isTrue);
    expect(renewalDue(org('admin', '2026-12-23T00:00:00+00:00'), now, null), isFalse);
    expect(renewalDue(org('admin', null), now, null), isFalse);
    expect(renewalDue(org('staff', '2026-12-21T00:00:00+00:00'), now, null), isFalse);
    expect(renewalDue(org('admin', '2026-12-21T00:00:00+00:00'), now, now.subtract(const Duration(minutes: 1))), isFalse);
  });
}
