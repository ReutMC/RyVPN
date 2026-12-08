import 'package:material_ui/material_ui.dart';

import '../core/core_controller.dart';
import '../core/models.dart';
import '../core/tun_service.dart';
import '../l10n/app_localizations.dart';

/// Installs the TUN service, with the system's administrator prompt;
/// false, after telling the user, when it was declined or failed. The
/// prompt appears only here: the app runs without administrator rights
/// until the tunnel needs its service.
Future<bool> ensureTunService(BuildContext context, CoreController core) async {
  final l = AppLocalizations.of(context);
  final result = await core.installTunService(prompt: l.tunInstallPrompt);
  if (!context.mounted) return result is TunServiceDone;
  switch (result) {
    case TunServiceDone():
      return true;
    case TunServiceCancelled():
      _show(context, l.tunInstallCancelled);
    case TunServiceFailed(:final error):
      _show(context, l.tunInstallFailed(error));
  }
  return false;
}

/// What is wrong with the tunnel, in the user's language; null when the
/// tunnel is fine or has nothing to say.
String? tunProblem(AppLocalizations l, CoreStatus status) {
  final tun = status.tun;
  if (!status.tunMode || tun == null || status.state.phase == Phase.off) {
    return null;
  }
  if (tun.starting) return l.tunInstallWaiting;
  if (!tun.failed) return null;
  return switch (tun.code) {
    TunCode.missing => l.tunMissing,
    TunCode.notRunning => l.tunNotRunning,
    TunCode.outdated => l.tunOutdated,
    TunCode.appOutdated => l.tunAppOutdated,
    TunCode.busy => l.tunBusy,
    TunCode.noDriver => l.tunNoDriver,
    TunCode.lost => l.tunLost,
    _ => l.tunFailed,
  };
}

void _show(BuildContext context, String text) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
}
