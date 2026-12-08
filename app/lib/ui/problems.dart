import '../core/core_api.dart';
import '../core/ports.dart';
import '../l10n/app_localizations.dart';

/// Why the core cannot be reached, in the user's language.
String describeProblem(AppLocalizations l, CoreUnavailable e) =>
    switch (e.problem) {
      CoreProblem.starting => l.startingCore,
      CoreProblem.notAnswering => l.errNotAnswering,
      CoreProblem.refused => l.errRefused,
      CoreProblem.portInUse => l.errPortInUse('${portOf(e.detail) ?? e.detail}'),
      CoreProblem.noCore => l.errNoCore(e.detail),
      CoreProblem.exited => l.errCoreExited(e.detail),
    };
