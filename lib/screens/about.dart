// Explains who the app is for, how the lottery works, why it is fair, and when a normal booking app is enough.
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../api.dart';
import '../billing.dart';
import '../widgets.dart';
import 'plans.dart';

const _modes = ['lottery', 'weighted', 'fifo', 'seniority'];

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        HeroHeader(
          icon: Icons.balance,
          title: t.appName,
          subtitle: t.aboutHero,
        ),
        _Section(Icons.groups_outlined, t.aboutWhoTitle, [
          Text(t.aboutWhoBody),
        ]),
        _Section(Icons.trending_up, t.aboutWhereTitle, [
          Text(t.aboutWhereBody),
          Text(t.aboutWhereList),
        ]),
        _Section(Icons.event_available_outlined, t.aboutWhenNotTitle, [
          Text(t.aboutWhenNotBody),
        ]),
        _Section(Icons.casino_outlined, t.aboutHowTitle, [
          Text(t.aboutHowBody),
          for (final m in _modes)
            Text('• ${modeLabel(context, m)}: ${modeHelp(context, m)}'),
        ]),
        _Section(Icons.workspace_premium_outlined, t.aboutPlansTitle, [
          Text(t.aboutPlansBody),
          for (final p in plans)
            Text(
              '• ${planName(context, p)} (${fallbackPrices[p]}): ${switch (p) {
                'fair' => t.aboutPlanFair,
                'seniority' => t.aboutPlanSeniority,
                _ => t.aboutPlanFree,
              }}',
            ),
        ]),
        _Section(Icons.verified_user_outlined, t.aboutFairTitle, [
          Text(t.aboutFairBody),
        ], highlight: true),
        OutlinedButton.icon(
          icon: const Icon(Icons.logout),
          label: Text(t.aboutSignOut),
          onPressed: () => Supabase.instance.client.auth.signOut(),
        ),
        const SizedBox(height: 8),
        TextButton.icon(
          style: TextButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.error),
          icon: const Icon(Icons.delete_forever_outlined),
          label: Text(t.aboutDeleteAccount),
          onPressed: () => _deleteAccount(context),
        ),
      ],
    );
  }
}

/// Asks for confirmation, deletes the account on the server, then signs out.
Future<void> _deleteAccount(BuildContext context) async {
  final t = context.t;
  if (!await confirm(context, t.aboutDeleteTitle, t.aboutDeleteBody)) return;
  if (!context.mounted) return;
  final ok = await runAction(context, () async {
    await Api.deleteMyAccount();
    return true;
  });
  if (ok == true) await Supabase.instance.client.auth.signOut();
}

/// A card with an icon badge, a title, and body widgets.
class _Section extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<Widget> body;
  final bool highlight;
  const _Section(this.icon, this.title, this.body, {this.highlight = false});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Panel(
      color: highlight ? cs.primaryContainer : null,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: cs.primary.withValues(alpha: 0.12),
              child: Icon(icon, color: cs.primary, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(child: Heading(title)),
          ],
        ),
        ...body,
      ],
    );
  }
}
