import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors (from design images)
  static const Color primary = Color(0xFF0D1B2A);
  static const Color primaryDark = Color(0xFF1B263B);
  static const Color primaryLight = Color(0xFF415A77);
  
  // Secondary Colors
  static const Color secondary = Color(0xFFE63946);
  static const Color accent = Color(0xFFE0AAFF);
  static const Color gold = Color(0xFFFFD700);
  
  // Background Colors
  static const Color background = Color(0xFFF8F9FA);
  static const Color surface = Colors.white;
  static const Color card = Colors.white;
  
  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFF9E9E9E);
  static const Color textWhite = Colors.white;
  
  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFF44336);
  
  // Border Colors
  static const Color border = Color(0xFFE0E0E0);
  static const Color divider = Color(0xFFEEEEEE);
  
  // Gradients (from design)
  static const Gradient primaryGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF0D1B2A), Color(0xFF1B263B)],
  );
  
  static const Gradient accentGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFFE0AAFF), Color(0xFF9D4EDD)],
  );
}