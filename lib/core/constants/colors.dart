import 'package:flutter/material.dart';

class AppColors {
  // Theme backgrounds
  static const Color obsidianBackground = Color(0xFF0F0E17);
  static const Color cardObsidian = Color(0xFF1E1B29);
  
  // Accents
  static const Color primaryPurple = Color(0xFF7C3AED); // Royal Purple
  static const Color lightPurpleAccent = Color(0xFFA78BFA); // Soft Lavender/Neon Accent
  static const Color darkPurple = Color(0xFF4C1D95);
  
  // State colors
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  static const Color errorCrimson = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);
  static const Color starRating = Color(0xFFFBBF24); // Rating gold
  
  // Neutrals / Typography
  static const Color textPrimary = Color(0xFFF3F4F6); // Soft white
  static const Color textSecondary = Color(0xFF9CA3AF); // Cool grey
  static const Color textMuted = Color(0xFF6B7280); // Darker grey
  
  // Glassmorphic properties
  static const Color glassWhite = Color(0x1AFFFFFF);
  static const Color glassPurple = Color(0x26A78BFA);
  
  // Gradients
  static const Gradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF1A103C), // Sunset deep purple
      Color(0xFF0F0E17), // Obsidian
    ],
  );

  static const Gradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF7C3AED),
      Color(0xFF4C1D95),
    ],
  );
}
