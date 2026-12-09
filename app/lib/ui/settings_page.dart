import 'package:material_ui/material_ui.dart';

import '../app_settings.dart';
import '../core/core_controller.dart';
import '../app_info.dart';
import '../core/models.dart';
import '../l10n/app_localizations.dart';
import '../ui/about_page.dart';
import '../ui/connect_button.dart';
import '../ui/connect_style_page.dart';
import '../ui/theme.dart';

/// One simple screen: the theme, the language, signing out, and About.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key, required this.core, required this.settings});

  final CoreController core;
  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.settingsTitle)),
      body: ListenableBuilder(
        listenable: Listenable.merge([core, settings]),
        builder: (context, _) => ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          children: [
            _SectionTitle(l.theme),
            Card(
              child: Column(
                children: [
                  _Choice(
                    title: l.themeSystem,
                    selected: settings.themeMode == ThemeMode.system,
                    onTap: () => settings.update(themeMode: ThemeMode.system),
                  ),
                  _Choice(
                    title: l.themeLight,
                    selected: settings.themeMode == ThemeMode.light,
                    onTap: () => settings.update(themeMode: ThemeMode.light),
                  ),
                  _Choice(
                    title: l.themeDark,
                    selected: settings.themeMode == ThemeMode.dark,
                    onTap: () => settings.update(themeMode: ThemeMode.dark),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _SectionTitle(l.connectButton),
            Card(
              child: ListenableBuilder(
                listenable: settings,
                builder: (context, _) {
                  final spec = connectStyles[settings.connectStyle - 1];
                  return ListTile(
                    leading: const Icon(Icons.bolt_rounded),
                    title: Text(l.connectButton),
                    subtitle: Text('${spec.id} · ${spec.name}'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ConnectStylePage(settings: settings),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            _SectionTitle(l.connectButton),
            Card(
              child: ListenableBuilder(
                listenable: settings,
                builder: (context, _) {
                  final spec = connectStyles[settings.connectStyle - 1];
                  return ListTile(
                    leading: const Icon(Icons.bolt_rounded),
                    title: Text(l.connectButton),
                    subtitle: Text('${spec.id} · ${spec.name}'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ConnectStylePage(settings: settings),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            _SectionTitle(l.language),
            Card(
              child: Column(
                children: [
                  _Choice(
                    title: l.languageEnglish,
                    selected: settings.language == 'en' ||
                        (settings.language.isEmpty &&
                            Localizations.localeOf(context).languageCode == 'en'),
                    onTap: () => settings.update(language: 'en'),
                  ),
                  _Choice(
                    // Persian glyphs, also in the English interface.
                    title: l.languagePersian,
                    titleFamily: 'Vazirmatn',
                    selected: settings.language == 'fa',
                    onTap: () => settings.update(language: 'fa'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.info_outline_rounded),
                    title: Text(l.about),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const AboutPage()),
                    ),
                  ),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  ListTile(
                    leading: const Icon(Icons.logout_rounded),
                    title: Text(l.signOut),
                    onTap: () => confirmSignOut(context, core),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: Text(
                '${l.appTitle} ${l.version(appVersion)}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: RyColors.muted(Theme.of(context).brightness),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
    child: Text(
      text,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
        color: RyColors.primary,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.4,
      ),
    ),
  );
}

class _Choice extends StatelessWidget {
  const _Choice({
    required this.title,
    required this.selected,
    required this.onTap,
    this.titleFamily,
  });

  final String title;
  final String? titleFamily;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    title: Text(
      title,
      style: titleFamily == null
          ? null
          : TextStyle(fontFamily: titleFamily, inherit: true),
    ),
    trailing: selected
        ? const Icon(Icons.check_circle_rounded, color: RyColors.primary)
        : Icon(
            Icons.radio_button_unchecked_rounded,
            color: RyColors.muted(Theme.of(context).brightness).withValues(alpha: 0.5),
          ),
    onTap: onTap,
  );
}

/// Asks, then removes every account (the tokens go with them).
Future<void> confirmSignOut(BuildContext context, CoreController core) async {
  final l = AppLocalizations.of(context);
  final yes = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l.signOutConfirmTitle),
      content: Text(l.signOutConfirmBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l.signOut),
        ),
      ],
    ),
  );
  if (yes != true) return;
  try {
    if (core.status?.proxyOn ?? false) await core.setOn(false);
    final accounts = [...?core.accounts?.accounts];
    for (final account in accounts) {
      await core.remove(account);
    }
    await core.refresh(accountsToo: true);
  } on Exception catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l.errorGeneric(e.toString()))));
    }
  }
}

/// Whether an account is ready to connect.
bool signedIn(CoreController core) {
  final accounts = core.accounts?.accounts;
  if (accounts == null || accounts.isEmpty) return false;
  return accounts.any(
    (a) => a.status == AccountStatus.ready || a.status == AccountStatus.reserved,
  );
}
