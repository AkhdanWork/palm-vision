import 'package:flutter/material.dart';

class AppColors {
  // Backgrounds
  static const Color background = Color(0xFF070B14); // Dark blue/black background
  static const Color cardBackground = Color(0xFF101625); // Slightly lighter for cards
  static const Color cardBorder = Color(0xFF1E2738); // Border for glassmorphism
  
  // Accents
  static const Color primaryCyan = Color(0xFF00E5FF);
  static const Color primaryOrange = Color(0xFFFF8C00);
  
  // Gradients
  static const LinearGradient cyanGradient = LinearGradient(
    colors: [Color(0xFF00B4D8), Color(0xFF0077B6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Text
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFA0AEC0);
  static const Color textTertiary = Color(0xFF718096);
  
  // Status
  static const Color success = Color(0xFF22C55E); // Green
  static const Color error = Color(0xFFEF4444); // Red
  static const Color warning = Color(0xFFF59E0B); // Yellow
  static const Color info = Color(0xFF3B82F6); // Blue
}
