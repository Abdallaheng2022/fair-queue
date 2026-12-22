// Thin wrappers over the Supabase RPCs in supabase/migrations; results are JSON maps.
import 'package:flutter/widgets.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'l10n/app_localizations.dart';

typedef Json = Map<String, dynamic>;

SupabaseClient get _db => Supabase.instance.client;

Future<dynamic> _rpc(String fn, [Json? params]) => _db.rpc(fn, params: params);

/// Shortest time between two renewal checks of one organization.
const renewalCheckEvery = Duration(minutes: 5);

/// True when the caller is the organization's admin, its paid period has ended, and no check ran lately.
bool renewalDue(Json org, DateTime now, DateTime? lastCheck) {
  final until = DateTime.tryParse(org['plan_until'] ?? '');
  return org['my_role'] == 'admin' &&
      until != null &&
      !until.isAfter(now) &&
      (lastCheck == null || now.difference(lastCheck) >= renewalCheckEvery);
}

class Api {
  /// Organization page. When its admin opens it after the paid period ended, asks the server to
  /// check the store for a renewal first, so a subscription that renewed keeps its plan.
  static Future<Json?> getOrg(String slug) async {
    final org = await _rpc('get_org', {'p_slug': slug}) as Json?;
    if (org == null || !renewalDue(org, DateTime.now(), _renewalChecked[org['id']])) return org;
    _renewalChecked[org['id']] = DateTime.now();
    try {
      final r = await _db.functions.invoke('verify-purchase', body: {'org': org['id'], 'refresh': true});
      if ((r.data as Json)['plan'] == null) return org;
      return await _rpc('get_org', {'p_slug': slug}) as Json?;
    } catch (e) {
      debugPrint('renewal check failed: $e');
      return org;
    }
  }

  /// Last renewal check per organization id, so a really ended subscription isn't asked about on every load.
  static final _renewalChecked = <String, DateTime>{};

  /// This month's registrations, limit and grace deadline for an organization (admin only).
  static Future<Json> orgUsage(String org) async =>
      await _rpc('org_usage', {'p_org': org}) as Json;
  /// Monthly registrations included in each plan, from the server's limits table.
  static Future<Json> planVolumes() async => await _rpc('plan_volumes') as Json;
  static Future<List> myOrgs() async => await _rpc('my_orgs') as List;
  static Future<List> myEntries() async => await _rpc('my_entries') as List;
  static Future<Json> getWindow(String id) async =>
      await _rpc('get_window', {'p_window': id}) as Json;

  static Future<String> createOrg(
    String slug,
    String name,
    String description,
  ) async =>
      await _rpc('create_org', {
            'p_slug': slug,
            'p_name': name,
            'p_description': description,
          })
          as String;

  static Future<void> addMember(String org, String email, String role) =>
      _rpc('add_member', {'p_org': org, 'p_email': email, 'p_role': role});

  static Future<void> saveService(
    String org,
    String? id,
    String name,
    String branch,
    String description,
    String mode,
    String? idLabel, {
    int seniorAfter = 3,
    int seniorShare = 50,
    int seniorDays = 90,
  }) => _rpc('save_service', {
    'p_org': org,
    'p_id': id,
    'p_name': name,
    'p_branch': branch,
    'p_description': description,
    'p_mode': mode,
    'p_id_label': idLabel,
    'p_senior_after': seniorAfter,
    'p_senior_share': seniorShare,
    'p_senior_days': seniorDays,
  });

  static Future<void> openWindow(
    String service,
    DateTime closesAt,
    List<DateTime> slots,
  ) => _rpc('open_window', {
    'p_service': service,
    'p_closes_at': closesAt.toUtc().toIso8601String(),
    'p_slots': [for (final s in slots) s.toUtc().toIso8601String()],
  });

  static Future<bool> register(
    String window,
    String name,
    String? identifier,
  ) async =>
      await _rpc('register', {
            'p_window': window,
            'p_name': name,
            'p_identifier': identifier,
          })
          as bool;

  static Future<void> draw(String window) => _rpc('draw', {'p_window': window});
  /// Deletes the signed-in account, its entries, and organizations where it is the only admin.
  static Future<void> deleteMyAccount() => _rpc('delete_my_account');
  static Future<void> cancelMine(String window) =>
      _rpc('cancel_mine', {'p_window': window});
  static Future<void> cancelEntry(String window, String fp) =>
      _rpc('cancel_entry', {'p_window': window, 'p_fp': fp});

  /// Staff mark that the holder of this code did not come.
  static Future<bool> markNoShow(String window, String code) async =>
      await _rpc('mark_no_show', {'p_window': window, 'p_code': code}) as bool;

  /// Sends a store purchase to the server, which verifies it and sets the plan.
  static Future<Json> verifyPurchase(String org, String product, String token) async =>
      (await _db.functions.invoke(
            'verify-purchase',
            body: {'org': org, 'product': product, 'token': token},
          )).data
          as Json;

  static Future<Json> checkCounter(
    String window,
    String code,
    String? identifier,
  ) async =>
      await _rpc('check_counter', {
            'p_window': window,
            'p_code': code,
            'p_identifier': identifier,
          })
          as Json;
}

/// Turns server and network errors into short messages in the app language.
String errorText(BuildContext context, Object e) => errorTextOf(AppLocalizations.of(context), e);

/// Same as [errorText] when only the translations are at hand (after an await).
String errorTextOf(AppLocalizations t, Object e) {
  final m = e.toString();
  final known = {
    'not allowed': t.errNotAllowed,
    'window closed': t.errWindowClosed,
    'window already open': t.errWindowOpen,
    'user not found': t.errUserNotFound,
    'invalid input': t.errInvalidInput,
    'sign in required': t.errSignIn,
    'organizations_slug_key': t.errSlugTaken,
    'organizations_slug_check': t.errSlugFormat,
    'Invalid login credentials': t.errLogin,
    'SocketException': t.errOffline,
    'plan required': t.errPlanRequired,
    'plan limit': t.errPlanLimit,
    'store unavailable': t.errStoreUnavailable,
    'no show penalty': t.errNoShowPenalty,
    'id required': t.errIdRequired,
  };
  for (final k in known.entries) {
    if (m.contains(k.key)) return k.value;
  }
  return t.errGeneric(m);
}
