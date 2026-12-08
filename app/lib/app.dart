import 'dart:io';

import 'package:material_ui/material_ui.dart';

import 'app_settings.dart';
import 'core/core_controller.dart';
import 'l10n/app_localizations.dart';
import 'ui/home_page.dart';
import 'ui/login_page.dart';
import 'ui/settings_page.dart';
import 'ui/theme.dart';

/// The app: the login screen until an account is ready, then the home
/// screen, in the chosen language and theme.
class RyApp extends StatelessWidget {
  const RyApp({super.key, required this.core, required this.settings});

  final CoreController core;
  final AppSettings settings;

  static const localizationsDelegates = [
    AppLocalizations.delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: settings,
    builder: (context, _) => MaterialApp(
      title: 'RyVPN',
      debugShowCheckedModeBanner: false,
      locale: settings.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localeListResolutionCallback: (locales, _) =>
          AppSettings.localeOf(AppSettings.languageForList(locales)),
      localizationsDelegates: localizationsDelegates,
      builder: (context, child) {
        final locale = Localizations.localeOf(context);
        final dark = switch (settings.themeMode) {
          ThemeMode.dark => true,
          ThemeMode.light => false,
          ThemeMode.system =>
            MediaQuery.platformBrightnessOf(context) == Brightness.dark,
        };
        return Theme(
          data: ryTheme(dark ? Brightness.dark : Brightness.light, locale.languageCode),
          child: child!,
        );
      },
      home: ListenableBuilder(
        listenable: core,
        builder: (context, _) => signedIn(core)
            ? HomePage(core: core, settings: settings)
            : LoginPage(core: core),
      ),
    ),
  );
}

/// The Windows and Android app starts the core (a child process on
/// Windows, in-process on Android) and runs the UI.
class AppBootstrap {
  static Future<void> run({
    required CoreController core,
    required AppSettings settings,
  }) async {
    runApp(RyApp(core: core, settings: settings));
    await Future<void>.delayed(Duration.zero);
  }
}

/// Whether the platform is a phone.
bool get isPhone => Platform.isAndroid;
