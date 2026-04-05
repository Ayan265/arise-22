// lib/theme/app_theme.dart
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Core Palette (Cyber-Indigo)
  static const background = Color(0xFF0D0A1C); // Deepest indigo
  static const surface = Color(0xFF16122C); // Card background
  static const surfaceElevated = Color(0xFF1F193D); // Hover/Input
  static const border = Color(0xFF2E2559); // Subtle purple border

  // Brand
  static const primary = Color(0xFF9D4EDD); // Neon Purple (Main Branding)
  static const primaryGlow = Color(0xFFC77DFF);
  static const secondary = Color(0xFFFCA311); // Gold/Orange (Urgent/Warnings)
  static const accent = Color(0xFF00E5FF); // Cyan (Tech/XP)
  static const accentGlow = Color(0xFF00B8D4);

  // Semantic
  static const success = Color(0xFF00E676); // Green — win/streak
  static const danger = Color(0xFFFF1744); // Red — corruption/fail
  static const dangerGlow = Color(0xFFFF5252);
  static const warning = Color(0xFFFF9100); // Amber — alerts

  // Text
  static const textPrimary = Color(0xFFF8F9FA);
  static const textSecondary = Color(0xFFA09CBC);
  static const textMuted = Color(0xFF6B658A);

  // Level Tier Colors
  static const tierBronze = Color(0xFFCD7F32);
  static const tierSilver = Color(0xFFC0C0C0);
  static const tierGold = Color(0xFFFFD700);
  static const tierPlatinum = Color(0xFF00E5FF);
  static const tierDiamond = Color(0xFFB388FF);
  static const tierLegend = Color(0xFFFF6B35);
}

class AppTheme {
  static ThemeData get dark {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.surface,
        error: AppColors.danger,
      ),
      textTheme: GoogleFonts.rajdhaniTextTheme(
        ThemeData.dark().textTheme,
      ).copyWith(
        displayLarge: GoogleFonts.rajdhani(
          color: AppColors.textPrimary,
          fontSize: 36,
          fontWeight: FontWeight.w700,
          letterSpacing: 2,
        ),
        displayMedium: GoogleFonts.rajdhani(
          color: AppColors.textPrimary,
          fontSize: 28,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.5,
        ),
        headlineMedium: GoogleFonts.rajdhani(
          color: AppColors.textPrimary,
          fontSize: 22,
          fontWeight: FontWeight.w600,
          letterSpacing: 1,
        ),
        titleLarge: GoogleFonts.rajdhani(
          color: AppColors.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: GoogleFonts.exo2(
          color: AppColors.textPrimary,
          fontSize: 15,
          fontWeight: FontWeight.w400,
        ),
        bodyMedium: GoogleFonts.exo2(
          color: AppColors.textSecondary,
          fontSize: 13,
          fontWeight: FontWeight.w400,
        ),
        labelLarge: GoogleFonts.rajdhani(
          color: AppColors.primary,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.5,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.rajdhani(
          color: AppColors.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: 2,
        ),
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textMuted,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      dividerColor: AppColors.border,
      useMaterial3: true,
    );
  }
}

class AppStyles {
  // Reusable Glassmorphism Card Effect
  static Widget glassCard(
      {required Widget child, Color? color, double blur = 10.0}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          decoration: BoxDecoration(
            color: (color ?? AppColors.surface).withOpacity(0.6),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.textPrimary.withOpacity(0.1),
              width: 1.5,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}
