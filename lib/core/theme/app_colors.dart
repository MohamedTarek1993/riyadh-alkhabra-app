import 'package:flutter/material.dart';

/// Club brand tokens. Do not use raw hex colors in feature UI.
abstract final class AppColors {
  static const Color primary = Color(0xFF10395E);
  static const Color secondary = Color(0xFF08243D);
  static const Color primaryDark = secondary;
  static const Color primarySoft = Color(0xFF9DD9FF);

  /// Light mint used on dark green surfaces.
  static const Color accentOnDark = Color(0xFF9DD9FF);

  static const Color backgroundLight = Color(0xFFF5F7FA);
  static const Color backgroundDark = secondary;
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF0B2D4A);
  static const Color logoBadge = Color(0xFFFFFFFF);

  static const Color textPrimary = Color(0xFF10395E);
  static const Color textSecondary = Color(0xFF526579);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textMuted = Color(0xFF7B8794);

  static const Color divider = Color(0xFFB7BDC6);
  static const Color error = Color(0xFFC62828);
  static const Color success = primary;
  static const Color shadow = Color(0x14000000);

  static const Color membershipBasicStart = Color(0xFF1B3D39);
  static const Color membershipBasicEnd = Color(0xFF0F1C2D);
  static const Color membershipBronzeStart = Color(0xFF4A3324);
  static const Color membershipBronzeEnd = Color(0xFF1C130D);
  static const Color membershipSilverStart = Color(0xFF555B62);
  static const Color membershipSilverEnd = Color(0xFF2A2E33);
  static const Color membershipGoldStart = Color(0xFFCB9B3C);
  static const Color membershipGoldEnd = Color(0xFF8C6313);
  static const Color membershipGoldAccent = Color(0xFFD3A329);

  static List<Color> membershipGradient(String id) {
    return switch (id) {
      'bronze' => [membershipBronzeStart, membershipBronzeEnd],
      'silver' => [membershipSilverStart, membershipSilverEnd],
      'gold' => [membershipGoldStart, membershipGoldEnd],
      _ => [membershipBasicStart, membershipBasicEnd],
    };
  }
}
