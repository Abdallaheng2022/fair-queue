// Lottery tests, including a draw produced by the real Supabase SQL (weighted mode).
import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:fair_queue/lottery.dart';

const serverDraw =
    r'''{"id" : "cb673a35-8323-47ea-a3ac-7fca1e516aa3", "org_name" : "عيادة د. سامي", "org_slug" : "clinic-x", "service" : "كشف أول", "branch" : "الفرع الرئيسي", "mode" : "weighted", "id_label" : "رقم الهوية", "my_role" : "admin", "commit" : "f519529e3293c30116c9f04e699f8f7f5bafea52f2691c639999db4960d1c398", "seed" : "b04d34b130c81f0784d0d1cea5c6871ffc490a1f9fd59f5b9d99db10dba8b7f3", "closes_at" : "2026-12-13T06:58:05.386258+00:00", "open" : false, "attempts" : 2, "accepted" : 2, "slots" : 1, "ranked" : [{"fp" : "229d556e4b3629408d20d237a94f207df3aaba3f5817e00b47e4e6e8c906af69", "name" : "Ali", "weight" : 2, "cancelled" : false, "slot" : "2026-12-16T06:58:05.377222+00:00"}, {"fp" : "5fdff91be4299e7c6bca86dc55114298e3c13c87a3eef93dbc3eef6dc0f2ff10", "name" : "Omar", "weight" : 1, "cancelled" : false, "slot" : null}], "my" : null}''';

// A real seniority-mode board from supabase/tests/plans_seniority.sql: the first row holds a guaranteed slot.
const seniorityDraw = r'''{"id" : "195caef7-90da-421f-b561-5bd30e49a12d", "org_name" : "Plan test", "org_slug" : "plan-test", "service" : "Senior svc", "branch" : "", "mode" : "seniority", "id_label" : "ID", "my_role" : "admin", "senior_after" : 2, "senior_share" : 50, "commit" : "c4c720de6e5e85def69e181c16096d2ed2e37babfd1bea7ef8f8b05d764f03d6", "seed" : "d0e437f2b520748080d103309c0afbbd42673743479c9f0a38bd2b228382179c", "closes_at" : "2026-12-17T09:34:06.587978+00:00", "open" : false, "attempts" : 7, "accepted" : 7, "slots" : 2, "ranked" : [{"fp" : "05045f9d7ea61a87a3439cad3bc5feb5d8b1f179bd4609ee6c89c4a994739da8", "name" : "Person", "weight" : 5, "priority" : 4, "cancelled" : false, "slot" : "2026-12-19T14:34:06.587978+00:00"}, {"fp" : "eb9d087564d08703680b5bde808dde612835f3c5630545bac6f193babfdf3431", "name" : "Person", "weight" : 4, "priority" : 0, "cancelled" : false, "slot" : "2026-12-19T15:04:06.587978+00:00"}, {"fp" : "a270f189e331fa248cc6bc5d2f9848c0f7ca53736b5b8e9ac59097b91f578d57", "name" : "Person", "weight" : 2, "priority" : 0, "cancelled" : false, "slot" : null}, {"fp" : "9e2d9992322a8e18f061d65e4513f5bebd707864dd1fe5ef732869ce8f5aacdf", "name" : "Person", "weight" : 1, "priority" : 0, "cancelled" : false, "slot" : null}, {"fp" : "2f8bd68ef618f691ab2c8a206f992d0fdd131e5ba2045b5d86b547678248baf0", "name" : "Person", "weight" : 3, "priority" : 0, "cancelled" : false, "slot" : null}, {"fp" : "60fc96a7a9ca7e59b27a3e0df3383c580c720007bfd7248b3c58bca4cceb7db3", "name" : "Person", "weight" : 1, "priority" : 0, "cancelled" : false, "slot" : null}, {"fp" : "2efc639e7b4eece969a252eeeeb9e66bbedd68cd39bcb62050ff14c3ad9efa6c", "name" : "Person", "weight" : 2, "priority" : 0, "cancelled" : false, "slot" : null}], "my" : null}''';

void main() {
  test('server seniority draw verifies on device, and fails if priority is hidden', () {
    final j = jsonDecode(seniorityDraw);
    final rows = [
      for (final r in j['ranked'])
        (fp: r['fp'] as String, weight: r['weight'] as int, priority: r['priority'] as int),
    ];
    expect(rows.first.priority, greaterThan(0));
    final v = verifyDraw(j['commit'], j['seed'], rows);
    expect(v.commitOk, isTrue);
    expect(v.orderOk, isTrue);
    final hidden = [for (final r in rows) (fp: r.fp, weight: r.weight, priority: 0)];
    expect(verifyDraw(j['commit'], j['seed'], hidden).orderOk, isFalse);
  });

  test('server weighted draw verifies on device', () {
    final j = jsonDecode(serverDraw);
    final entries = [
      for (final r in j['ranked'])
        (fp: r['fp'] as String, weight: r['weight'] as int, priority: 0),
    ];
    final v = verifyDraw(j['commit'], j['seed'], entries);
    expect(v.commitOk, isTrue);
    expect(v.orderOk, isTrue);
  });

  test('tampered order fails', () {
    final j = jsonDecode(serverDraw);
    final entries = [
      for (final r in j['ranked'])
        (fp: r['fp'] as String, weight: r['weight'] as int, priority: 0),
    ].reversed.toList();
    expect(verifyDraw(j['commit'], j['seed'], entries).orderOk, isFalse);
  });

  test('more tickets never lower the chance', () {
    expect(score('s', 'fp', 3).compareTo(score('s', 'fp', 1)) <= 0, isTrue);
  });
}
