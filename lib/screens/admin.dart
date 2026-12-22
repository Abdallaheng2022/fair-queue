// Admin tools: create an organization, manage services and staff, open a window with its times.
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:qr_flutter/qr_flutter.dart';
import '../api.dart';
import '../billing.dart';
import '../widgets.dart';
import 'org.dart';
import 'plans.dart';

const _maxSlots = 1000;
const _defaultSlotMinutes = 15;
const _maxDays = 30;
const _previewSlots = 12;
const _qrSize = 170.0;
const _modes = ['lottery', 'weighted', 'fifo', 'seniority'];
const _seniorAfterRange = (2, 10);
const _seniorShareRange = (10, 100);
const _seniorDaysRange = (7, 365);
const _slotLengths = [5, 10, 15, 20, 30, 45, 60, 90, 120];

/// Translated display name of a member role; the raw value is what the server stores.
String roleLabel(BuildContext context, String role) => switch (role) {
  'admin' => context.t.adminRoleAdmin,
  'staff' => context.t.adminRoleStaff,
  _ => context.t.adminRoleCustomer,
};

/// New organization; the creator becomes its admin.
class CreateOrgScreen extends StatefulWidget {
  const CreateOrgScreen({super.key});
  @override
  State<CreateOrgScreen> createState() => _CreateOrgScreenState();
}

class _CreateOrgScreenState extends State<CreateOrgScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _slug = TextEditingController();
  final _desc = TextEditingController();

  Future<void> _create() async {
    if (!_form.currentState!.validate()) return;
    final id = await runAction(
      context,
      () => Api.createOrg(
        _slug.text.trim(),
        _name.text.trim(),
        _desc.text.trim(),
      ),
    );
    if (id == null || !mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => OrgScreen(slug: _slug.text.trim().toLowerCase()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(t.adminNewOrg)),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Panel(
              color: cs.primaryContainer,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 12,
                  children: [
                    Icon(Icons.lightbulb_outline, color: cs.onPrimaryContainer),
                    Expanded(
                      child: Text(
                        t.adminNewOrgIntro,
                        style: TextStyle(color: cs.onPrimaryContainer),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Panel(
              children: [
                Heading(t.adminOrgDetails),
                TextFormField(
                  controller: _name,
                  decoration: InputDecoration(
                    labelText: t.adminOrgName,
                    hintText: t.adminOrgNameHint,
                    prefixIcon: const Icon(Icons.storefront_outlined),
                  ),
                  validator: (v) =>
                      (v ?? '').trim().length < 2 ? t.adminEnterName : null,
                ),
                TextFormField(
                  controller: _slug,
                  textDirection: TextDirection.ltr,
                  decoration: InputDecoration(
                    labelText: t.adminShareCode,
                    hintText: 'clinic-sami',
                    helperText: t.adminShareCodeHelper,
                    prefixIcon: const Icon(Icons.tag),
                  ),
                  validator: (v) =>
                      RegExp(
                        r'^[a-z0-9-]{3,30}$',
                      ).hasMatch((v ?? '').trim().toLowerCase())
                      ? null
                      : t.adminSlugInvalid,
                ),
                TextFormField(
                  controller: _desc,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: t.adminShortDescOptional,
                    prefixIcon: const Icon(Icons.notes),
                  ),
                ),
                FilledButton.icon(
                  onPressed: _create,
                  icon: const Icon(Icons.check),
                  label: Text(t.adminCreate),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Share code, services and staff of one organization.
class ManageOrgScreen extends StatelessWidget {
  final Json org;
  const ManageOrgScreen({super.key, required this.org});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(org['name'])),
    body: AsyncView<Json?>(
      load: () => Api.getOrg(org['slug']),
      builder: (context, o, reload) {
        final t = context.t;
        final cs = Theme.of(context).colorScheme;
        final services = o!['services'] as List;
        final members = (o['members'] as List?) ?? const [];
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Panel(
              children: [
                Heading(t.adminShareTitle),
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(radiusLg),
                      border: Border.all(color: cs.outlineVariant),
                    ),
                    child: QrImageView(
                      data: o['slug'],
                      size: _qrSize,
                      backgroundColor: Colors.white,
                    ),
                  ),
                ),
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: cs.secondaryContainer,
                      borderRadius: BorderRadius.circular(radiusMd),
                    ),
                    child: SelectableText(
                      o['slug'],
                      textDirection: TextDirection.ltr,
                      style: TextStyle(
                        fontSize: 20,
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.bold,
                        color: cs.onSecondaryContainer,
                      ),
                    ),
                  ),
                ),
                Text(
                  t.adminShareHint,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: cs.onSurfaceVariant),
                ),
              ],
            ),
            Panel(
              children: [
                Heading(t.adminServices),
                if (services.isEmpty)
                  EmptyState(Icons.inventory_2_outlined, t.adminNoServices),
                for (final Json s in services)
                  Card(
                    margin: EdgeInsets.zero,
                    color: cs.surfaceContainerHighest,
                    elevation: 0,
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: cs.primaryContainer,
                        foregroundColor: cs.onPrimaryContainer,
                        child: const Icon(Icons.room_service_outlined),
                      ),
                      title: Text(s['name']),
                      subtitle: Padding(
                        padding: const EdgeInsetsDirectional.only(top: 4),
                        child: Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Tag(
                              modeLabel(context, s['mode']),
                              color: cs.primary,
                            ),
                            if ((s['branch'] as String? ?? '').isNotEmpty)
                              Text(s['branch']),
                          ],
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: t.adminEdit,
                            icon: const Icon(Icons.edit_outlined),
                            onPressed: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ServiceFormScreen(
                                    orgId: o['id'],
                                    org: o,
                                    service: s,
                                  ),
                                ),
                              );
                              reload();
                            },
                          ),
                          IconButton.filledTonal(
                            tooltip: t.adminOpenWindowTooltip,
                            icon: const Icon(Icons.event_available),
                            onPressed: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => OpenWindowScreen(service: s),
                                ),
                              );
                              reload();
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                OutlinedButton.icon(
                  icon: const Icon(Icons.add),
                  label: Text(t.adminAddService),
                  onPressed: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ServiceFormScreen(orgId: o['id'], org: o),
                      ),
                    );
                    reload();
                  },
                ),
              ],
            ),
            Panel(
              children: [
                Row(
                  children: [
                    Expanded(child: Heading(t.adminPlanTitle)),
                    Tag(
                      planName(context, o['plan'] ?? 'free'),
                      color: cs.primary,
                    ),
                  ],
                ),
                Text(
                  t.adminPlanHelp,
                  style: TextStyle(color: cs.onSurfaceVariant),
                ),
                _Usage(orgId: o['id']),
                OutlinedButton.icon(
                  icon: const Icon(Icons.workspace_premium_outlined),
                  label: Text(t.adminPlansButton),
                  onPressed: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => PlansScreen(org: o)),
                    );
                    reload();
                  },
                ),
              ],
            ),
            _AddMember(orgId: o['id'], members: members),
          ],
        );
      },
    ),
  );
}

/// This month's registrations against the plan's limit, with the near-limit and grace-period notes.
class _Usage extends StatelessWidget {
  final String orgId;
  const _Usage({required this.orgId});

  /// Share of the monthly limit at which the admin is warned.
  static const _warnAt = 0.8;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final cs = Theme.of(context).colorScheme;
    return FutureBuilder<Json>(
      future: Api.orgUsage(orgId),
      builder: (context, snap) {
        final u = snap.data;
        if (u == null) return const SizedBox();
        final used = u['used'] as int;
        final limit = u['limit'] as int?;
        final grace = u['grace_until'] == null ? null : DateTime.parse(u['grace_until']).toLocal();
        final share = limit == null ? 0.0 : used / limit;
        final (String? note, Color color) = switch (grace) {
          final g? when g.isAfter(DateTime.now()) => (t.usageGrace(fmtTime(context, g)), gold),
          _? => (t.usageBlocked, cs.error),
          null when share >= _warnAt => (t.usageNear, gold),
          _ => (null, cs.primary),
        };
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 6,
          children: [
            Text(
              limit == null ? t.usageUnlimited('$used') : t.usageOf('$used', '$limit'),
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            if (limit != null)
              LinearProgressIndicator(
                value: share.clamp(0.0, 1.0),
                color: color,
                minHeight: 8,
                borderRadius: BorderRadius.circular(radiusMd),
              ),
            if (note != null) Text(note, style: TextStyle(color: color)),
          ],
        );
      },
    );
  }
}

/// Team list (when the server returns it) and adding a staff member or admin by email.
class _AddMember extends StatefulWidget {
  final String orgId;
  final List members;
  const _AddMember({required this.orgId, required this.members});
  @override
  State<_AddMember> createState() => _AddMemberState();
}

class _AddMemberState extends State<_AddMember> {
  final _email = TextEditingController();
  String _role = 'staff';

  /// One or two initials for a member avatar.
  String _initials(String s) {
    final parts = s.split(RegExp(r'[\s@._-]+')).where((p) => p.isNotEmpty);
    return parts.take(2).map((p) => p[0].toUpperCase()).join();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final cs = Theme.of(context).colorScheme;
    return Panel(
      children: [
        Heading(t.adminTeam),
        Text(t.adminTeamHelp, style: TextStyle(color: cs.onSurfaceVariant)),
        for (final m in widget.members.whereType<Map>())
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              backgroundColor: cs.secondaryContainer,
              foregroundColor: cs.onSecondaryContainer,
              child: Text(_initials('${m['name'] ?? m['email'] ?? '?'}')),
            ),
            title: Text(
              '${m['name'] ?? m['email'] ?? ''}',
              textDirection: m['name'] == null ? TextDirection.ltr : null,
            ),
            trailing: Tag(
              roleLabel(context, '${m['role']}'),
              color: m['role'] == 'admin' ? cs.tertiary : cs.primary,
            ),
          ),
        TextField(
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          textDirection: TextDirection.ltr,
          decoration: InputDecoration(
            labelText: t.adminEmail,
            prefixIcon: const Icon(Icons.alternate_email),
          ),
        ),
        SegmentedButton<String>(
          segments: [
            ButtonSegment(
              value: 'staff',
              icon: const Icon(Icons.badge_outlined),
              label: Text(t.adminRoleStaff),
            ),
            ButtonSegment(
              value: 'admin',
              icon: const Icon(Icons.admin_panel_settings_outlined),
              label: Text(t.adminRoleAdmin),
            ),
          ],
          selected: {_role},
          onSelectionChanged: (s) => setState(() => _role = s.first),
        ),
        FilledButton.icon(
          icon: const Icon(Icons.person_add_alt_1),
          label: Text(t.adminAdd),
          onPressed: () async {
            if (await runOk(
              context,
              () => Api.addMember(widget.orgId, _email.text.trim(), _role),
              done: t.adminAdded,
            )) {
              _email.clear();
            }
          },
        ),
      ],
    );
  }
}

/// Create or edit a service: name, branch, allocation mode, identity field.
class ServiceFormScreen extends StatefulWidget {
  final String orgId;
  final Json? service;
  final Json? org;
  const ServiceFormScreen({
    super.key,
    required this.orgId,
    this.service,
    this.org,
  });
  @override
  State<ServiceFormScreen> createState() => _ServiceFormScreenState();
}

class _ServiceFormScreenState extends State<ServiceFormScreen> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.service?['name']);
  late final _branch = TextEditingController(text: widget.service?['branch']);
  late final _desc = TextEditingController(
    text: widget.service?['description'],
  );
  late final _idLabel = TextEditingController(
    text: widget.service?['id_label'],
  );
  late String _mode = widget.service?['mode'] ?? 'lottery';
  late bool _useId = widget.service?['id_label'] != null;
  late String _plan = widget.org?['plan'] ?? 'free';
  late final _seniorAfter = TextEditingController(
    text: '${widget.service?['senior_after'] ?? 3}',
  );
  late final _seniorShare = TextEditingController(
    text: '${widget.service?['senior_share'] ?? 50}',
  );
  late final _seniorDays = TextEditingController(
    text: '${widget.service?['senior_days'] ?? 90}',
  );

  /// Opens the plans screen, then refreshes the plan so newly allowed modes unlock.
  Future<void> _openPlans() async {
    final org = widget.org;
    if (org == null) return;
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => PlansScreen(org: org)),
    );
    final o = await Api.getOrg(org['slug']).catchError((_) => null);
    if (o != null && mounted) setState(() => _plan = o['plan'] ?? _plan);
  }

  /// Validator for a whole number within an inclusive range.
  String? Function(String?) _inRange((int, int) range) => (v) {
    final n = int.tryParse((v ?? '').trim());
    return n == null || n < range.$1 || n > range.$2
        ? context.t.adminNumberRange(range.$1, range.$2)
        : null;
  };

  /// Number field for one seniority setting.
  Widget _numberField(
    TextEditingController c,
    String label,
    String helper,
    IconData icon,
    (int, int) range,
  ) => TextFormField(
    controller: c,
    keyboardType: TextInputType.number,
    decoration: InputDecoration(
      labelText: label,
      helperText: helper,
      helperMaxLines: 3,
      prefixIcon: Icon(icon),
    ),
    validator: _inRange(range),
  );

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final ok = await runOk(
      context,
      () => Api.saveService(
        widget.orgId,
        widget.service?['id'],
        _name.text.trim(),
        _branch.text.trim(),
        _desc.text.trim(),
        _mode,
        _useId || _mode == 'seniority' ? _idLabel.text.trim() : null,
        seniorAfter: int.tryParse(_seniorAfter.text.trim()) ?? 3,
        seniorShare: int.tryParse(_seniorShare.text.trim()) ?? 50,
        seniorDays: int.tryParse(_seniorDays.text.trim()) ?? 90,
      ),
      done: context.t.adminSaved,
    );
    if (ok && mounted) Navigator.pop(context);
  }

  /// Selectable card for one allocation mode.
  Widget _modeCard(BuildContext context, String m) {
    final t = context.t;
    final cs = Theme.of(context).colorScheme;
    final selected = _mode == m;
    final locked = !planAllows(_plan, m);
    final needs = plans.firstWhere(
      (p) => planAllows(p, m),
      orElse: () => plans.last,
    );
    return Material(
      color: selected ? cs.primaryContainer : cs.surfaceContainerHighest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radiusMd),
        side: BorderSide(
          color: selected ? cs.primary : Colors.transparent,
          width: 2,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(radiusMd),
        onTap: locked ? _openPlans : () => setState(() => _mode = m),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Icon(switch (m) {
                'weighted' => Icons.balance,
                'fifo' => Icons.format_list_numbered,
                'seniority' => Icons.military_tech_outlined,
                _ => Icons.casino_outlined,
              }, color: selected ? cs.onPrimaryContainer : cs.primary),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    Text(
                      modeLabel(context, m),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: selected ? cs.onPrimaryContainer : null,
                      ),
                    ),
                    if (locked)
                      Tag(
                        t.adminNeedsPlan(planName(context, needs)),
                        color: accent,
                      ),
                    Text(
                      modeHelp(context, m),
                      style: TextStyle(
                        fontSize: 13,
                        color: selected
                            ? cs.onPrimaryContainer
                            : cs.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                locked
                    ? Icons.lock_outline
                    : selected
                    ? Icons.check_circle
                    : Icons.circle_outlined,
                color: selected ? cs.primary : cs.outline,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.service == null ? t.adminNewService : t.adminEditService,
        ),
      ),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Panel(
              children: [
                Heading(t.adminServiceDetails),
                TextFormField(
                  controller: _name,
                  decoration: InputDecoration(
                    labelText: t.adminServiceName,
                    hintText: t.adminServiceNameHint,
                    prefixIcon: const Icon(Icons.room_service_outlined),
                  ),
                  validator: (v) =>
                      (v ?? '').trim().length < 2 ? t.adminEnterName : null,
                ),
                TextFormField(
                  controller: _branch,
                  decoration: InputDecoration(
                    labelText: t.adminBranchOptional,
                    prefixIcon: const Icon(Icons.place_outlined),
                  ),
                ),
                TextFormField(
                  controller: _desc,
                  maxLines: 2,
                  decoration: InputDecoration(
                    labelText: t.adminDescOptional,
                    prefixIcon: const Icon(Icons.notes),
                  ),
                ),
              ],
            ),
            Panel(
              children: [
                Heading(t.adminAllocationMode),
                for (final m in _modes) _modeCard(context, m),
              ],
            ),
            if (_mode == 'seniority')
              Panel(
                children: [
                  Heading(t.adminSeniorTitle),
                  _numberField(
                    _seniorAfter,
                    t.adminSeniorAfter,
                    t.adminSeniorAfterHelp,
                    Icons.repeat,
                    _seniorAfterRange,
                  ),
                  _numberField(
                    _seniorShare,
                    t.adminSeniorShare,
                    t.adminSeniorShareHelp,
                    Icons.percent,
                    _seniorShareRange,
                  ),
                  _numberField(
                    _seniorDays,
                    t.adminSeniorDays,
                    t.adminSeniorDaysHelp,
                    Icons.history,
                    _seniorDaysRange,
                  ),
                  Text(
                    t.adminSeniorNoShow,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            Panel(
              children: [
                Heading(t.adminPreventDuplicates),
                Text(
                  t.adminPreventDuplicatesHelp,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  secondary: const Icon(Icons.badge_outlined),
                  value: _useId || _mode == 'seniority',
                  onChanged: _mode == 'seniority'
                      ? null
                      : (v) => setState(() => _useId = v),
                  title: Text(t.adminRequireId),
                  subtitle: _mode == 'seniority'
                      ? Text(t.adminSeniorNeedsId)
                      : null,
                ),
                if (_useId || _mode == 'seniority')
                  TextFormField(
                    controller: _idLabel,
                    decoration: InputDecoration(
                      labelText: t.adminFieldName,
                      hintText: t.adminFieldNameHint,
                      prefixIcon: const Icon(Icons.pin_outlined),
                    ),
                    validator: (v) =>
                        (v ?? '').trim().isEmpty ? t.adminEnterFieldName : null,
                  ),
              ],
            ),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.save_outlined),
              label: Text(t.adminSave),
            ),
          ],
        ),
      ),
    );
  }
}

/// Opens a registration window: when registration closes, and the appointment times to hand out.
class OpenWindowScreen extends StatefulWidget {
  final Json service;
  const OpenWindowScreen({super.key, required this.service});
  @override
  State<OpenWindowScreen> createState() => _OpenWindowScreenState();
}

class _OpenWindowScreenState extends State<OpenWindowScreen> {
  DateTime _closes = DateTime.now().add(const Duration(days: 3));
  DateTime _firstDay = DateTime.now().add(const Duration(days: 5));
  int _days = 1;
  TimeOfDay _from = const TimeOfDay(hour: 9, minute: 0);
  TimeOfDay _to = const TimeOfDay(hour: 12, minute: 0);
  int _minutes = _defaultSlotMinutes;

  /// Every appointment start time from the settings above.
  List<DateTime> get _slots => [
    for (var d = 0; d < _days; d++)
      for (
        var m = _from.hour * 60 + _from.minute;
        m + _minutes <= _to.hour * 60 + _to.minute;
        m += _minutes
      )
        DateTime(
          _firstDay.year,
          _firstDay.month,
          _firstDay.day + d,
          m ~/ 60,
          m % 60,
        ),
  ];

  Future<DateTime?> _pickDate(DateTime initial) => showDatePicker(
    context: context,
    initialDate: initial,
    firstDate: DateTime.now(),
    lastDate: DateTime.now().add(const Duration(days: 365)),
  );

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final cs = Theme.of(context).colorScheme;
    final lang = Localizations.localeOf(context).toLanguageTag();
    final slots = _slots;
    final valid =
        slots.isNotEmpty &&
        slots.length <= _maxSlots &&
        _closes.isAfter(DateTime.now()) &&
        slots.first.isAfter(_closes);
    final errorStyle = TextStyle(color: cs.error);
    return Scaffold(
      appBar: AppBar(title: Text(t.adminWindowTitle(widget.service['name']))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Panel(
            children: [
              Heading(t.adminWhenCloses),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.lock_clock),
                title: Text(fmtTime(context, _closes)),
                trailing: const Icon(Icons.edit_calendar_outlined),
                onTap: () async {
                  final d = await _pickDate(_closes);
                  if (d == null || !context.mounted) return;
                  final tm = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.fromDateTime(_closes),
                  );
                  if (tm != null) {
                    setState(
                      () => _closes = DateTime(
                        d.year,
                        d.month,
                        d.day,
                        tm.hour,
                        tm.minute,
                      ),
                    );
                  }
                },
              ),
              Text(
                widget.service['mode'] == 'fifo'
                    ? t.adminFifoCloseHint
                    : t.adminLotteryCloseHint,
                style: TextStyle(color: cs.onSurfaceVariant),
              ),
            ],
          ),
          Panel(
            children: [
              Heading(t.adminSlotsToHandOut),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.calendar_today),
                title: Text(
                  t.adminFromDay(DateFormat.yMMMd(lang).format(_firstDay)),
                ),
                trailing: const Icon(Icons.edit_calendar_outlined),
                onTap: () async {
                  final d = await _pickDate(_firstDay);
                  if (d != null) setState(() => _firstDay = d);
                },
              ),
              Row(
                children: [
                  const Icon(Icons.date_range),
                  const SizedBox(width: 12),
                  Expanded(child: Text(t.adminDaysCount)),
                  IconButton.outlined(
                    onPressed: _days > 1 ? () => setState(() => _days--) : null,
                    icon: const Icon(Icons.remove),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      '$_days',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton.outlined(
                    onPressed: _days < _maxDays
                        ? () => setState(() => _days++)
                        : null,
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
              Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.schedule),
                      onPressed: () async {
                        final tm = await showTimePicker(
                          context: context,
                          initialTime: _from,
                        );
                        if (tm != null) setState(() => _from = tm);
                      },
                      label: Text(t.adminFromTime(_from.format(context))),
                    ),
                  ),
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.schedule),
                      onPressed: () async {
                        final tm = await showTimePicker(
                          context: context,
                          initialTime: _to,
                        );
                        if (tm != null) setState(() => _to = tm);
                      },
                      label: Text(t.adminToTime(_to.format(context))),
                    ),
                  ),
                ],
              ),
              DropdownButtonFormField<int>(
                initialValue: _minutes,
                decoration: InputDecoration(
                  labelText: t.adminSlotLength,
                  prefixIcon: const Icon(Icons.timelapse),
                ),
                items: [
                  for (final m in _slotLengths)
                    DropdownMenuItem(value: m, child: Text(t.adminMinutes(m))),
                ],
                onChanged: (m) => setState(() => _minutes = m!),
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: cs.secondaryContainer,
                  borderRadius: BorderRadius.circular(radiusMd),
                ),
                child: Text(
                  t.adminTotalSlots(slots.length),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: cs.onSecondaryContainer,
                  ),
                ),
              ),
              if (slots.isNotEmpty)
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final s in slots.take(_previewSlots))
                      Chip(
                        visualDensity: VisualDensity.compact,
                        label: Text(fmtTime(context, s)),
                      ),
                    if (slots.length > _previewSlots)
                      Chip(
                        visualDensity: VisualDensity.compact,
                        label: Text(
                          t.adminMoreSlots(slots.length - _previewSlots),
                        ),
                      ),
                  ],
                ),
              if (slots.isNotEmpty && !slots.first.isAfter(_closes))
                Text(t.adminFirstSlotAfterClose, style: errorStyle),
              if (slots.length > _maxSlots)
                Text(t.adminMaxSlots(_maxSlots), style: errorStyle),
            ],
          ),
          FilledButton.icon(
            icon: const Icon(Icons.lock_open),
            onPressed: !valid
                ? null
                : () async {
                    final ok = await runOk(
                      context,
                      () =>
                          Api.openWindow(widget.service['id'], _closes, slots),
                      done: t.adminRegistrationOpened,
                    );
                    if (ok && context.mounted) Navigator.pop(context);
                  },
            label: Text(t.adminOpenAndPublish),
          ),
        ],
      ),
    );
  }
}
