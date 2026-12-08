import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../core/core_api.dart';
import '../core/core_controller.dart';
import '../core/models.dart';
import '../l10n/app_localizations.dart';
import '../app_info.dart';
import 'links.dart';
import 'mark.dart';
import 'theme.dart';

/// The first screen: sign in with a Firefox Account. Connect is unreachable
/// until an account is ready.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.core});

  final CoreController core;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _answer = TextEditingController();
  final _form = GlobalKey<FormState>();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();

  SignInState? _state;
  SignInState? _checking;
  String? _error;
  String _formProblem = '';
  String _formProblemText = '';
  bool _sending = false;
  bool _showPassword = false;
  Timer? _poll;

  CoreApi? get _api => widget.core.api;

  @override
  void initState() {
    super.initState();
    _emailFocus.addListener(() => setState(() {}));
    _passwordFocus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _poll?.cancel();
    _email.dispose();
    _password.dispose();
    _answer.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  static const _formProblems = {SignInError.wrongPassword, SignInError.noAccount};

  void _follow(SignInState s) {
    _poll?.cancel();
    final fromForm = _checking != null;
    _checking = null;
    if (s.step == SignInStep.failed && _formProblems.contains(s.errorCode)) {
      _state = null;
      _formProblem = s.errorCode;
      _formProblemText = s.error;
      final field = s.errorCode == SignInError.wrongPassword ? _password : _email;
      final focus = s.errorCode == SignInError.wrongPassword
          ? _passwordFocus
          : _emailFocus;
      field.selection = TextSelection.collapsed(offset: field.text.length);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) focus.requestFocus();
      });
      return;
    }
    if (fromForm) {
      if (s.passwordAccepted) {
        TextInput.finishAutofillContext();
      } else if (s.step == SignInStep.working) {
        _checking = s;
        _poll = Timer.periodic(const Duration(seconds: 1), (_) => _read());
        return;
      }
    }
    _state = s;
    if (s.finished) {
      if (s.step == SignInStep.done) {
        _password.clear();
        widget.core.refresh(accountsToo: true);
      }
      return;
    }
    _poll = Timer.periodic(const Duration(seconds: 1), (_) => _read());
  }

  Future<void> _read() async {
    final id = (_state ?? _checking)?.id;
    final api = _api;
    if (id == null || api == null) return;
    try {
      final next = await api.signInState(id);
      if (!mounted) return;
      if (next.step != _state?.step) _answer.clear();
      setState(() => _follow(next));
    } on Exception {
      // The next tick retries; the core may be busy.
    }
  }

  Future<void> _send(Future<SignInState> Function(CoreApi api) call) async {
    final api = _api;
    if (api == null) return;
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      final next = await call(api);
      if (!mounted) return;
      setState(() => _follow(next));
    } on CoreApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } on CoreUnavailable catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  void _start() {
    if (!_form.currentState!.validate()) return;
    final email = _email.text.trim();
    final password = _password.text;
    _formProblem = '';
    _send((api) async {
      final started = await api.startSignIn(email, password);
      _checking = started;
      return started;
    });
  }

  void _submitAnswer() {
    final value = _answer.text.trim();
    final id = _state?.id;
    if (value.isEmpty || id == null) return;
    _send((api) => api.answerSignIn(id, value));
  }

  void _restart() {
    setState(() {
      _poll?.cancel();
      _state = null;
      _checking = null;
      _error = null;
      _formProblem = '';
      _answer.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = _state;
    final busy = _sending || _checking != null;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: AutofillGroup(
                onDisposeAction: AutofillContextAction.cancel,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Center(child: BoltTile(size: 92)),
                    const SizedBox(height: 24),
                    Text(
                      l.appTitle,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l.tagline,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: RyColors.muted(Theme.of(context).brightness),
                      ),
                    ),
                    const SizedBox(height: 36),
                    if (s == null) _credentials(l, busy) else _progress(l, s),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _credentials(AppLocalizations l, bool busy) {
    return Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l.signInIntro,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          TextFormField(
            controller: _email,
            focusNode: _emailFocus,
            autofocus: true,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (_) => _passwordFocus.requestFocus(),
            autofillHints: const [AutofillHints.email, AutofillHints.username],
            textDirection: TextDirection.ltr,
            decoration: InputDecoration(
              labelText: l.email,
              prefixIcon: const Icon(Icons.alternate_email_rounded),
            ),
            validator: (v) => (v ?? '').contains('@') ? null : l.emailInvalid,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _password,
            focusNode: _passwordFocus,
            obscureText: !_showPassword,
            enableSuggestions: false,
            autocorrect: false,
            autofillHints: const [AutofillHints.password],
            textDirection: TextDirection.ltr,
            decoration: InputDecoration(
              labelText: l.password,
              prefixIcon: const Icon(Icons.key_rounded),
              suffixIcon: IconButton(
                tooltip: _showPassword ? l.hidePassword : l.showPassword,
                icon: Icon(
                  _showPassword ? Icons.visibility_off_rounded : Icons.visibility_rounded,
                ),
                onPressed: () => setState(() => _showPassword = !_showPassword),
              ),
            ),
            validator: (v) => (v ?? '').isEmpty ? l.passwordEmpty : null,
            onFieldSubmitted: (_) => _start(),
          ),
          const SizedBox(height: 12),
          if (_error != null)
            _ErrorBox(_error!)
          else if (_formProblem.isNotEmpty)
            _ErrorBox(_problem(l, _formProblem, _formProblemText)),
          if (_formProblem == SignInError.noAccount) ...[
            const SizedBox(height: 12),
            Text(
              l.signInNoAccountHint,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: RyColors.muted(Theme.of(context).brightness),
              ),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: OutlinedButton.icon(
                onPressed: () => openLink(firefoxAccountSignUpUrl),
                icon: const Icon(Icons.open_in_new_rounded, size: 18),
                label: Text(l.createAccountButton),
              ),
            ),
          ],
          const SizedBox(height: 24),
          FilledButton(
            onPressed: busy ? null : _start,
            child: busy
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(l.signIn),
          ),
        ],
      ),
    );
  }

  String _instruction(AppLocalizations l, SignInState s) => switch (s.step) {
    SignInStep.needEmailCode => l.stepEmailCode(s.email),
    SignInStep.needTotp => l.stepTotp,
    SignInStep.needUnblockCode => l.stepUnblockCode(s.email),
    SignInStep.needCaptcha => l.stepCaptcha,
    SignInStep.needEmailLink => l.stepEmailLink(s.email),
    SignInStep.working => l.signingIn,
    SignInStep.failed => l.signInFailed,
    SignInStep.cancelled => l.signInCancelled,
    _ => s.message,
  };

  String _problem(AppLocalizations l, String code, String text) => switch (code) {
    SignInError.noAccount => l.signInNoAccount,
    SignInError.wrongPassword => l.signInWrongPassword,
    SignInError.noPassword => l.signInNoPassword,
    SignInError.tooManyAttempts => l.signInTooManyAttempts,
    SignInError.unblockCodeRejected => l.signInUnblockRejected,
    SignInError.wrongCode => l.signInWrongCode,
    SignInError.wrongTotp => l.signInWrongTotp,
    SignInError.tooManyCodes => l.signInTooManyCodes,
    SignInError.timedOut => l.signInTimedOut,
    SignInError.network => l.signInNetwork,
    SignInError.dns => l.signInDns,
    SignInError.tokenBlocked => l.signInFailed,
    _ => text,
  };

  Widget _progress(AppLocalizations l, SignInState s) {
    final instruction = _instruction(l, s);
    final error = s.step == SignInStep.working
        ? null
        : _error ?? (s.error.isEmpty ? null : _problem(l, s.errorCode, s.error));
    final numericCode =
        s.step == SignInStep.needEmailCode || s.step == SignInStep.needTotp;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (s.step == SignInStep.done)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(
              Icons.check_circle_rounded,
              color: RyColors.primary,
              size: 34,
            ),
            title: Text(l.accountReady),
            subtitle: Text(l.accountReadyHint),
          )
        else if (s.step == SignInStep.working ||
            s.step == SignInStep.needEmailLink)
          Row(
            children: [
              const SizedBox.square(
                dimension: 22,
                child: CircularProgressIndicator(strokeWidth: 2.5),
              ),
              const SizedBox(width: 16),
              Expanded(child: Text(instruction)),
            ],
          )
        else if (instruction.isNotEmpty)
          Text(instruction),
        if (s.step == SignInStep.needCaptcha && s.captcha.isNotEmpty) ...[
          const SizedBox(height: 16),
          _Captcha(dataUrl: s.captcha),
        ],
        if (s.needsAnswer) ...[
          const SizedBox(height: 16),
          TextField(
            key: ValueKey(s.step),
            controller: _answer,
            autofocus: true,
            autofillHints: s.step == SignInStep.needCaptcha
                ? null
                : const [AutofillHints.oneTimeCode],
            keyboardType: numericCode ? TextInputType.number : null,
            inputFormatters: numericCode ? const [_CodeDigits()] : null,
            textDirection: s.step == SignInStep.needCaptcha
                ? null
                : TextDirection.ltr,
            textAlign: numericCode ? TextAlign.center : TextAlign.start,
            style: numericCode
                ? Theme.of(context).textTheme.titleLarge?.copyWith(letterSpacing: 6)
                : null,
            decoration: InputDecoration(
              labelText: s.step == SignInStep.needCaptcha ? l.captchaLabel : l.codeLabel,
            ),
            onSubmitted: (_) => _submitAnswer(),
          ),
        ],
        if (error != null && s.step != SignInStep.done) ...[
          const SizedBox(height: 12),
          _ErrorBox(error),
        ],
        const SizedBox(height: 24),
        if (s.step == SignInStep.done)
          FilledButton(onPressed: _restart, child: Text(l.done))
        else if (s.finished)
          OutlinedButton(onPressed: _restart, child: Text(l.tryAgain))
        else if (s.needsAnswer)
          FilledButton(
            onPressed: _sending ? null : _submitAnswer,
            child: Text(l.continueLabel),
          ),
      ],
    );
  }
}

class _ErrorBox extends StatelessWidget {
  const _ErrorBox(this.message);

  final String message;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: RyColors.error.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Text(
      message,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: RyColors.error),
    ),
  );
}

class _Captcha extends StatelessWidget {
  const _Captcha({required this.dataUrl});

  final String dataUrl;

  @override
  Widget build(BuildContext context) {
    final comma = dataUrl.indexOf(',');
    try {
      final bytes = base64Decode(dataUrl.substring(comma + 1));
      return ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.memory(bytes, height: 120, fit: BoxFit.contain),
      );
    } on FormatException {
      return _ErrorBox(AppLocalizations.of(context).captchaBroken);
    }
  }
}

/// Keeps the digits of a typed or pasted code and drops everything else;
/// Persian and Arabic-Indic digits become 0-9.
class _CodeDigits extends TextInputFormatter {
  const _CodeDigits();

  static String? _digit(int rune) {
    if (rune >= 0x30 && rune <= 0x39) return String.fromCharCode(rune);
    if (rune >= 0x6F0 && rune <= 0x6F9) return '${rune - 0x6F0}';
    if (rune >= 0x660 && rune <= 0x669) return '${rune - 0x660}';
    return null;
  }

  static String _digits(String text) =>
      text.runes.map(_digit).whereType<String>().join();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = _digits(newValue.text);
    if (text == newValue.text) return newValue;
    final end = newValue.selection.end.clamp(0, newValue.text.length);
    final cursor = _digits(newValue.text.substring(0, end)).length;
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: cursor),
    );
  }
}
