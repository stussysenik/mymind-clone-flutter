import 'package:flutter/material.dart';

/// Single source of truth for colour, spacing, radius and type scale.
/// No colour or spacing literal belongs outside this file and themes.dart.
abstract final class AppTokens {
  static const Color accent = Color(0xFFFF6B4A);
  static const Color accentHover = Color(0xFFE35332);

  static const Color lightBackground = Color(0xFFF7F6F3);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightForeground = Color(0xFF2D2D2D);
  static const Color lightMuted = Color(0xFF6B6B6B);

  static const Color darkBackground = Color(0xFF0B1020);
  static const Color darkSurface = Color(0xFF151D31);
  static const Color darkForeground = Color(0xFFF5EFE5);
  static const Color darkMuted = Color(0xFF9AA5BD);

  static const double gutter = 8;
  static const double hairline = 1;
  static const double radius = 4;
  static const double rowHeight = 24;
  static const double mediaAspect = 0.8;
  static const double touchTarget = 48;

  static const double smallText = 11;
  static const double chromeText = 12;
  static const double bodyText = 14;
}
