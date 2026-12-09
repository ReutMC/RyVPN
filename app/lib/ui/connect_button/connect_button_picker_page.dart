import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../app_settings.dart';
import '../../l10n/app_localizations.dart';
import '../theme.dart';
import 'ry_connect_button.dart';

/// The Connect Button Style picker: a live demo of the chosen design at
/// the top (it runs through its states), and the grid of all 32 designs,
/// each previewed connecting, with a check on the chosen one. A tap
/// chooses, saves, and closes the page.
class ConnectButtonPickerPage extends StatefulWidget {
  const ConnectButtonPickerPage({super.key, required this.settings});

  final AppSettings settings;

  @override
  State<ConnectButtonPickerPage> createState() =>
      _ConnectButtonPickerPageState();
}

class _ConnectButtonPickerPageState extends State<ConnectButtonPickerPage> {
  /// The demo cycles through the states of the chosen design.
  Timer? _demo;
  int _step = 0;

  static const _durations = [
    Duration(milliseconds: 1600),
    Duration(milliseconds: 2600),
    Duration(milliseconds: 2600),
  ];

  RyConnectState get _demoState =>
      switch (_step) { 1 => RyConnectState.connecting, 2 => RyConnectState.on, _ => RyConnectState.off };

  String _demoCaption(AppLocalizations l) => switch (_demoState) {
    RyConnectState.off => l.connectButtonPreviewOff,
    RyConnectState.connecting => l.connectButtonPreviewConnecting,
    RyConnectState.on => l.connectButtonPreviewOn,
  };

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
    final fa = Localizations.localeOf(context).languageCode == 'fa';
    final colors = RyButtonColors.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l.chooseConnectButtonStyle)),
      body: ListenableBuilder(
        listenable: widget.settings,
        builder: (context, _) {
          final chosen = widget.settings.connectButtonStyle;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  child: Column(
                    children: [
                      // The demo at its natural size, scaled up or down
                      // to fill the card: the circular designs grow, the
                      // wide ones keep their shape.
                      SizedBox(
                        height: 210,
                        width: double.infinity,
                        child: Center(
                          child: FittedBox(
                            fit: BoxFit.contain,
                            child: RyConnectButton(
                              key: ValueKey('style-$chosen'),
                              style: chosen,
                              state: _demoState,
                              labels: RyConnectLabels.of(l),
                              onTap: () {},
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _demoCaption(l),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: RyColors.muted(Theme.of(context).brightness),
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        chosen.label(fa: fa),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: RyColors.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                gridDelegate:
                    const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 250,
                      mainAxisExtent: 245,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                itemCount: RyConnectButtonStyle.values.length,
                itemBuilder: (context, index) => _StyleTile(
                  style: RyConnectButtonStyle.values[index],
                  selected: RyConnectButtonStyle.values[index] == chosen,
                  fa: fa,
                  colors: colors,
                  onTap: () {
                    widget.settings.update(connectButtonStyle: RyConnectButtonStyle.values[index]);
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// One tile of the grid: a live preview of a design (connecting, so the
/// animations show), the design's name, and a check on the chosen one.
class _StyleTile extends StatelessWidget {
  const _StyleTile({
    required this.style,
    required this.selected,
    required this.fa,
    required this.colors,
    required this.onTap,
  });

  final RyConnectButtonStyle style;
  final bool selected;
  final bool fa;
  final RyButtonColors colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Semantics(
      selected: selected,
      label: '${style.label(fa: fa)}, ${l.connectButtonPreviewConnecting}',
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: selected ? colors.a : colors.line,
              width: selected ? 2 : 1,
            ),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: colors.glow,
                      blurRadius: 22,
                      spreadRadius: 1,
                    ),
                  ]
                : null,
          ),
          child: Column(
            children: [
              Align(
                alignment: AlignmentDirectional.topEnd,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: selected ? 1 : 0,
                  child: Icon(
                    Icons.check_circle_rounded,
                    color: colors.a,
                    size: 22,
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: RyConnectButton(
                      style: style,
                      state: RyConnectState.connecting,
                      compactPreview: true,
                      labels: RyConnectLabels.of(l),
                      onTap: onTap,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                style.label(fa: fa),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: selected ? colors.a : colors.text,
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
