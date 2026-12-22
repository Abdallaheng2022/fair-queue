// Staff check at the counter: appointment code (and the identifier, if the service uses one).
import 'package:flutter/material.dart';
import '../api.dart';
import '../widgets.dart';

class CounterScreen extends StatefulWidget {
  final String windowId;
  final String? idLabel;
  const CounterScreen({
    super.key,
    required this.windowId,
    required this.idLabel,
  });
  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  final _code = TextEditingController();
  final _ident = TextEditingController();
  Json? _result;

  Future<void> _check() async {
    final r = await runAction(
      context,
      () => Api.checkCounter(
        widget.windowId,
        _code.text,
        widget.idLabel == null ? null : _ident.text,
      ),
    );
    if (r != null) setState(() => _result = r);
  }

  /// Asks for confirmation, then marks the checked code as a no-show.
  Future<void> _noShow() async {
    final t = context.t;
    if (!await confirm(context, t.counterNoShowTitle, t.counterNoShowBody)) {
      return;
    }
    if (!mounted) return;
    final done = await runAction(
      context,
      () => Api.markNoShow(widget.windowId, _code.text),
    );
    if (done == null || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(done ? t.counterNoShowDone : t.counterNoShowFailed),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final scheme = Theme.of(context).colorScheme;
    final ok = _result?['ok'] == true;
    final c = ok ? scheme.primary : scheme.error;
    return Scaffold(
      appBar: AppBar(title: Text(t.counterTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Panel(
            children: [
              Directionality(
                textDirection: TextDirection.ltr,
                child: TextField(
                  controller: _code,
                  textCapitalization: TextCapitalization.characters,
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 18,
                    letterSpacing: 2,
                  ),
                  decoration: InputDecoration(
                    labelText: t.counterCode,
                    prefixIcon: const Icon(Icons.qr_code_2),
                  ),
                ),
              ),
              if (widget.idLabel != null)
                TextField(
                  controller: _ident,
                  decoration: InputDecoration(
                    labelText: t.counterShownIdent(widget.idLabel!),
                    prefixIcon: const Icon(Icons.badge_outlined),
                  ),
                ),
              FilledButton.icon(
                onPressed: _check,
                icon: const Icon(Icons.search),
                label: Text(t.counterCheck),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                ),
              ),
            ],
          ),
          if (_result != null)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: c.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(radiusLg),
                border: Border.all(color: c.withValues(alpha: 0.4)),
              ),
              child: Column(
                spacing: 10,
                children: [
                  CircleAvatar(
                    radius: 34,
                    backgroundColor: c,
                    foregroundColor: Colors.white,
                    child: Icon(ok ? Icons.check : Icons.close, size: 40),
                  ),
                  Text(
                    ok ? t.counterValid : t.counterNoMatch,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: c,
                    ),
                  ),
                  if (ok)
                    Text(
                      '${_result!['name']} · ${fmtTime(context, _result!['slot'])}',
                      textAlign: TextAlign.center,
                    ),
                  if (ok)
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: scheme.error,
                      ),
                      icon: const Icon(Icons.person_off_outlined),
                      label: Text(t.counterMarkNoShow),
                      onPressed: _noShow,
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
