import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';

/// The app's own preferences (language, theme, the last country), kept in
/// `app-settings.json` in the data folder beside the core's files. The VPN
/// settings belong to the core.
class AppSettings extends ChangeNotifier {
  AppSettings({this.file});

  final File? file;

  /// A language code (`en`, `fa`), or empty for the system language.
  String language = '';
  ThemeMode themeMode = ThemeMode.system;

  /// The country the user chose last: a code, `fastest` for the fastest
  /// one, or empty for the recommended one.
  String lastCountry = '';

  /// The app's languages, in the order the language menu lists them.
  static const supportedLanguages = ['en', 'fa'];

  /// Languages written right to left.
  static const rtlLanguages = {'fa', 'ar'};

  /// The locale of a language code such as `fa`.
  static Locale localeOf(String language) => Locale(language);

  /// The app language for the system's [locale], or English.
  static String languageFor(Locale locale) =>
      supportedLanguages.contains(locale.languageCode)
      ? locale.languageCode
      : 'en';

  /// The app language for the system's preferred [locales], in order: the
  /// first one the app has; else English.
  static String languageForList(List<Locale>? locales) {
    for (final locale in locales ?? const <Locale>[]) {
      if (supportedLanguages.contains(locale.languageCode)) {
        return languageFor(locale);
      }
    }
    return 'en';
  }

  Locale? get locale => language.isEmpty ? null : localeOf(language);

  static Future<AppSettings> load(String dataDir) async {
    final s = AppSettings(
      file: File('$dataDir${Platform.pathSeparator}app-settings.json'),
    );
    try {
      final j = jsonDecode(await s.file!.readAsString());
      if (j is Map<String, Object?>) {
        if (j['language'] case final String l
            when supportedLanguages.contains(l)) {
          s.language = l;
        }
        s.themeMode =
            ThemeMode.values.asNameMap()[j['theme']] ?? ThemeMode.system;
        if (j['last_country'] case final String c) s.lastCountry = c;
      }
    } on FileSystemException {
      // First run: the defaults.
    } on FormatException {
      // A broken file: the defaults, rewritten on the next change.
    }
    return s;
  }

  void update({
    String? language,
    ThemeMode? themeMode,
    String? lastCountry,
  }) {
    this.language = language ?? this.language;
    this.themeMode = themeMode ?? this.themeMode;
    this.lastCountry = lastCountry ?? this.lastCountry;
    notifyListeners();
    unawaited(_save());
  }

  Future<void> _save() async {
    final f = file;
    if (f == null) return;
    try {
      await f.parent.create(recursive: true);
      await f.writeAsString(
        const JsonEncoder.withIndent('  ').convert({
          'language': language,
          'theme': themeMode.name,
          'last_country': lastCountry,
        }),
      );
    } on FileSystemException {
      // Not fatal: the choice holds until the app quits.
    }
  }
}
