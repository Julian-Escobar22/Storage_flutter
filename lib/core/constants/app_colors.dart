// core/constants/app_colors.dart
import 'package:flutter/material.dart';

class AppColors {
  // ---- NUEVOS (tema nuevo) ----
  static const Color primary = Color(0xFF6C63FF); // morado fresco
  static const Color secondary = Color(0xFF00D1B2); // turquesa
  static const Color bg = Color(0xFFF7F8FA);
  static const Color textPrimary = Color(0xFF1F2937);

  static const Color cardBackground = Colors.white;
  static const Color secondaryText = Color(0xFF6B7280);
  static const Color lightPurple = Color(0xFFEAE8FF);

  static const Gradient primaryGradient = LinearGradient(
    colors: [Color(0xFF6C63FF), Color(0xFF8A86FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ---- ALIAS para compatibilidad con código viejo ----
  static const Color primaryPurple = primary;
  static const Color backgroundColor = bg;
  static const Color pendingTask = Color(0xFFE5E7EB); // gris clarito
  static const Color primaryText = textPrimary;
}
