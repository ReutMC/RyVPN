import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../app_settings.dart';
import '../l10n/app_localizations.dart';
import 'connect_button.dart';
import 'theme.dart';

/// The Connect button's style: the 32 designs of the set, a live demo of
/// the chosen one at the top (it runs through its states), and the grid
/// of the rest; a tap chooses one, and the home screen's button follows.
class ConnectStylePage extends StatefulWidget {
  const ConnectStylePage({super.key, required this.settings});

  final AppSettings settings;

  @override
  State<ConnectStylePage> createState() => _ConnectStylePageState();
}

class _ConnectStylePageState extends State<ConnectStylePage> {
  /// The demo cycles through the states of the chosen design.
  Timer? _demo;
  int _step = 0;

  static const _durations = [
    Duration(milliseconds: 1600),
    Duration(milliseconds: 2600),
    Duration(milliseconds: 2600),
  ];

  ConnectState get _demoState =>
      switch (_step) { 1 => ConnectState.connecting, 2 => ConnectState.connected, _ => ConnectState.idle };

  @override
  void initState() {
    super.initState();
    _next();
  }

  void _next() {
    _demo?.cancel();
    _demo = Timer(_durations[_step], () {
      if (mounted) {
        setState(() => _step = (_step + 1) % _durations.length);
        _next();
      }
    });
  }

  @override
  void dispose() {
    _demo?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.connectStyleTitle)),
      body: ListenableBuilder(
        listenable: widget.settings,
        builder: (context, _) {
          final chosen = widget.settings.connectStyle;
          final spec = connectStyles[chosen - 1];
          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            children: [
              _SectionTitle(l.connectStyleDemo),
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 210,
                        child: Center(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: SizedBox(
                              width: spec.size.width * 0.78,
                              height: spec.size.height * 0.78,
                              child: ConnectButton(
                                key: ValueKey('style-$chosen'),
                                style: chosen,
                                state: _demoState,
                                labels: ConnectLabels.of(l),
                                onPressed: () {},
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$chosen · ${spec.name}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: RyColors.muted(Theme.of(context).brightness),
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              _SectionTitle(l.connectStyleChoose),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.only(bottom: 24),
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 190,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.35,
                ),
                itemCount: connectStyles.length,
                itemBuilder: (context, i) {
                  final spec = connectStyles[i];
                  final selected = spec.id == chosen;
                  return _StyleTile(
                    spec: spec,
                    selected: selected,
                    onTap: () =>
                        widget.settings.update(connectStyle: spec.id),
                  );
                },
              ),
            ],
          );
        },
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

/// One tile of the grid: a quiet preview of a design, idle, with its
/// number and name, and a ring around the chosen one.
class _StyleTile extends StatelessWidget {
  const _StyleTile({
    required this.spec,
    required this.selected,
    required this.onTap,
  });

  final ConnectStyle spec;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected
                ? RyColors.primary
                : RyColors.muted(
                    Theme.of(context).brightness,
                  ).withValues(alpha: 0.22),
            width: selected ? 1.6 : 1,
          ),
          color: selected
              ? RyColors.primary.withValues(alpha: 0.07)
              : null,
        ),
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: _Preview(spec: spec),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '${spec.id} · ${spec.name}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: selected
                    ? RyColors.primary
                    : RyColors.muted(Theme.of(context).brightness),
                fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                fontSize: 10,
              ),
            ),
            // A quiet helper for screen readers: which is chosen.
            if (selected)
              Semantics(
                label: l.connectStyleChosen,
                child: const SizedBox(width: 1, height: 1),
              ),
          ],
        ),
      ),
    );
  }
}

/// A Connect button shrunk into a preview, always idle: no animation
/// while the grid shows 32 of them. The button paints at its full size
/// and the box scales it down.
class _Preview extends StatelessWidget {
  const _Preview({required this.spec});

  final ConnectStyle spec;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      height: 104,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: SizedBox(
          width: spec.size.width * 0.55,
          height: spec.size.height * 0.55,
          child: ConnectButton(
            style: spec.id,
            state: ConnectState.idle,
            labels: ConnectLabels.of(AppLocalizations.of(context)),
            onPressed: null,
          ),
        ),
      ),
    );
  }
}
