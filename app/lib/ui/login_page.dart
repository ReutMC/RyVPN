import 'package:material_ui/material_ui.dart';

import '../core/core_controller.dart';
import '../l10n/app_localizations.dart';
import 'browser_signin.dart';
import 'mark.dart';
import 'theme.dart';

/// The first screen: sign in with your Firefox Account, inside the app's
/// own browser view. Connect is unreachable until an account is ready.
/// This is the only way in; RyVPN has no email and password form.
class LoginPage extends StatelessWidget {
  const LoginPage({super.key, required this.core});

  final CoreController core;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 24),
                  const Center(child: BoltTile(size: 104)),
                  const SizedBox(height: 28),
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
                  const SizedBox(height: 40),
                  Text(
                    l.signInIntro,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 28),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    onPressed: core.connected
                        ? () => openBrowserSignIn(context, core)
                        : null,
                    icon: const Icon(Icons.login_rounded),
                    label: Text(l.signInBrowser),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    core.connected
                        ? l.signInHowHint
                        : l.coreStarting,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: RyColors.muted(Theme.of(context).brightness),
                    ),
                  ),
                  const SizedBox(height: 48),
                  Text(
                    l.madeBy,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: RyColors.muted(Theme.of(context).brightness),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
