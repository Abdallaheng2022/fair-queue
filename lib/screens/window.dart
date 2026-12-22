// A window: register, see my result and code, the public board, verify the draw; admin/staff tools.
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../api.dart';
import '../lottery.dart';
import '../widgets.dart';
import 'counter.dart';

class WindowScreen extends StatelessWidget {
  final String id;
  const WindowScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.t.winTitle)),
    body: AsyncView<Json>(
      load: () => Api.getWindow(id),
      builder: (context, w, reload) {
        final t = context.t;
        final role = w['my_role'];
        final drawn = w['seed'] != null;
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _StatusHeader(w: w),
            _MySection(w: w, reload: reload),
            if (role == 'admin' && !drawn)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                  ),
                  icon: const Icon(Icons.casino),
                  label: Text(
                    w['mode'] == 'fifo'
                        ? t.winCloseAndAssign
                        : t.winCloseAndDraw,
                  ),
                  onPressed: () async {
                    if (!await confirm(
                      context,
                      t.winDrawConfirmTitle,
                      t.winDrawConfirmBody,
                    )) {
                      return;
                    }
                    if (!context.mounted) return;
                    await runAction(
                      context,
                      () => Api.draw(id),
                      done: t.winDrawDone,
                    );
                    reload();
                  },
                ),
              ),
            if (role != null && drawn)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  icon: const Icon(Icons.badge),
                  label: Text(t.winCounterCheck),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          CounterScreen(windowId: id, idLabel: w['id_label']),
                    ),
                  ),
                ),
              ),
            if (drawn) ...[
              const SizedBox(height: 4),
              _Board(w: w, reload: reload),
              if (w['mode'] != 'fifo') _Verify(w: w),
            ],
          ],
        );
      },
    ),
  );
}

/// Window title, status tags, mode help, closing time, stats and the published commitment.
class _StatusHeader extends StatelessWidget {
  final Json w;
  const _StatusHeader({required this.w});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final scheme = Theme.of(context).colorScheme;
    final drawn = w['seed'] != null;
    final open = w['open'] == true;
    final closes = fmtTime(context, w['closes_at']);
    final attempts = w['attempts'] as int;
    final accepted = w['accepted'] as int;
    return Panel(
      children: [
        Text(
          '${w['org_name']} · ${w['service']}',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: scheme.primary,
          ),
        ),
        if ((w['branch'] as String).isNotEmpty)
          Row(
            spacing: 4,
            children: [
              Icon(Icons.place_outlined, size: 16, color: scheme.outline),
              Expanded(child: Text(w['branch'])),
            ],
          ),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            Tag(modeLabel(context, w['mode'])),
            Tag(
              drawn
                  ? t.winDrawn
                  : open
                  ? t.winOpen
                  : t.winClosed,
              color: drawn || !open ? accent : green,
            ),
          ],
        ),
        Text(
          modeHelp(context, w['mode']),
          style: TextStyle(color: scheme.onSurfaceVariant),
        ),
        if (w['mode'] == 'seniority')
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: scheme.tertiaryContainer,
              borderRadius: BorderRadius.circular(radiusMd),
            ),
            child: Row(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.military_tech, color: scheme.onTertiaryContainer),
                Expanded(
                  child: Text(
                    t.winSeniorityExplain(
                      (w['senior_after'] as int?) ?? 3,
                      (w['senior_share'] as int?) ?? 50,
                    ),
                    style: TextStyle(color: scheme.onTertiaryContainer),
                  ),
                ),
              ],
            ),
          ),
        Row(
          spacing: 6,
          children: [
            Icon(Icons.schedule, size: 18, color: scheme.primary),
            Expanded(
              child: Text(
                drawn ? t.winClosedAt(closes) : t.winClosesAt(closes),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        Row(
          spacing: 8,
          children: [
            StatTile('$accepted', t.winStatRegistered, Icons.people_alt),
            StatTile('$attempts', t.winStatAttempts, Icons.send),
            StatTile('${w['slots']}', t.winStatSlots, Icons.event_available),
          ],
        ),
        if (attempts > accepted)
          Row(
            spacing: 6,
            children: [
              const Icon(Icons.block, size: 16, color: accent),
              Text(
                '${t.winStatRejected}: ${attempts - accepted}',
                style: const TextStyle(color: accent, fontSize: 13),
              ),
            ],
          ),
        HexText(t.winCommitLabel, w['commit']),
      ],
    );
  }
}

/// The caller's registration form, or their status, code and QR.
class _MySection extends StatefulWidget {
  final Json w;
  final Future<void> Function() reload;
  const _MySection({required this.w, required this.reload});
  @override
  State<_MySection> createState() => _MySectionState();
}

class _MySectionState extends State<_MySection> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _ident = TextEditingController();
  String? _msg;

  Future<void> _register() async {
    if (!_form.currentState!.validate()) return;
    final t = context.t;
    final w = widget.w;
    final ok = await runAction(
      context,
      () => Api.register(
        w['id'],
        _name.text.trim(),
        w['id_label'] == null ? null : _ident.text.trim(),
      ),
    );
    if (ok == null) return;
    if (!ok) {
      setState(
        () => _msg = t.winAlreadyRegistered(w['id_label'] ?? t.winIdentifier),
      );
      return;
    }
    widget.reload();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final scheme = Theme.of(context).colorScheme;
    final w = widget.w;
    final Json? my = w['my'];
    final drawn = w['seed'] != null;

    if (my == null) {
      if (w['open'] != true) {
        return Panel(
          children: [EmptyState(Icons.lock_clock, t.winClosedNotRegistered)],
        );
      }
      return Panel(
        children: [
          Heading(t.winRegisterOnce),
          Text(t.winNoRush, style: TextStyle(color: scheme.onSurfaceVariant)),
          Form(
            key: _form,
            child: Column(
              spacing: 12,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _name,
                  decoration: InputDecoration(
                    labelText: t.winFullName,
                    prefixIcon: const Icon(Icons.person_outline),
                  ),
                  validator: (v) =>
                      (v ?? '').trim().length < 2 ? t.winEnterName : null,
                ),
                if (w['id_label'] != null)
                  TextFormField(
                    controller: _ident,
                    decoration: InputDecoration(
                      labelText: w['id_label'],
                      prefixIcon: const Icon(Icons.badge_outlined),
                      helperText: t.winIdentHelper,
                      helperMaxLines: 3,
                    ),
                    validator: (v) => (v ?? '').replaceAll(' ', '').length < 3
                        ? t.winEnterIdent(w['id_label'])
                        : null,
                  ),
                FilledButton.icon(
                  onPressed: _register,
                  icon: const Icon(Icons.how_to_reg),
                  label: Text(t.winRegister),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(54),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (_msg != null)
                  Text(_msg!, style: TextStyle(color: scheme.error)),
              ],
            ),
          ),
        ],
      );
    }

    if (my['cancelled'] == true) {
      return Panel(children: [EmptyState(Icons.event_busy, t.winYouCancelled)]);
    }

    final cancel = TextButton.icon(
      style: TextButton.styleFrom(foregroundColor: scheme.error),
      icon: const Icon(Icons.close),
      onPressed: () async {
        if (!await confirm(
          context,
          t.winCancelConfirmTitle,
          drawn && my['slot'] != null ? t.winCancelLoseSlot : t.winCancelNoDraw,
        )) {
          return;
        }
        if (!context.mounted) return;
        await runAction(
          context,
          () => Api.cancelMine(w['id']),
          done: t.winCancelled,
        );
        widget.reload();
      },
      label: Text(t.winCancelMine),
    );

    if (!drawn) {
      return _ResultCard(
        color: scheme.primary,
        icon: Icons.check_circle_outline,
        children: [
          Heading(t.winYouAreRegistered),
          Text(t.winDrawAfter(fmtTime(context, w['closes_at']))),
          if ((my['weight'] as int) > 1)
            Text(t.winYourChances(my['weight'] as int)),
          if (w['mode'] == 'seniority') _Seniority(w: w, my: my),
          cancel,
        ],
      );
    }

    if (my['slot'] == null) {
      return _ResultCard(
        color: scheme.secondary,
        icon: Icons.hourglass_top,
        children: [
          Heading(t.winWaitlist),
          Text(t.winWaitlistRank(my['rank'] as int)),
          cancel,
        ],
      );
    }

    return _ResultCard(
      color: gold,
      icon: Icons.emoji_events,
      children: [
        Text(
          t.winYouGotSlot,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: gold,
          ),
        ),
        Text(
          fmtTime(context, my['slot']),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
        ),
        Center(
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(radiusLg),
              boxShadow: [
                BoxShadow(
                  color: gold.withValues(alpha: 0.3),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: QrImageView(
              data: my['code'],
              size: 180,
              backgroundColor: Colors.white,
            ),
          ),
        ),
        Center(
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: SelectableText(
              my['code'],
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                fontFamily: 'monospace',
                letterSpacing: 4,
              ),
            ),
          ),
        ),
        Text(
          w['id_label'] == null
              ? t.winShowCode
              : t.winShowCodeWithId(w['id_label']),
          textAlign: TextAlign.center,
          style: TextStyle(color: scheme.onSurfaceVariant),
        ),
        cancel,
      ],
    );
  }
}

/// The caller's waiting seniority before the draw: rounds lost, progress, and whether they qualify.
class _Seniority extends StatelessWidget {
  final Json w;
  final Json my;
  const _Seniority({required this.w, required this.my});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final scheme = Theme.of(context).colorScheme;
    final after = (w['senior_after'] as int?) ?? 3;
    final losses = (my['losses'] as int?) ?? 0;
    final qualifies = losses >= after;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.tertiaryContainer,
        borderRadius: BorderRadius.circular(radiusMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Text(
            t.winSeniorityWaited(losses, after),
            style: TextStyle(color: scheme.onTertiaryContainer),
          ),
          Row(
            spacing: 10,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(radiusMd),
                  child: LinearProgressIndicator(
                    value: (losses / after).clamp(0.0, 1.0),
                    minHeight: 8,
                    color: scheme.tertiary,
                    backgroundColor: scheme.surface,
                  ),
                ),
              ),
              Text(
                t.winSeniorityProgress(losses < after ? losses : after, after),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: scheme.onTertiaryContainer,
                ),
              ),
            ],
          ),
          if (qualifies)
            Row(
              spacing: 6,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.military_tech, color: scheme.tertiary, size: 20),
                Expanded(
                  child: Text(
                    t.winSeniorityQualify((w['senior_share'] as int?) ?? 50),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: scheme.onTertiaryContainer,
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

/// Tinted rounded card with a round icon badge on top, for the caller's status.
class _ResultCard extends StatelessWidget {
  final Color color;
  final IconData icon;
  final List<Widget> children;
  const _ResultCard({
    required this.color,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 14),
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(radiusLg),
      border: Border.all(color: color.withValues(alpha: 0.45), width: 1.5),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 10,
      children: [
        Center(
          child: CircleAvatar(
            radius: 28,
            backgroundColor: color.withValues(alpha: 0.2),
            child: Icon(icon, color: color, size: 30),
          ),
        ),
        ...children,
      ],
    ),
  );
}

/// Public result list; admins and staff can cancel a no-show by long-pressing.
class _Board extends StatelessWidget {
  final Json w;
  final Future<void> Function() reload;
  const _Board({required this.w, required this.reload});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final scheme = Theme.of(context).colorScheme;
    final ranked = w['ranked'] as List;
    final canCancel = w['my_role'] != null;
    final myRank = (w['my'] as Json?)?['rank'];
    return Panel(
      children: [
        Heading(t.winBoardTitle),
        if (canCancel)
          Text(
            t.winBoardHint,
            style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 13),
          ),
        if (ranked.isEmpty) EmptyState(Icons.people_outline, t.winBoardEmpty),
        for (var i = 0; i < ranked.length; i++)
          _boardRow(context, ranked[i], i + 1, myRank == i + 1, canCancel),
      ],
    );
  }

  Widget _boardRow(
    BuildContext context,
    Json r,
    int rank,
    bool mine,
    bool canCancel,
  ) {
    final t = context.t;
    final scheme = Theme.of(context).colorScheme;
    final cancelled = r['cancelled'] == true;
    final hasSlot = r['slot'] != null && !cancelled;
    final weight = r['weight'] as int;
    final priority = (r['priority'] as int?) ?? 0;
    return Material(
      color: mine ? gold.withValues(alpha: 0.15) : Colors.transparent,
      borderRadius: BorderRadius.circular(radiusMd),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsetsDirectional.symmetric(horizontal: 8),
        leading: CircleAvatar(
          backgroundColor: hasSlot
              ? scheme.primary
              : scheme.surfaceContainerHighest,
          foregroundColor: hasSlot ? scheme.onPrimary : scheme.onSurfaceVariant,
          child: Text(
            '$rank',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        title: Row(
          spacing: 8,
          children: [
            Flexible(
              child: Text(
                r['name'],
                style: TextStyle(
                  fontWeight: mine ? FontWeight.bold : null,
                  decoration: cancelled ? TextDecoration.lineThrough : null,
                ),
              ),
            ),
            if (mine) Tag(t.winYou, color: gold),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4,
          children: [
            Text(
              [
                if (cancelled)
                  t.winStatusCancelled
                else if (r['slot'] != null)
                  fmtTime(context, r['slot'])
                else
                  t.winStatusWaitlist,
                if (weight > 1) t.winChances(weight),
              ].join(' · '),
            ),
            if (priority > 0) Tag(t.winSeniorityTag(priority), color: gold),
          ],
        ),
        onLongPress: !canCancel || cancelled
            ? null
            : () async {
                if (!await confirm(
                  context,
                  t.winCancelEntryTitle(r['name']),
                  t.winCancelEntryBody,
                )) {
                  return;
                }
                if (!context.mounted) return;
                await runAction(
                  context,
                  () => Api.cancelEntry(w['id'], r['fp']),
                  done: t.winCancelled,
                );
                reload();
              },
      ),
    );
  }
}

/// Recomputes the draw on this phone from the revealed seed.
class _Verify extends StatefulWidget {
  final Json w;
  const _Verify({required this.w});
  @override
  State<_Verify> createState() => _VerifyState();
}

class _VerifyState extends State<_Verify> {
  late final _seed = TextEditingController(text: widget.w['seed']);
  ({bool commitOk, bool orderOk})? _result;

  void _check() {
    final entries = [
      for (final r in widget.w['ranked'] as List)
        (
          fp: r['fp'] as String,
          weight: r['weight'] as int,
          priority: (r['priority'] as int?) ?? 0,
        ),
    ];
    final v = verifyDraw(widget.w['commit'], _seed.text.trim(), entries);
    setState(() => _result = (commitOk: v.commitOk, orderOk: v.orderOk));
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final scheme = Theme.of(context).colorScheme;
    final r = _result;
    final ok = r != null && r.commitOk && r.orderOk;
    final c = ok ? scheme.primary : scheme.error;
    return Panel(
      children: [
        Heading(t.winVerifyTitle),
        Text(t.winVerifyBody, style: TextStyle(color: scheme.onSurfaceVariant)),
        if (widget.w['mode'] == 'seniority')
          Text(
            t.winVerifySeniority,
            style: TextStyle(color: scheme.onSurfaceVariant),
          ),
        Directionality(
          textDirection: TextDirection.ltr,
          child: TextField(
            controller: _seed,
            style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
            maxLines: 2,
            decoration: const InputDecoration(prefixIcon: Icon(Icons.key)),
          ),
        ),
        FilledButton.icon(
          icon: const Icon(Icons.verified),
          label: Text(t.winVerifyButton),
          onPressed: _check,
        ),
        if (r != null)
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: c.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(radiusMd),
              border: Border.all(color: c.withValues(alpha: 0.4)),
            ),
            child: Row(
              spacing: 12,
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: c,
                  foregroundColor: Colors.white,
                  child: Icon(ok ? Icons.check : Icons.close),
                ),
                Expanded(
                  child: Text(
                    !r.commitOk
                        ? t.winVerifyBadCommit
                        : r.orderOk
                        ? t.winVerifyOk
                        : t.winVerifyBadOrder,
                    style: TextStyle(fontWeight: FontWeight.bold, color: c),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
