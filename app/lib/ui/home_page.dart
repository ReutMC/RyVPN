import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../app_info.dart';
import '../app_settings.dart';
import '../core/android_core.dart';
import '../core/core_api.dart';
import '../core/core_controller.dart';
import '../core/models.dart';
import '../l10n/app_localizations.dart';
import '../ui/connect_button/ry_connect_button.dart';
import '../ui/country_picker.dart';
import '../ui/settings_page.dart';
import '../ui/tunnel.dart';
import '../ui/theme.dart';

/// The home screen: the status, the country, the Connect button, and a
/// small timer. Nothing else.
class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.core,
    required this.settings,
  });

  final CoreController core;
  final AppSettings settings;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Timer? _timer;
  Duration _elapsed = Duration.zero;

  CoreController get core => widget.core;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    // The countries for the chip's latency and the picker. Errors are
    // left to the picker, which tries again when it opens.
    unawaited(
      core.loadLocations().then((_){}, onError: (_){}),
    );
  }

  void _tick() {
    final started = core.status?.proxy?.startedAt;
    if (started == null) {
      if (_elapsed != Duration.zero) setState(() => _elapsed = Duration.zero);
      return;
    }
    final next = DateTime.now().difference(started);
    if (next.inSeconds != _elapsed.inSeconds) {
      setState(() => _elapsed = next.isNegative ? Duration.zero : next);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _toggle() async {
    final l = AppLocalizations.of(context);
    final status = core.status;
    if (status == null) return;
    if (status.proxyOn) {
      await core.setOn(false);
      return;
    }
    HapticFeedback.mediumImpact();
    try {
      // Windows: the TUN service, and the mode that routes everything into
      // it. The first time, Windows asks for administrator permission.
      if (status.tunSupported) {
        final tun = status.tun;
        // Installing it again repairs what that fixes: a service that is
        // registered but does not run, one too old to update itself, or
        // one of an older version that failed. Windows asks for
        // administrator permission.
        final repair =
            tun != null &&
            tun.failed &&
            (tun.code == TunCode.notRunning ||
                tun.code == TunCode.outdated ||
                (tun.code == TunCode.failed &&
                    tun.serviceVersion != '' &&
                    tun.serviceVersion != appVersion));
        if (!(tun?.installed ?? false) || repair) {
          if (!await ensureTunService(context, core)) return;
        }
        if ((core.status?.systemProxy ?? '') != 'tun') {
          await core.setSystemProxy('tun');
        }
      }
      await core.setOn(true);
    } on VpnNotAllowed {
      if (mounted) _show(l.vpnDenied);
    } on CoreUnavailable {
      if (mounted) _show(l.coreUnavailable);
    } on Exception catch (e) {
      if (mounted) _show(l.errorGeneric(e.toString()));
    }
  }

  void _show(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final status = core.status;
    final connected = status != null && status.confirmedBy(core.lastTest);
    final connecting = status != null &&
        status.proxyOn &&
        !connected &&
        status.state.phase != Phase.off;
    final country = status?.selection ?? '';
    final countryName = status?.selectionName ?? '';
    final showTimer = connected && _elapsed > Duration.zero;
    // A TUN that is not on while the mode is set leaves the connection
    // unexplained (the proxy tests through itself); its reason shows
    // here, ahead of the ordinary hints.
    final tunnelProblem = status == null ? null : tunProblem(l, status);
    final hint = tunnelProblem ??
        (connected
            ? l.connectedHint(_countryName(l, country, countryName))
            : connecting
            ? l.connectingHint
            : l.tagline);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 12, 0),
              child: Row(
                children: [
                  const SizedBox(width: 48),
                  Expanded(
                    child: Text(
                      l.appTitle,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: l.settingsTitle,
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => SettingsPage(
                          core: core,
                          settings: widget.settings,
                        ),
                      ),
                    ),
                    icon: const Icon(Icons.settings_outlined),
                  ),
                ],
              ),
            ),
            const Spacer(flex: 2),
            Text(
              status == null || status.state.phase == Phase.off
                  ? l.statusDisconnected
                  : connected
                  ? l.statusConnected
                  : connecting
                  ? l.statusConnecting
                  : l.statusDisconnected,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              hint,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: tunnelProblem == null
                    ? RyColors.muted(Theme.of(context).brightness)
                    : RyColors.error,
              ),
            ),
            const SizedBox(height: 32),
            // The Connect button, in the style the user picked: the
            // design paints at its natural size and the box scales it
            // into the space, so every shape of the set fits.
            SizedBox(
              width: 270,
              height: 270,
              child: FittedBox(
                fit: BoxFit.contain,
                child: RyConnectButton(
                  style: widget.settings.connectButtonStyle,
                  state: connected
                      ? RyConnectState.on
                      : connecting
                      ? RyConnectState.connecting
                      : RyConnectState.off,
                  labels: RyConnectLabels.of(l),
                  enabled: status != null &&
                      !core.switchingProxy &&
                      !(status.tunSupported && core.installingTun),
                  onTap: _toggle,
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 22,
              child: showTimer
                  ? Text(
                      _formatDuration(_elapsed),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: RyColors.muted(Theme.of(context).brightness),
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    )
                  : null,
            ),
            const Spacer(flex: 3),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
              child: CountryChip(
                code: country,
                name: _countryName(l, country, countryName),
                latency: _selectedLatency(country),
                onTap: () async {
                  final chosen = await showCountryPicker(context, core);
                  if (chosen == null) return;
                  widget.settings.update(lastCountry: chosen);
                  await core.setLocation(chosen);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  int _selectedLatency(String code) {
    if (code.isEmpty || code == 'fastest') return 0;
    for (final location in core.locations?.locations ?? const <Location>[]) {
      if (location.code == code) return location.pingMs;
    }
    return 0;
  }

  String _countryName(
    AppLocalizations l,
    String code,
    String coreName,
  ) {
    if (code.isEmpty || code == 'fastest') return l.automaticCountry;
    return coreName.isNotEmpty ? coreName : code;
  }
}

String _formatDuration(Duration d) {
  final hours = d.inHours;
  final minutes = d.inMinutes.remainder(60);
  final seconds = d.inSeconds.remainder(60);
  final mm = minutes.toString().padLeft(2, '0');
  final ss = seconds.toString().padLeft(2, '0');
  return hours > 0 ? '$hours:$mm:$ss' : '$mm:$ss';
}
