import 'package:material_ui/material_ui.dart';

/// Light and dark themes. Widgets read colours from `Theme.of(context)` only.
abstract final class AppTheme {
  static const Color _primary = Color(0xFF0891B2);
  static const Color _tint = Color(0xFFE6F6FA);
  static const Color _ink = Color(0xFF0F2530);
  static const Color _danger = Color(0xFFE5484D);

  static ThemeData light() => _build(
        const ColorScheme.light(
          primary: _primary,
          onPrimary: Colors.white,
          primaryContainer: _tint,
          onPrimaryContainer: _ink,
          secondary: _primary,
          surface: Colors.white,
          onSurface: _ink,
          error: _danger,
        ),
      );

  static ThemeData dark() => _build(
        ColorScheme.fromSeed(
          seedColor: _primary,
          brightness: Brightness.dark,
        ).copyWith(primary: const Color(0xFF22B8D6), error: _danger),
      );

  static ThemeData _build(ColorScheme scheme) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        titleTextStyle: TextStyle(
          color: scheme.onSurface,
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
      ),
      snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
    );
  }
}
