// Sign in or create an account with email and password.
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../api.dart';
import '../widgets.dart';

const _minPassword = 8;
const _maxCardWidth = 440.0;

/// Deep link the confirmation email opens; must be in Supabase Auth → Redirect URLs.
const authRedirect = 'com.fairqueue.app://login-callback';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _signUp = false;
  bool _busy = false;
  String? _message;

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    final t = context.t;
    setState(() {
      _busy = true;
      _message = null;
    });
    final auth = Supabase.instance.client.auth;
    try {
      if (_signUp) {
        final r = await auth.signUp(
          email: _email.text.trim(),
          password: _password.text,
          emailRedirectTo: authRedirect,
        );
        if (r.session == null) _message = t.authConfirmSent;
      } else {
        await auth.signInWithPassword(
          email: _email.text.trim(),
          password: _password.text,
        );
      }
    } catch (e) {
      _message = errorTextOf(t, e);
    }
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: _maxCardWidth),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
                      child: Form(
                        key: _form,
                        child: Column(
                          spacing: 14,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(radiusLg),
                              child: Image.asset('assets/icon.png', height: 96),
                            ),
                            Text(
                              t.appName,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w800,
                                color: cs.primary,
                              ),
                            ),
                            Text(
                              t.authTagline,
                              textAlign: TextAlign.center,
                              style: TextStyle(color: cs.onSurfaceVariant),
                            ),
                            const SizedBox(height: 4),
                            TextFormField(
                              controller: _email,
                              keyboardType: TextInputType.emailAddress,
                              textDirection: TextDirection.ltr,
                              autofillHints: const [AutofillHints.email],
                              decoration: InputDecoration(
                                labelText: t.authEmail,
                                prefixIcon: const Icon(Icons.alternate_email),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(radiusMd),
                                ),
                              ),
                              validator: (v) => (v ?? '').contains('@')
                                  ? null
                                  : t.authEmailInvalid,
                            ),
                            TextFormField(
                              controller: _password,
                              obscureText: true,
                              decoration: InputDecoration(
                                labelText: t.authPassword,
                                prefixIcon: const Icon(Icons.lock_outline),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(radiusMd),
                                ),
                              ),
                              validator: (v) => (v ?? '').length < _minPassword
                                  ? t.authPasswordShort(_minPassword)
                                  : null,
                            ),
                            FilledButton(
                              style: FilledButton.styleFrom(
                                minimumSize: const Size.fromHeight(54),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(radiusMd),
                                ),
                              ),
                              onPressed: _busy ? null : _submit,
                              child: _busy
                                  ? const SizedBox.square(
                                      dimension: 22,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.5,
                                      ),
                                    )
                                  : Text(
                                      _signUp ? t.authSignUp : t.authSignIn,
                                      style: const TextStyle(fontSize: 16),
                                    ),
                            ),
                            TextButton(
                              onPressed: () =>
                                  setState(() => _signUp = !_signUp),
                              child: Text(
                                _signUp ? t.authHaveAccount : t.authNoAccount,
                              ),
                            ),
                            if (_message != null)
                              Text(_message!, textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const PositionedDirectional(
              top: 4,
              end: 4,
              child: LanguageButton(),
            ),
          ],
        ),
      ),
    );
  }
}
