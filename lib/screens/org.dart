// Organization page: its services and the current window of each; admins also see management tools.
import 'package:flutter/material.dart';
import '../api.dart';
import '../widgets.dart';
import 'admin.dart';
import 'window.dart';

class OrgScreen extends StatelessWidget {
  final String slug;
  const OrgScreen({super.key, required this.slug});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(context.t.orgTitle),
      actions: const [LanguageButton()],
    ),
    body: AsyncView<Json?>(
      load: () => Api.getOrg(slug),
      builder: (context, org, reload) {
        final t = context.t;
        if (org == null) {
          return ListView(
            children: [EmptyState(Icons.search_off, t.orgNotFound)],
          );
        }
        final isAdmin = org['my_role'] == 'admin';
        final services = org['services'] as List;
        final description = org['description'] as String;
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            HeroHeader(
              icon: Icons.storefront_outlined,
              title: org['name'],
              subtitle: description.isNotEmpty ? description : slug,
            ),
            if (org['my_role'] != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Tag(isAdmin ? t.orgYouAdmin : t.orgYouStaff),
                ),
              ),
            if (isAdmin)
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                ),
                icon: const Icon(Icons.settings),
                label: Text(t.orgManage),
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ManageOrgScreen(org: org),
                    ),
                  );
                  reload();
                },
              ),
            const SizedBox(height: 12),
            if (services.isEmpty)
              EmptyState(Icons.inventory_2_outlined, t.orgNoServices),
            for (final Json s in services)
              _ServiceCard(service: s, reload: reload),
          ],
        );
      },
    ),
  );
}

/// One service with its latest window status.
class _ServiceCard extends StatelessWidget {
  final Json service;
  final Future<void> Function() reload;
  const _ServiceCard({required this.service, required this.reload});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final cs = Theme.of(context).colorScheme;
    final Json? w = service['window'];
    final open =
        w != null &&
        w['drawn'] != true &&
        DateTime.parse(w['closes_at']).isAfter(DateTime.now());
    // An undrawn window keeps the mode it opened with, even if the service was edited since.
    final mode = w != null && w['drawn'] != true ? w['mode'] ?? service['mode'] : service['mode'];
    final status = w == null
        ? t.orgNoWindow
        : w['drawn'] == true
        ? t.orgDrawn('${w['slots']}')
        : open
        ? t.orgOpenUntil(
            fmtTime(context, w['closes_at']),
            '${w['slots']}',
            '${w['accepted']}',
          )
        : t.orgClosed;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(radiusLg),
        onTap: w == null
            ? null
            : () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => WindowScreen(id: w['id'])),
                );
                reload();
              },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 6,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            service['name'],
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        _StatusChip(open: open),
                      ],
                    ),
                    if ((service['branch'] as String).isNotEmpty)
                      Text(
                        service['branch'],
                        style: TextStyle(color: cs.onSurfaceVariant),
                      ),
                    Text(status),
                    Tag(modeLabel(context, mode), color: cs.primary),
                  ],
                ),
              ),
              if (w != null) ...[
                const SizedBox(width: 8),
                Icon(Icons.chevron_right, color: cs.onSurfaceVariant),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Small open/closed pill.
class _StatusChip extends StatelessWidget {
  final bool open;
  const _StatusChip({required this.open});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final color = open ? cs.primary : cs.outline;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 5,
        children: [
          Icon(Icons.circle, size: 8, color: color),
          Text(
            open ? context.t.orgOpen : context.t.orgClosedChip,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
