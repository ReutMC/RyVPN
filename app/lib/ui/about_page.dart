import 'package:material_ui/material_ui.dart';

import '../app_info.dart';
import '../core/updates.dart';
import '../l10n/app_localizations.dart';
import '../ui/links.dart';
import '../ui/mark.dart';
import '../ui/theme.dart';

/// About: the version, the license, the disclaimer, the port limits, and
/// the update check.
class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  bool _checking = false;
  AppUpdate? _update;
  bool _failed = false;
  bool _newest = false;

  Future<void> _check() async {
    setState(() {
      _checking = true;
      _failed = false;
      _newest = false;
      _update = null;
    });
    try {
      final update = await checkForUpdate();
      if (!mounted) return;
      setState(() {
        _update = update;
        _newest = update == null;
      });
    } on Exception {
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _checking = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.aboutTitle)),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        children: [
          const SizedBox(height: 12),
          const Center(child: BoltTile(size: 88)),
          const SizedBox(height: 16),
          Center(
            child: Text(
              l.appTitle,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Center(
            child: Text(
              l.version(appVersion),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: RyColors.muted(Theme.of(context).brightness),
              ),
            ),
          ),
          const SizedBox(height: 2),
          Center(
            child: Text(
              l.madeBy,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: RyColors.muted(Theme.of(context).brightness),
              ),
            ),
          ),
          const SizedBox(height: 28),
          _Block(title: l.disclaimerTitle, body: l.disclaimerBody),
          _Block(title: l.portLimitTitle, body: l.portLimitBody),
          _Block(title: l.license, body: l.licenseDetail),
          const SizedBox(height: 8),
          if (_update != null)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.updateAvailable(_update!.version),
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    TextButton.icon(
                      onPressed: () => openLink(_update!.url),
                      icon: const Icon(Icons.open_in_new_rounded, size: 18),
                      label: Text(l.updateOpen),
                    ),
                  ],
                ),
              ),
            )
          else if (_newest)
            Text(
              l.updateNone,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: RyColors.muted(Theme.of(context).brightness),
              ),
            )
          else if (_failed)
            Text(
              l.updateFailed,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: RyColors.error,
              ),
            ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _checking ? null : _check,
            icon: _checking
                ? const SizedBox.square(
                    dimension: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.refresh_rounded, size: 18),
            label: Text(_checking ? l.updateChecking : l.updateCheck),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _Block extends StatelessWidget {
  const _Block({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 18),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: RyColors.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          body,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            height: 1.5,
            color: RyColors.muted(Theme.of(context).brightness),
          ),
        ),
      ],
    ),
  );
}
