import 'package:flutter/material.dart';

class AppColors {
  const AppColors._();

  static const Color info = Color(0xFF58A6FF);
  static const Color lime = Color(0xFFD6FF79);
  static const Color error = Color(0xFFF85149);
  static const Color border = Color(0xFF30363D);
  static const Color success = Color(0xFF3FB950);
  static const Color warning = Color(0xFFD29922);
  static const Color primary = Color(0xFF0D1117);
  static const Color surface = Color(0xFF161B22);
  static const Color textMuted = Color(0xFF6E7681);
  static const Color secondary = Color(0xFF18FFFF);
  static const Color background = Color(0xFF080B0F);
  static const Color textPrimary = Color(0xFFF0F6FC);
  static const Color textSecondary = Color(0xFF8B949E);
  static const Color surfaceVariant = Color(0xFF21262D);

  static const LinearGradient brandGradient = LinearGradient(
    colors: [secondary, lime],
    end: Alignment.centerRight,
    begin: Alignment.centerLeft,
  );
}
