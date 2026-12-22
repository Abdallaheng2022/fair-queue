// Home: explore an organization by code, my appointments, organizations I manage, about.
import 'package:flutter/material.dart';
import '../api.dart';
import '../widgets.dart';
import 'about.dart';
import 'admin.dart';
import 'org.dart';
import 'window.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final titles = [
      t.homeExploreTitle,
      t.homeTabEntries,
      t.homeTabOrgs,
      t.homeTabAbout,
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_tab]),
        actions: const [LanguageButton()],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _tab,
          children: [
            const _ExploreTab(),
            _tab == 1 ? const _MyEntriesTab() : const SizedBox(),
            _tab == 2 ? const _MyOrgsTab() : const SizedBox(),
            const AboutScreen(),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.search_outlined),
            selectedIcon: const Icon(Icons.search),
            label: t.homeTabExplore,
          ),
          NavigationDestination(
            icon: const Icon(Icons.event_available_outlined),
            selectedIcon: const Icon(Icons.event_available),
            label: t.homeNavEntries,
          ),
          NavigationDestination(
            icon: const Icon(Icons.business_outlined),
            selectedIcon: const Icon(Icons.business),
            label: t.homeNavOrgs,
          ),
          NavigationDestination(
            icon: const Icon(Icons.info_outline),
            selectedIcon: const Icon(Icons.info),
            label: t.homeNavAbout,
          ),
        ],
      ),
    );
  }
}

/// Enter an organization's share code to open its page.
class _ExploreTab extends StatefulWidget {
  const _ExploreTab();
  @override
  State<_ExploreTab> createState() => _ExploreTabState();
}

class _ExploreTabState extends State<_ExploreTab> {
  final _code = TextEditingController();

  void _open() {
    final code = _code.text.trim().toLowerCase();
    if (code.isEmpty) return;
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => OrgScreen(slug: code)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        HeroHeader(
          icon: Icons.waving_hand_outlined,
          title: t.appName,
          subtitle: t.homeExploreHero,
        ),
        Panel(
          children: [
            Heading(t.homeEnterCode),
            Text(t.homeEnterCodeHelp),
            TextField(
              controller: _code,
              textDirection: TextDirection.ltr,
              decoration: InputDecoration(
                hintText: 'clinic-sami',
                prefixIcon: const Icon(Icons.qr_code_2),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(radiusMd),
                ),
              ),
              textInputAction: TextInputAction.go,
              onSubmitted: (_) => _open(),
            ),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
              icon: const Icon(Icons.arrow_forward),
              onPressed: _open,
              label: Text(t.homeOpen),
            ),
          ],
        ),
        Panel(
          color: Theme.of(context).colorScheme.secondaryContainer,
          children: [
            Row(
              children: [
                const Icon(Icons.lightbulb_outline),
                const SizedBox(width: 10),
                Expanded(child: Text(t.homeExploreNote)),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

/// The signed-in customer's entries across all organizations.
class _MyEntriesTab extends StatelessWidget {
  const _MyEntriesTab();

  String _status(BuildContext context, Json e) {
    final t = context.t;
    if (e['cancelled'] == true) return t.homeStatusCancelled;
    if (e['drawn'] != true) {
      return t.homeStatusRegistered(fmtTime(context, e['closes_at']));
    }
    if (e['slot'] != null) return t.homeStatusSlot(fmtTime(context, e['slot']));
    return t.homeStatusWaiting('${e['rank']}');
  }

  @override
  Widget build(BuildContext context) => AsyncView<List>(
    load: Api.myEntries,
    builder: (context, list, reload) {
      final cs = Theme.of(context).colorScheme;
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          HeroHeader(
            icon: Icons.event_note_outlined,
            title: context.t.homeTabEntries,
            subtitle: context.t.homeEntriesHero,
          ),
          if (list.isEmpty)
            EmptyState(Icons.event_busy_outlined, context.t.homeEntriesEmpty),
          for (final Json e in list)
            Card(
              color: e['slot'] != null && e['cancelled'] != true
                  ? cs.primaryContainer
                  : null,
              child: ListTile(
                leading: Icon(
                  e['cancelled'] == true
                      ? Icons.event_busy_outlined
                      : e['slot'] != null
                      ? Icons.event_available
                      : Icons.hourglass_top,
                  color: cs.primary,
                ),
                title: Text('${e['org_name']} · ${e['service']}'),
                subtitle: Text(_status(context, e)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => WindowScreen(id: e['window_id']),
                    ),
                  );
                  reload();
                },
              ),
            ),
        ],
      );
    },
  );
}

/// Organizations the user manages or staffs, and creating a new one.
class _MyOrgsTab extends StatelessWidget {
  const _MyOrgsTab();

  @override
  Widget build(BuildContext context) => AsyncView<List>(
    load: Api.myOrgs,
    builder: (context, list, reload) {
      final t = context.t;
      final cs = Theme.of(context).colorScheme;
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          HeroHeader(
            icon: Icons.storefront_outlined,
            title: t.homeTabOrgs,
            subtitle: t.homeOrgsHero,
          ),
          for (final Json o in list)
            Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: cs.primary.withValues(alpha: 0.12),
                  child: Icon(Icons.business, color: cs.primary),
                ),
                title: Text(o['name']),
                subtitle: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: o['slug'],
                        style: const TextStyle(fontFamily: 'monospace'),
                      ),
                      TextSpan(
                        text:
                            ' · ${o['role'] == 'admin' ? t.homeRoleAdmin : t.homeRoleStaff}',
                      ),
                    ],
                  ),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OrgScreen(slug: o['slug']),
                    ),
                  );
                  reload();
                },
              ),
            ),
          if (list.isEmpty)
            EmptyState(Icons.add_business_outlined, t.homeOrgsEmpty),
          const SizedBox(height: 8),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(50),
            ),
            icon: const Icon(Icons.add_business),
            label: Text(t.homeCreateOrg),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CreateOrgScreen()),
              );
              reload();
            },
          ),
        ],
      );
    },
  );
}
