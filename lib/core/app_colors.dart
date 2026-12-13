import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // AMOLED & Elevated Dark Surfaces
  static const Color background = Color(0xFF07070B);
  static const Color surface = Color(0xFF12121A);
  static const Color surfaceElevated = Color(0xFF1B1B26);
  static const Color surfaceHighlight = Color(0xFF252534);
  static const Color border = Color(0xFF2A2A3B);

  // Typography
  static const Color textPrimary = Color(0xFFF7F7FA);
  static const Color textSecondary = Color(0xFFA0A0B5);
  static const Color textMuted = Color(0xFF6B6B82);

  // Instagram + Snapchat Hybrid Accents
  static const Color snapYellow = Color(0xFFFFFC00);
  static const Color instaPink = Color(0xFFFF2E93);
  static const Color instaOrange = Color(0xFFFF7A00);
  static const Color instaPurple = Color(0xFF8A2BE2);
  static const Color electricCyan = Color(0xFF00E5FF);
  static const Color neonRed = Color(0xFFFF3B5C);
  static const Color onlineGreen = Color(0xFF22E58B);

  static const LinearGradient brandGradient = LinearGradient(
    colors: [instaPurple, instaPink, instaOrange],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient snapInstaGradient = LinearGradient(
    colors: [snapYellow, instaOrange, instaPink, instaPurple],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cyanPurpleGradient = LinearGradient(
    colors: [electricCyan, instaPurple],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
