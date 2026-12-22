// Organization plans: current plan, four plan cards with prices and features, a comparison table, and upgrading.
import 'package:flutter/material.dart';
import '../api.dart';
import '../billing.dart';
import '../widgets.dart';

/// How fully a plan offers a feature in the comparison table.
enum _Has { yes, partial, no }

/// Translated display name of a plan.
String planName(BuildContext context, String plan) => switch (plan) {
  'fair' => context.t.plansNameFair,
  'seniority' => context.t.plansNameSeniority,
  'business' => context.t.plansNameBusiness,
  _ => context.t.plansNameFree,
};

/// Plan cards, comparison table and the upgrade button for one organization.
class PlansScreen extends StatefulWidget {
  final Json org;
  final VoidCallback? onChanged;
  const PlansScreen({super.key, required this.org, this.onChanged});
  @override
  State<PlansScreen> createState() => _PlansScreenState();
}

class _PlansScreenState extends State<PlansScreen> {
  late String _plan = widget.org['plan'] ?? 'free';
  Map<String, String> _prices = Map.of(fallbackPrices);
  Map<String, int?> _volumes = Map.of(fallbackVolumes);
  String? _buying; // plan whose purchase is in progress

  @override
  void initState() {
    super.initState();
    Api.planVolumes()
        .then((v) {
          if (mounted) {
            setState(() => _volumes = v.map((k, n) => MapEntry(k, n as int?)));
          }
        })
        .catchError((_) {});
    Billing.prices()
        .then((p) {
          if (mounted) setState(() => _prices = p);
        })
        .catchError((_) {});
  }

  /// Buys a plan, then reloads the organization to show the plan the server set.
  Future<void> _buy(String plan) async {
    final t = context.t;
    setState(() => _buying = plan);
    final ok = await runOk(context, () async {
      await Billing.buy(widget.org['id'], plan);
      final o = await Api.getOrg(widget.org['slug']);
      _plan = o?['plan'] ?? plan;
    }, done: t.plansUpgraded(planName(context, plan)));
    if (!mounted) return;
    setState(() => _buying = null);
    if (!ok) return;
    widget.onChanged?.call();
  }

  /// Features listed on each plan card: (text, plan where it starts).
  List<(String, String)> _features(BuildContext context) {
    final t = context.t;
    return [
      (t.plansFeatFifo, 'free'),
      (t.plansFeatOneEntry, 'free'),
      (t.plansFeatSlotOwner, 'free'),
      (t.plansFeatReassign, 'free'),
      (t.plansFeatLottery, 'fair'),
      (t.plansFeatWeighted, 'fair'),
      (t.plansFeatVerifiable, 'fair'),
      (t.plansFeatNoSprint, 'fair'),
      (t.plansFeatBots, 'fair'),
      (t.plansFeatSeniority, 'seniority'),
      (t.plansFeatNoShow, 'seniority'),
    ];
  }

  bool _includes(String plan, String from) =>
      plans.indexOf(plan) >= plans.indexOf(from);

  Widget _card(BuildContext context, String plan) {
    final t = context.t;
    final cs = Theme.of(context).colorScheme;
    final current = plan == _plan;
    final higher = plans.indexOf(plan) > plans.indexOf(_plan);
    return Panel(
      color: current ? cs.primaryContainer : null,
      children: [
        Row(
          children: [
            Expanded(child: Heading(planName(context, plan))),
            if (current) Tag(t.plansCurrent, color: cs.primary),
          ],
        ),
        Text(
          t.plansPerMonth(_prices[plan] ?? fallbackPrices[plan]!),
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: cs.primary,
          ),
        ),
        Text(switch (plan) {
          'fair' => t.plansSuitsFair,
          'seniority' => t.plansSuitsSeniority,
          'business' => t.plansSuitsBusiness,
          _ => t.plansSuitsFree,
        }, style: TextStyle(color: cs.onSurfaceVariant)),
        Row(
          spacing: 8,
          children: [
            Icon(Icons.groups_outlined, size: 20, color: cs.primary),
            Expanded(
              child: Text(
                _volumes[plan] == null
                    ? t.plansMonthlyUnlimited
                    : t.plansMonthly('${_volumes[plan]}'),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        for (final (text, from) in _features(context))
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              Icon(
                _includes(plan, from)
                    ? Icons.check_circle
                    : Icons.cancel_outlined,
                size: 20,
                color: _includes(plan, from) ? cs.primary : cs.outline,
              ),
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(
                    color: _includes(plan, from) ? null : cs.outline,
                  ),
                ),
              ),
            ],
          ),
        if (!current && plan != 'free')
          FilledButton.icon(
            icon: _buying == plan
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.workspace_premium_outlined),
            onPressed: _buying == null ? () => _buy(plan) : null,
            label: Text(higher ? t.plansUpgrade : t.plansChoose),
          ),
      ],
    );
  }

  Widget _mark(BuildContext context, _Has h) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Icon(
        switch (h) {
          _Has.yes => Icons.check,
          _Has.partial => Icons.remove_circle_outline,
          _Has.no => Icons.close,
        },
        size: 18,
        color: switch (h) {
          _Has.yes => cs.primary,
          _Has.partial => gold,
          _Has.no => cs.outline,
        },
      ),
    );
  }

  Widget _table(BuildContext context) {
    final t = context.t;
    const y = _Has.yes, p = _Has.partial, n = _Has.no;
    final rows = <(String, List<_Has>)>[
      (t.plansRowPrice, [y, y, y, y]),
      (t.plansRowOneEntry, [y, y, y, y]),
      (t.plansRowNoRace, [n, y, y, y]),
      (t.plansRowBots, [n, y, y, y]),
      (t.plansRowVerifiable, [n, y, y, y]),
      (t.plansRowPriority, [n, p, y, y]),
      (t.plansRowLosers, [n, n, y, y]),
      (t.plansRowNoShow, [n, n, y, y]),
    ];
    final bold = const TextStyle(fontWeight: FontWeight.bold, fontSize: 12);
    return Panel(
      children: [
        Heading(t.plansCompareTitle),
        Table(
          columnWidths: const {0: FlexColumnWidth(2)},
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          children: [
            TableRow(
              children: [
                const SizedBox(),
                for (final pl in plans)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: FitWordsText(
                      planName(context, pl),
                      style: bold,
                      textAlign: TextAlign.center,
                    ),
                  ),
              ],
            ),
            for (final (label, marks) in rows)
              TableRow(
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color: Theme.of(context).colorScheme.outlineVariant,
                    ),
                  ),
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: FitWordsText(label, style: const TextStyle(fontSize: 13)),
                  ),
                  for (final m in marks) Center(child: _mark(context, m)),
                ],
              ),
          ],
        ),
        Text(
          t.plansCompareLegend,
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(t.plansTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          HeroHeader(
            icon: Icons.workspace_premium_outlined,
            title: t.plansCurrentIs(planName(context, _plan)),
            subtitle: t.plansHero,
          ),
          if (demoBilling)
            Panel(
              color: gold.withValues(alpha: 0.18),
              children: [
                Row(
                  spacing: 8,
                  children: [
                    const Icon(Icons.science_outlined, color: gold),
                    Expanded(child: Text(t.plansTestMode)),
                  ],
                ),
              ],
            ),
          for (final pl in plans) _card(context, pl),
          Panel(
            color: cs.secondaryContainer,
            children: [
              Row(
                spacing: 8,
                children: [
                  Icon(Icons.info_outline, color: cs.onSecondaryContainer),
                  Expanded(child: Text(t.plansVolumeNote)),
                ],
              ),
            ],
          ),
          _table(context),
          Text(
            t.plansNote,
            textAlign: TextAlign.center,
            style: TextStyle(color: cs.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
