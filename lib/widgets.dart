// Shared look and helpers: colors, cards, async loading, actions, time formatting, mode texts.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'api.dart';
import 'l10n/app_localizations.dart';
import 'locale.dart';

/// `context.t.someKey` reads a translated string.
extension Tr on BuildContext {
  AppLocalizations get t => AppLocalizations.of(this);
}

const green = Color(0xFF2F5D50);
const accent = Color(0xFFC4553A);
const cream = Color(0xFFFAF5EC);
const softGreen = Color(0xFFE3F0EA);
const gold = Color(0xFFE8A33D);
const radiusLg = 22.0;
const radiusMd = 14.0;

/// Allocation mode: short label shown to admins and customers.
String modeLabel(BuildContext context, String mode) => switch (mode) {
  'weighted' => context.t.modeWeighted,
  'fifo' => context.t.modeFifo,
  'seniority' => context.t.modeSeniority,
  _ => context.t.modeLottery,
};

/// Allocation mode: one-line explanation.
String modeHelp(BuildContext context, String mode) => switch (mode) {
  'weighted' => context.t.modeWeightedHelp,
  'fifo' => context.t.modeFifoHelp,
  'seniority' => context.t.modeSeniorityHelp,
  _ => context.t.modeLotteryHelp,
};

/// White rounded card.
class Panel extends StatelessWidget {
  final List<Widget> children;
  final Color? color;
  const Panel({super.key, required this.children, this.color});
  @override
  Widget build(BuildContext context) => Card(
    color: color,
    margin: const EdgeInsets.only(bottom: 14),
    child: Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: children,
      ),
    ),
  );
}

/// Section title in brand green.
class Heading extends StatelessWidget {
  final String text;
  const Heading(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Text(
    text,
    style: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w800,
      color: Theme.of(context).colorScheme.primary,
    ),
  );
}

/// Copyable hex value shown left-to-right.
class HexText extends StatelessWidget {
  final String label;
  final String value;
  const HexText(this.label, this.value, {super.key});
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.copy, size: 18),
            tooltip: context.t.copy,
            onPressed: () {
              Clipboard.setData(ClipboardData(text: value));
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(context.t.copied)));
            },
          ),
        ],
      ),
      Directionality(
        textDirection: TextDirection.ltr,
        child: SelectableText(
          value,
          style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
        ),
      ),
    ],
  );
}

/// Loads data, shows a spinner or error, supports pull-to-refresh and manual reload.
class AsyncView<T> extends StatefulWidget {
  final Future<T> Function() load;
  final Widget Function(
    BuildContext context,
    T data,
    Future<void> Function() reload,
  )
  builder;
  const AsyncView({super.key, required this.load, required this.builder});
  @override
  State<AsyncView<T>> createState() => _AsyncViewState<T>();
}

class _AsyncViewState<T> extends State<AsyncView<T>> {
  late Future<T> _future = widget.load();

  Future<void> _reload() async {
    final f = widget.load();
    setState(() => _future = f);
    await f.catchError((_) => null as T);
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<T>(
    future: _future,
    builder: (context, snap) {
      if (snap.hasError) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  errorText(context, snap.error!),
                  textAlign: TextAlign.center,
                ),
                TextButton(onPressed: _reload, child: Text(context.t.retry)),
              ],
            ),
          ),
        );
      }
      if (snap.connectionState != ConnectionState.done) {
        return const Center(child: CircularProgressIndicator());
      }
      return RefreshIndicator(
        onRefresh: _reload,
        child: widget.builder(context, snap.data as T, _reload),
      );
    },
  );
}

/// Runs an action, shows success or error in a snackbar; returns the result or null on error.
Future<R?> runAction<R>(
  BuildContext context,
  Future<R> Function() action, {
  String? done,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  final t = context.t;
  try {
    final r = await action();
    if (done != null) messenger.showSnackBar(SnackBar(content: Text(done)));
    return r;
  } catch (e) {
    messenger.showSnackBar(
      SnackBar(content: Text(errorTextOf(t, e)), backgroundColor: accent),
    );
    return null;
  }
}

/// Asks the user to confirm a hard-to-undo action.
Future<bool> confirm(BuildContext context, String title, String body) async =>
    await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: Text(context.t.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: Text(context.t.confirm),
          ),
        ],
      ),
    ) ??
    false;

/// Local date and time from an ISO string or DateTime, in the app language.
String fmtTime(BuildContext context, Object? t) {
  if (t == null) return '';
  final d = (t is DateTime ? t : DateTime.parse(t.toString())).toLocal();
  final lang = Localizations.localeOf(context).toLanguageTag();
  return DateFormat.yMMMd(lang).add_Hm().format(d);
}

/// Small colored label, e.g. the allocation mode.
class Tag extends StatelessWidget {
  final String text;
  final Color color;
  const Tag(this.text, {super.key, this.color = green});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      text,
      style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12),
    ),
  );
}

/// Like [runAction] for actions without a result: true on success.
Future<bool> runOk(
  BuildContext context,
  Future<void> Function() action, {
  String? done,
}) async =>
    await runAction<bool>(context, () async {
      await action();
      return true;
    }, done: done) ??
    false;

/// Gradient banner at the top of a tab: icon, title and a short line.
class HeroHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;
  const HeroHeader({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
  });
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 16),
    padding: const EdgeInsets.fromLTRB(20, 22, 20, 22),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(radiusLg + 4),
      gradient: const LinearGradient(
        begin: AlignmentDirectional.topStart,
        end: AlignmentDirectional.bottomEnd,
        colors: [Color(0xFF3C7262), green, Color(0xFF24493F)],
      ),
      boxShadow: [
        BoxShadow(
          color: green.withValues(alpha: 0.25),
          blurRadius: 18,
          offset: const Offset(0, 8),
        ),
      ],
    ),
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(radiusMd),
          ),
          child: Icon(icon, color: gold, size: 28),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.85),
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        ?trailing,
      ],
    ),
  );
}

/// Friendly placeholder when a list is empty.
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String text;
  const EmptyState(this.icon, this.text, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
    child: Column(
      children: [
        CircleAvatar(
          radius: 36,
          backgroundColor: Theme.of(
            context,
          ).colorScheme.primary.withValues(alpha: 0.1),
          child: Icon(
            icon,
            size: 34,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    ),
  );
}

/// Text that never breaks inside a word: lines wrap between words, and a word wider than the space shrinks to fit.
/// Scripts written without spaces between words (Thai, Japanese, Chinese, Korean).
final _noSpaces = RegExp(
  r'[\u0E00-\u0E7F\u3040-\u30FF\u4E00-\u9FFF\uAC00-\uD7AF]',
);

class FitWordsText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final TextAlign textAlign;
  const FitWordsText(
    this.text, {
    super.key,
    required this.style,
    this.textAlign = TextAlign.start,
  });
  @override
  Widget build(BuildContext context) => _noSpaces.hasMatch(text)
      ? Text(
          text,
          style: style,
          textAlign: textAlign,
        ) // CJK and Thai lines may break anywhere
      : LayoutBuilder(
          builder: (context, box) => Wrap(
            alignment: textAlign == TextAlign.center
                ? WrapAlignment.center
                : WrapAlignment.start,
            spacing: (style.fontSize ?? 14) * 0.3,
            children: [
              for (final word in text.split(RegExp(r'\s+')))
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: box.maxWidth),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(word, style: style),
                  ),
                ),
            ],
          ),
        );
}

/// A big number with a caption, e.g. "13 registered".
class StatTile extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  const StatTile(this.value, this.label, this.icon, {super.key});
  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme.primary;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
        decoration: BoxDecoration(
          color: c.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(radiusMd),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: c),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: c,
              ),
            ),
            FitWordsText(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Globe button that opens the language list.
class LanguageButton extends StatelessWidget {
  final Color? color;
  const LanguageButton({super.key, this.color});
  @override
  Widget build(BuildContext context) => IconButton(
    icon: Icon(Icons.language, color: color),
    tooltip: context.t.language,
    onPressed: () => showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (c) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        builder: (c, scroll) => ListView(
          controller: scroll,
          children: [
            ListTile(
              leading: const Icon(Icons.phone_android),
              title: Text(context.t.systemLanguage),
              trailing: appLocale.value == null
                  ? const Icon(Icons.check)
                  : null,
              onTap: () {
                setLocale(null);
                Navigator.pop(c);
              },
            ),
            for (final e in languageNames.entries)
              ListTile(
                title: Text(e.value),
                subtitle: Text(e.key),
                trailing: appLocale.value?.languageCode == e.key
                    ? const Icon(Icons.check)
                    : null,
                onTap: () {
                  setLocale(e.key);
                  Navigator.pop(c);
                },
              ),
          ],
        ),
      ),
    ),
  );
}
