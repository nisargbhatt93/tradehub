import 'package:flutter/material.dart';

class AppColors {
  // Backgrounds
  static const Color background = Color(0xFF0D1117);
  static const Color surface = Color(0xFF161B22);
  static const Color card = Color(0xFF1C2333);
  static const Color cardLight = Color(0xFF21262D);

  // Primary & Accent
  static const Color primary = Color(0xFFFF6B35);
  static const Color primaryDark = Color(0xFFE55A24);
  static const Color primaryLight = Color(0xFFFF8C5A);
  static const Color accent = Color(0xFF00D4AA);
  static const Color accentLight = Color(0xFF00EFC0);

  // Text
  static const Color textPrimary = Color(0xFFE6EDF3);
  static const Color textSecondary = Color(0xFF8B949E);
  static const Color textMuted = Color(0xFF484F58);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Status
  static const Color success = Color(0xFF3FB950);
  static const Color warning = Color(0xFFD29922);
  static const Color error = Color(0xFFF85149);
  static const Color info = Color(0xFF58A6FF);

  // Border & Dividers
  static const Color border = Color(0xFF30363D);
  static const Color divider = Color(0xFF21262D);

  // Stars
  static const Color star = Color(0xFFFFB800);

  // Chat bubbles
  static const Color bubbleSent = Color(0xFFFF6B35);
  static const Color bubbleReceived = Color(0xFF1C2333);

  // Overlay
  static const Color overlay = Color(0x80000000);

  // Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFFF6B35), Color(0xFFFF8C5A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkGradient = LinearGradient(
    colors: [Color(0xFF0D1117), Color(0xFF161B22)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
