import 'package:flutter/material.dart';
import 'tokens.dart';

abstract final class AppTheme {
  static ThemeData get light => _build(
        brightness: Brightness.light,
        background: AppTokens.lightBackground,
        surface: AppTokens.lightSurface,
        foreground: AppTokens.lightForeground,
        muted: AppTokens.lightMuted,
      );

  static ThemeData get dark => _build(
        brightness: Brightness.dark,
        background: AppTokens.darkBackground,
        surface: AppTokens.darkSurface,
        foreground: AppTokens.darkForeground,
        muted: AppTokens.darkMuted,
      );

  static ThemeData _build({
    required Brightness brightness,
    required Color background,
    required Color surface,
    required Color foreground,
    required Color muted,
  }) {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: AppTokens.accent,
      onPrimary: Colors.white,
      secondary: AppTokens.accentHover,
      onSecondary: Colors.white,
      surface: surface,
      onSurface: foreground,
      error: Colors.red,
      onError: Colors.white,
      outline: muted,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      cardColor: surface,
      dividerColor: muted.withValues(alpha: 0.3),
      textTheme: TextTheme(
        bodySmall: TextStyle(fontSize: AppTokens.smallText, color: muted),
        bodyMedium: TextStyle(fontSize: AppTokens.bodyText, color: foreground),
        titleMedium: TextStyle(
          fontSize: AppTokens.bodyText,
          fontWeight: FontWeight.w600,
          color: foreground,
        ),
      ),
      splashFactory: NoSplash.splashFactory,
    );
  }
}
