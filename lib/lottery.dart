// On-device lottery verification: same math as private.score/draw in the Supabase migration.
import 'dart:convert';
import 'package:crypto/crypto.dart';

/// SHA-256 of a string, as hex.
String sha256Hex(String text) => sha256.convert(utf8.encode(text)).toString();

/// Entry's score: the smallest of its ticket hashes (one ticket per weight unit).
String score(String seed, String fp, int weight) => [
  for (var i = 0; i < weight; i++) sha256Hex('$seed|$fp|$i'),
].reduce((a, b) => a.compareTo(b) <= 0 ? a : b);

/// One published board row: fingerprint, lottery tickets, and seniority priority (0 = none).
typedef Ranked = ({String fp, int weight, int priority});

/// Draw order: higher seniority priority first, then ascending score, ties broken by fingerprint.
List<String> rankEntries(String seed, List<Ranked> entries) {
  final scored = [
    for (final e in entries)
      (fp: e.fp, p: e.priority, s: score(seed, e.fp, e.weight)),
  ]..sort(
      (a, b) => a.p != b.p
          ? b.p.compareTo(a.p)
          : a.s != b.s
          ? a.s.compareTo(b.s)
          : a.fp.compareTo(b.fp),
    );
  return [for (final e in scored) e.fp];
}

/// Checks a published draw: the seed matches the commit, and the order recomputes exactly.
({bool commitOk, bool orderOk}) verifyDraw(
  String commit,
  String seed,
  List<Ranked> published,
) {
  final order = rankEntries(seed, published);
  var same = order.length == published.length;
  for (var i = 0; same && i < order.length; i++) {
    same = order[i] == published[i].fp;
  }
  return (commitOk: sha256Hex(seed) == commit, orderOk: same);
}
