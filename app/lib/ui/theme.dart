import 'package:material_ui/material_ui.dart';

/// The app's palette: turquoise blue on a deep teal surface.
abstract final class RyColors {
  static const primary = Color(0xFF14C4D6);
  static const dark = Color(0xFF0A8FA3);
  static const light = Color(0xFF7AE8F2);
  static const error = Color(0xFFFF6B6B);

  // Dark theme.
  static const darkBackground = Color(0xFF0A1316);
  static const darkSurface = Color(0xFF12232A);
  static const darkText = Color(0xFFE8F7F9);
  static const darkMuted = Color(0xFF8FB3BB);

  // Light theme.
  static const lightBackground = Color(0xFFF2FBFC);
  static const lightSurface = Color(0xFFFFFFFF);
  static const lightText = Color(0xFF0B2A30);
  static const lightMuted = Color(0xFF5A7F87);

  static Color background(Brightness brightness) =>
      brightness == Brightness.dark ? darkBackground : lightBackground;

  static Color surface(Brightness brightness) =>
      brightness == Brightness.dark ? darkSurface : lightSurface;

  static Color text(Brightness brightness) =>
      brightness == Brightness.dark ? darkText : lightText;

  static Color muted(Brightness brightness) =>
      brightness == Brightness.dark ? darkMuted : lightMuted;
}

/// The font for a language: Vazirmatn for Persian, Inter for everything
/// else.
String languageFont(String languageCode) =>
    languageCode == 'fa' ? 'Vazirmatn' : 'Inter';

ThemeData ryTheme(Brightness brightness, String languageCode) {
  final scheme = ColorScheme(
    brightness: brightness,
    primary: RyColors.primary,
    onPrimary: Colors.white,
    secondary: RyColors.light,
    onSecondary: RyColors.dark,
    error: RyColors.error,
    onError: Colors.white,
    surface: RyColors.surface(brightness),
    onSurface: RyColors.text(brightness),
    surfaceContainerHighest: RyColors.surface(brightness),
    onSurfaceVariant: RyColors.muted(brightness),
    outline: RyColors.muted(brightness).withValues(alpha: 0.35),
    outlineVariant: RyColors.muted(brightness).withValues(alpha: 0.18),
  );
  final base = ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: RyColors.background(brightness),
    fontFamily: languageFont(languageCode),
  );
  return base.copyWith(
    textTheme: base.textTheme.apply(
      bodyColor: RyColors.text(brightness),
      displayColor: RyColors.text(brightness),
    ),
    splashFactory: InkSparkle.splashFactory,
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: RyColors.primary,
        foregroundColor: Colors.white,
        minimumSize: const Size(48, 48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: RyColors.primary,
        minimumSize: const Size(48, 44),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: RyColors.text(brightness),
        side: BorderSide(color: RyColors.muted(brightness).withValues(alpha: 0.4)),
        minimumSize: const Size(48, 48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: RyColors.surface(brightness),
      hintStyle: TextStyle(color: RyColors.muted(brightness)),
      labelStyle: TextStyle(color: RyColors.muted(brightness)),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: RyColors.muted(brightness).withValues(alpha: 0.35),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: RyColors.muted(brightness).withValues(alpha: 0.35),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: RyColors.primary, width: 2),
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: RyColors.surface(brightness),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: RyColors.muted(brightness).withValues(alpha: 0.18),
        ),
      ),
    ),
    dividerTheme: DividerThemeData(
      color: RyColors.muted(brightness).withValues(alpha: 0.15),
      space: 1,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: RyColors.surface(brightness),
      surfaceTintColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: RyColors.surface(brightness),
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: RyColors.text(brightness),
      contentTextStyle: TextStyle(
        color: RyColors.background(brightness),
        fontFamily: languageFont(languageCode),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: RyColors.primary,
    ),
  );
}
