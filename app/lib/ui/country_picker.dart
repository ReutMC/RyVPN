import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'package:flutter_svg/flutter_svg.dart';

import '../core/core_controller.dart';
import '../core/remote_flags.dart';
import '../core/models.dart';
import '../l10n/app_localizations.dart';
import '../ui/country_names.dart';
import '../ui/local_country_names.dart';
import '../ui/format.dart';
import 'theme.dart';

/// The chip on the home screen: the chosen country, or "Automatic".
class CountryChip extends StatelessWidget {
  const CountryChip({
    super.key,
    required this.code,
    required this.name,
    required this.latency,
    required this.onTap,
  });

  final String code;
  final String name;
  final int latency;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final automatic = code.isEmpty || code == 'fastest';
    return Semantics(
      button: true,
      label: name,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.fromLTRB(18, 12, 14, 12),
          decoration: BoxDecoration(
            color: RyColors.surface(dark ? Brightness.dark : Brightness.light),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: RyColors.muted(Theme.of(context).brightness).withValues(alpha: 0.25),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!automatic) ...[
                FlagIcon(code: code, size: 22),
                const SizedBox(width: 10),
              ] else ...[
                const Icon(Icons.public_rounded, size: 20, color: RyColors.primary),
                const SizedBox(width: 10),
              ],
              Text(
                name,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (latency > 0) ...[
                const SizedBox(width: 8),
                Text(
                  ltr(AppLocalizations.of(context).latencyMs(latency)),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: RyColors.muted(Theme.of(context).brightness),
                  ),
                ),
              ],
              const SizedBox(width: 6),
              const Icon(Icons.expand_more_rounded, size: 20, color: RyColors.primary),
            ],
          ),
        ),
      ),
    );
  }
}

/// The country menu: Automatic, then every country with its flag, name,
/// and delay, and a search field. A bottom sheet on a phone, a dialog on
/// Windows. Opening it starts a live measurement of every country's
/// delay, so the rows' figures are fresh and fill in as they arrive.
/// Returns the chosen code ("" for the recommended location, "fastest"
/// for the fastest one), or null when nothing was chosen.
Future<String?> showCountryPicker(BuildContext context, CoreController core) {
  // A fresh list and a live measurement of the delays: the sheet fills
  // in as the answers arrive.
  unawaited(
    core.loadLocations().then((_){}, onError: (_){}),
  );
  unawaited(core.pingLocations().then((_){}, onError: (_){}));
  if (MediaQuery.of(context).size.width < 600) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _CountrySheet(core: core),
    );
  }
  return showDialog<String>(
    context: context,
    builder: (_) => _CountryDialog(core: core),
  );
}

class _CountrySheet extends StatelessWidget {
  const _CountrySheet({required this.core});

  final CoreController core;

  @override
  Widget build(BuildContext context) => DraggableScrollableSheet(
    expand: false,
    initialChildSize: 0.72,
    minChildSize: 0.4,
    maxChildSize: 0.95,
    builder: (context, controller) => _CountryList(
      core: core,
      controller: controller,
      onClose: () => Navigator.of(context).pop(),
    ),
  );
}

class _CountryDialog extends StatelessWidget {
  const _CountryDialog({required this.core});

  final CoreController core;

  @override
  Widget build(BuildContext context) => Dialog(
    insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 460, maxHeight: 600),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 8, 0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    AppLocalizations.of(context).chooseCountry,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
          ),
          Expanded(
            child: _CountryList(
              core: core,
              controller: ScrollController(),
              onClose: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    ),
  );
}

class _CountryList extends StatefulWidget {
  const _CountryList({
    required this.core,
    required this.controller,
    required this.onClose,
  });

  final CoreController core;
  final ScrollController controller;
  final VoidCallback onClose;

  @override
  State<_CountryList> createState() => _CountryListState();
}

class _CountryListState extends State<_CountryList> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final core = widget.core;
    // The list follows the core: the locations load when the menu opens,
    // and the rows fill in when they arrive.
    return ListenableBuilder(
      listenable: core,
      builder: (context, _) {
        final locations = core.locations?.locations ?? const <Location>[];
        final loading = core.locations == null;
        final query = foldForSearch(_query);
        final visible = [
          for (final location in locations)
            if (query.isEmpty ||
                foldForSearch(location.name).contains(query) ||
                foldForSearch(location.code).contains(query) ||
                foldForSearch(countryName(l, location.code)).contains(query))
              location,
        ];
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: TextField(
                  onChanged: (value) => setState(() => _query = value),
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: l.searchCountry,
                    prefixIcon: const Icon(Icons.search_rounded),
                    isDense: true,
                  ),
                ),
              ),
              if (loading)
                const Padding(
                  padding: EdgeInsets.all(24),
                  child: CircularProgressIndicator(),
                )
              else if (locations.isEmpty && query.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(l.noCountries),
                )
              else
                Flexible(
                  child: ListView(
                    controller: widget.controller,
                    shrinkWrap: true,
                    padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
                    children: [
                      _row(context, code: '', name: l.automaticCountry, latency: 0),
                      for (final location in visible)
                        _row(
                          context,
                          code: location.code,
                          name: location.name,
                          latency: location.pingMs,
                          measuring: core.pingingLocations &&
                              location.pingMs == 0,
                        ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _row(
    BuildContext context, {
    required String code,
    required String name,
    required int latency,
    bool measuring = false,
  }) {
    final selected = widget.core.status?.selection == code;
    return ListTile(
      selected: selected,
      leading: code.isEmpty
          ? const Icon(Icons.public_rounded, color: RyColors.primary)
          : FlagIcon(code: code, size: 28),
      title: Text(name),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (code.isNotEmpty)
            _LatencyBadge(ms: latency, measuring: measuring),
          if (selected) ...[
            const SizedBox(width: 4),
            const Icon(Icons.check_rounded, color: RyColors.primary),
          ],
        ],
      ),
      onTap: () {
        Navigator.of(context).pop(code);
      },
    );
  }
}

/// The name of a country for the app's language, from the server list or
/// the bundled names.
String countryName(AppLocalizations l, String code) =>
    l.localeName == 'fa'
    ? (localCountryNames[code] ?? countryNames[code] ?? code)
    : (countryNames[code] ?? code);

/// A country's flag, 4:3 with rounded corners; the code in a small box
/// when there is no flag for it.
class FlagIcon extends StatelessWidget {
  const FlagIcon({super.key, required this.code, this.size = 24});

  final String code;
  final double size;

  @override
  Widget build(BuildContext context) {
    final height = size * 3 / 4;
    final fallback = Container(
      width: size,
      height: height,
      alignment: Alignment.center,
      color: RyColors.primary.withValues(alpha: 0.15),
      child: Text(
        code.toUpperCase(),
        style: TextStyle(
          fontSize: height * 0.45,
          fontWeight: FontWeight.w700,
          color: RyColors.dark,
        ),
      ),
    );
    return Container(
      width: size,
      height: height,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: RyColors.muted(Theme.of(context).brightness).withValues(alpha: 0.3),
          width: 0.5,
        ),
      ),
      child: code.length != 2 || !bundledFlags.contains(code.toLowerCase())
          ? FutureBuilder(
              future: RemoteFlags.load(code.toLowerCase()),
              builder: (context, snapshot) => switch (snapshot.data) {
                final svg? => SvgPicture.memory(
                  svg,
                  width: size,
                  height: height,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => fallback,
                ),
                null => fallback,
              },
            )
          : SvgPicture.asset(
              'assets/flags/${code.toLowerCase()}.svg',
              width: size,
              height: height,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => fallback,
            ),
    );
  }
}


/// The measured delay of a country, beside its name: green when it is
/// quick, amber when it is bearable, quiet grey when it is slow or did not
/// answer; a small turn while it is being measured.
class _LatencyBadge extends StatelessWidget {
  const _LatencyBadge({required this.ms, this.measuring = false});

  final int ms;
  final bool measuring;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    if (measuring) {
      return Semantics(
        label: l.latencyMeasuring,
        child: const SizedBox(
          width: 16,
          height: 16,
          child: Padding(
            padding: EdgeInsets.all(2),
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }
    final bright = Theme.of(context).brightness;
    final (color, on) = switch (ms) {
      > 0 && < 120 => (const Color(0xFF22A06B), Colors.white),
      > 0 && < 250 => (const Color(0xFFE8A13A), Colors.white),
      > 0 => (
        RyColors.muted(bright).withValues(alpha: 0.3),
        RyColors.muted(bright),
      ),
      _ => (
        RyColors.muted(bright).withValues(alpha: 0.2),
        RyColors.muted(bright),
      ),
    };
    final text = ms > 0 ? l.latencyMs(ms) : l.latencyUnknown;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: on,
          fontWeight: FontWeight.w700,
          fontSize: 11,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}
