import 'package:flutter/material.dart';

class AppColors {
  static const primaryBlue = Color(0xFF0A57C3);
  static const softBlueBg = Color(0xFFEFF4FF);
  static const surfaceWhite = Color(0xFFFFFFFF);
  static const backgroundTop = Color(0xFFF3F6FC);
  static const backgroundBottom = Color(0xFFFAFBFD);
  static const textPrimary = Color(0xFF0F172A);
  static const textSecondary = Color(0xFF475569);
  static const textMuted = Color(0xFF64748B);
  static const borderSoft = Color(0xFFE2E8F0);
  static const accentIndigo = Color(0xFF4F46E5);
  static const accentAmber = Color(0xFFF59E0B);
  static const accentPurple = Color(0xFF7C3AED);
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryBlue,
        brightness: Brightness.light,
        surface: AppColors.surfaceWhite,
      ),
      scaffoldBackgroundColor: AppColors.backgroundBottom,
      fontFamily: 'Roboto',
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
          letterSpacing: -0.4,
        ),
        titleLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
        titleMedium: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        bodyMedium: TextStyle(
          fontSize: 13.5,
          color: AppColors.textSecondary,
          height: 1.4,
        ),
      ),
    );
  }
}
